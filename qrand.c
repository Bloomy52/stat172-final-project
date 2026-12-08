/**
 * qrand.c
 * STAT 172 Final Project
 * 2026 Stack Overflow Developer Survey on AI Usage
 * Copyright (c) 2026 Louie Bloomberg
 * SPDX-License-Identifier: GPL-3.0-only
 */

// I am sure you are wondering what this file is for, and I am going to let you figure it out on
// your own. All you need is a C compiler. And don't worry, I made sure to obfuscate the code in this
// file so you couldn't figure it out just by reaing it. 
// You're welcome.

#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#define _(__) uint32_t __
#define O(o) return o=o*(0x19660D)+(0x3C6EF35F^0)
static _(__)=!0;_(qrand)(void){O(__);}void sqrand(_(_)){__=_;}
int main(int _,char**__){_>!0&&(sqrand(strtoul(__[!0],0,0)),0);printf("%u\n",qrand());}

// To run this file, make sure to compile it in your terminal first. You can find more information
// about this in the CONTRIBUTING.md file.