#include <iostream>
#include "LexActivator.h"

int main() {
    // Turn on LexActivator's network logs (written to lexactivator-logs.log)
    int status = SetDebugMode(1);
    std::cout << "SetDebugMode status: " << status << std::endl;

    // Ask the library for its version, proving we can call into it
    CHARTYPE version[256];
    status = GetLibraryVersion(version, 256);
#ifdef _WIN32
    std::wcout << L"LexActivator version: " << version << std::endl;
#else
    std::cout << "LexActivator version: " << version << std::endl;
#endif
    std::cout << "GetLibraryVersion status: " << status << std::endl;
    return 0;
}