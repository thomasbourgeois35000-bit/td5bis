# coding: utf-8

from __future__ import with_statement, print_function
import tkinter
import socket
import threading
import struct
import math


class SimuFeux(threading.Thread, tkinter.Tk):
    R = 25
    LIGHTS = [(350, 250), (350, 400), (250, 400), (250, 250)]
    BUTTONS = [(500, 425), (150, 50), (50, 50)]
    COLORS = ['green', 'orange', 'red']

    def __init__(self):
        tkinter.Tk.__init__(self)
        threading.Thread.__init__(self)
        self.is_running = True
        self.lock = threading.Lock()
        self.server = socket.socket()
        self.server.bind(('localhost', 7777))
        self.server.listen(2)
        with self.lock:
            self.feux = 0x0000
            self.boutons = 0xf8
        self.title('Simulateur de feux')
        self.resizable(width=False, height=False)
        self.protocol("WM_DELETE_WINDOW", self.stop)
        self.canvas = tkinter.Canvas(self, width=600, height=650, bg='tan1')
        self.canvas.pack()
        self.draw_road()
        self.draw_buttons()
        self.draw_lights()
        self.after_idle(self.set_lights)

    def stop(self):
        self.is_running = False
        self.destroy()

    def draw_buttons(self):
        for i, b in enumerate(self.BUTTONS):
            x, y = b
            btn = self.canvas.create_oval(
                x, y, x + 2 * self.R, y + 2 * self.R,
                width=5, fill='gray45', outline='gray25')
            self.canvas.tag_bind(
                btn, '<ButtonPress-1>',
                lambda ev, num=i, b=btn: self.button_pressed(num, b))
            self.canvas.tag_bind(
                btn, '<ButtonRelease-1>',
                lambda ev, num=i, b=btn: self.button_released(num, b))

    def button_pressed(self, i, btn):
        self.canvas.itemconfig(btn, outline='gray45', fill='gray25')
        with self.lock:
            self.boutons |= (1 << i)

    def button_released(self, i, btn):
        self.canvas.itemconfig(btn, outline='gray25', fill='gray45')
        with self.lock:
            self.boutons &= ~(1 << i)

    def draw_road(self):
        self.canvas.create_polygon(
            -50, 400,
            250, 400,
            250, 700,
            350, 700,
            350, 400,
            650, 400,
            650, 250,
            350, 250,
            350, -50,
            250, -50,
            250, 250,
            -50, 250,
            outline='gray25',
            fill='dim gray',
            width=10,
        )
        for x1, y1, x2, y2 in ((-25, 325, 650, 325),
                               (300, 250, 300, -25),
                               (300, 400, 300, 675)):
            self.canvas.create_line(x1, y1, x2, y2, width=5,
                                    dash=(50, 100), fill='white')
        for x in (-100, 100):
            for y in range(5):
                self.canvas.create_rectangle(
                    300 + x, 257 + 2 * y * 15,
                    300 + 2 * x, 257 + (2 * y + 1) * 15,
                    fill='white', width=0
                )

    def draw_lights(self):
        for i, l in enumerate(self.LIGHTS):
            x, y = l
            dx = self.R * int(math.cos(i*math.pi/2))
            dy = self.R * int(math.sin(i*math.pi/2))
            for j in range(3):
                k = 2 - j
                self.canvas.create_oval(
                    x+k*dx, y+k*dy,
                    x+(k+1)*dx-dy, y+(k+1)*dy+dx,
                    width=5, fill='white', outline='gray15',
                    tag='f%d%d' % (i, j)
                )

    def set_lights(self):
        with self.lock:
            feux = self.feux
        for i in range(4):
            for j in range(3):
                light = self.canvas.find_withtag('f%d%d' % (i, j))[0]
                color = self.COLORS[j] if self.is_light_on(feux, i, j) else 'white'
                self.canvas.itemconfig(light, fill=color)
        self.after(50, self.set_lights)

    @staticmethod
    def is_light_on(feux, i, j):
        pos = ((i + 1) % 4) * 3 + j
        return bool(feux & (1 << pos))

    def run(self):
        print("Attente de connexion")
        self.server.settimeout(0.1)
        while(self.is_running):
            try:
                client, addr = self.server.accept()
                print("Connexion acceptée de %s" % str(addr))
                client.settimeout(None)
                threading.Thread(
                    target=self.handle_connexion,
                    args=(client,)
                ).start()
            except:
                pass
        self.server.close()

    def handle_connexion(self, client):
        while(self.is_running):
            try:
                bytes = client.recv(2)
                # Receive lights as unsigned short
                query = struct.unpack("H", bytes)[0]
                if query == 0xffff:
                    with self.lock:
                        boutons = self.boutons
                    # Send buttons as unsigned char
                    if boutons != 0xf8:
                        print("%x" % boutons)
                    bytes = struct.pack("B", boutons)
                    client.send(bytes)
                else:
                    with self.lock:
                        self.feux = query
                        print("%x" % query)
            except:
                print("Fermeture de connexion")
                break


simu = SimuFeux()
simu.start()
simu.mainloop()
