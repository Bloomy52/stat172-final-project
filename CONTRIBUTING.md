## Contributing
We are thrilled that you considered contributing to this project! Unfortunately, this project is not open to contributions at this time.

***

I guess you found that qrand.c file and it led you here. So I guess it is my due dilligence to explain that file. So there is a fun little easter egg that relates to a game that I played a lot. We have come to know it as Animal Crossing. Pay attention to the random seed values and you might understand one of the references. The second referemce will make sense after running this file. 

Anyways, here is how you run the code.\
Note that you need a C compiler installed on your machine. If you are on Windows, I would recommend using MSVC (you can get it by installing Visual Studio). If you are on Linux, you can use GCC. If you are on macOS, you can use Clang.

But we should probably make sure you have the right dev environment setup. You can check if you are ready by running `devcheck`! `devcheck` is a small Ruby Gem that checks if you have the right tools installed. You can find more information about `devcheck` [here](https://www.github.com/Bloomy52/devcheck). If you don't have `devcheck` installed, you can install it by running the following command in your terminal:
```bash
gem install devcheck
```

Then to check your development environment, run the following command in your terminal:\
**macOS Users**:
```bash
devcheck mac
```
**Linux Users**:
```bash
devcheck linux
```
**Windows Users**: (you need to run this from the Developer Command Prompt for Visual Studio or else it will fail)
```bat
devcheck win32
```

To compile the code for **macOS and Linux**, open a terminal in this directory and then run the following command:
```bash
cc qrand.c -o qrand
```
This will create an executable file called `qrand`. You can then run the executable by typing
```bash
./qrand 20020916
```

For **Windows**, compile the code using this command from the Developer Command Prompt and `cd` to your directory where the qrand.c file is located:
```bat
cl qrand.c
```
and then run the executable by typing
```bat
qrand.exe 20020916
```

About those special values. At one point in the codebase, you will see a seed which uses the following value: $20020916$. This is a reference to the date that Animal Crossing was released in North America. The other reference is a bit more subtle, but it is related to the random number generation in the game. If you run the code using that seed, you will see what I mean.

Going onto how this works. The code uses a linear congruential generator (LCG) to generate random numbers. Because I don't want to explain how an LCG works, I will just say that it is a simple way to generate random numbers. 
Specifically, Animal Crossing's random numbers come from one unsigned 32-bit integer that gets multiplied by 1664525 and added to 1013904223 on every call, wrapping around when it overflows. It's fast and repeatable: the same seed always gives the same sequence. 
I know some developers shudder when they see the word "overflow" and "unsigned integer" in the same sentence, but in this case, it behaves correctly by wrapping around. 

Anyways, I hoped you enjoyed this little easter egg.

***

Oh, and I almost forgot to mention the Key Findings for this whole project.

1. As AI gets more widespread, we see it being used in our daily lives.

2. We found that developers who are employed use AI more than students do.

3. We also saw that when you look at whether developers used AI at work based on their coding experience, we saw that as a developer had more experience, their usage of AI did decline, even if it wasn’t by much. 

4. Our best model, the Lasso Penalized Regression model, was able to predict whether a developer was a non-AI user over 83% of the time

