# Building Shape Host

This is practically a repeat of the README.md's Build section.

Things you will need:

- The [Free Pascal Compiler](https://www.freepascal.org/)
- [Lazarus](https://www.lazarus-ide.org/)
- (Optional) A terminal emulator

Shape Host aims to use only standard LCL components, for that reason it **should** compile cleanly across all platforms, but that promise it absolutely **NOT GUARANTEED!** I am a Linux user (Arch BTW) and during development will only test it on said distro. After initial development and the game is polished enough it will be ported to other Linux distros and packaging formats first, only after that will Windows users get it, this is a rule that must be followed when contributing, which will be gone into in more detail in the `contributing.md` document.

The simplest way to compile it with no (known) issues is in the Lazarus editor. Follow these steps:

- Open Lazarus
- Open the project file in Lazarus (keyboard shortcut Ctrl+O), the exact file that should be opened is either `game/shape_host.lpi` or `game/shape_host.lpr`. DO NOT OPEN BOTH, pick one, either works.

If you get a prompt asking something in the line of "Open the project" or some other weird message, pick the Open Project option, any other will either Cancel the operation or open only that file as a file to be edited.

- Compile the game (keyboard shortcut either F8 or F9), F8 won't open the game as well, it will run but show the `shape_host.lpr` file content. If you prefer the game to actually run use F9 as that spawns the window that you can interact with.

The other way to build the game is through the `lazbuild` command, it should install alongside with Lazarus itself. This is why a terminal emulator is an optional requirement. The following command is tested to work on my system, which as this document has said before, is a Linux system, it should work across all Linux and Unix-like systems.

```
lazbuild "$(pwd)/game/shape_host.lpi"
```

You might need to add the flag `--widgetset=qt5` before the path to the `shape_host.lpi` file. This seems to be a quirk of how lazbuild works, Lazarus works with the Qt widgetset just fine with no issues, but lazbuild needs you to spesify, otherwise (at least for me) it defaulted to GTK2, which I don't know if it's even maintained anymore since Cinnamon uses mostly GTK3 and Gnome has long since moved to GTK4+libAdwaita.

If you get Hints when using lazbuild, I think it's safe to ignore them as they are most likely just widgetset things. If the hint/warning/error persists even in the Lazarus editor then report them.

**The reason I add the whole path:**

Just personal preference, I have no real reason beyond it's what I'm used to, I don't know if it's really needed.

**What is $(pwd):**

The `$(pwd)` part of the command just says to print the working directory, this means that as long as you're in the root of the project, it doesn't matter where you cloned the repository, in ~/ (Your home directory, environment variable for it is $HOME) or in ~/Projects or anywhere else the command will work.

**Why the .lpi file:**

I dunno, ask Lazarus. Probably because it holds most of the project information related to resources and debugging and such.

## Note

This covers Linux specifically! If you have any issues please refer to the `contributing.md` file and create an Issue or, if you have a fix, a Pull Request.
