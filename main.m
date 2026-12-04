//
//  main.m
//  Teleport
//
//  Created by JuL on Wed Dec 03 2003.
//  Copyright (c) 2003-2005 abyssoft. All rights reserved.
//

#import <Cocoa/Cocoa.h>

#include <signal.h>

int main(int argc, const char *argv[])
{
	/* Writing to a socket the peer already closed must fail with EPIPE, not kill the app */
	signal(SIGPIPE, SIG_IGN);

	return NSApplicationMain(argc, argv);
}
