#ifndef REDIS_SERVER_H
#define REDIS_SERVER_H

#include <string>
#include <atomic>
#include<iostream>
#if defined(_WIN32) || defined(_WIN64)
#include <winsock2.h>
#include <ws2tcpip.h>
typedef SOCKET socket_t;
#else
#include <sys/socket.h>
#include <unistd.h>
#include <netinet/in.h>
typedef int socket_t;
#endif
#include<vector>
#include<thread>
#include<cstring>
#include<signal.h>

class RedisServer{
public:
    RedisServer(int port);
    void run();
    void shutdown();
private:
    int port;
    int server_socket;
    std::atomic<bool> running;
    std::thread persistance_thread;
    void setupSignalHandler();
    void startPersistance(); 
};

#endif