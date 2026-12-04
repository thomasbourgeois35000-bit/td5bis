#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include "feux.h"

static int sock;

static void simu_crash(void) {
  perror("Connection lost.");
  close(sock);
  exit(1);
}

void InitialiseFeux() {
  struct sockaddr_in server;

  sock = socket(AF_INET, SOCK_STREAM, 0);
  if (sock == -1) {
    perror("Could not create socket");
    exit(1);
  }

  server.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
  server.sin_family = AF_INET;
  server.sin_port = htons(7777);

  if (connect(sock , (struct sockaddr *)&server, sizeof(server)) != 0) {
    perror("Could not connect to server");
    exit(1);
  }

  printf("Connected to simulator.\n");
}

unsigned char LireBoutons() {
  unsigned short request = 0xffff;
  unsigned char buttons;
  if (send(sock, (char *) &request, 2, 0) != 2) simu_crash();
  if (recv(sock, (char *) &buttons, 1, 0) != 1) simu_crash();
  return buttons;
}

void EcrireFeux(unsigned short valeur) {
  if (send(sock, (char*) &valeur, 2, 0) != 2) simu_crash();
}

void FinFeux() {
  close(sock);
  printf("Connection closed.\n");
}
