# Shape Host

Shape Host is a (not) endless platformer made in Lazarus that follows the character literally named Shape. The game's not that complex and won't really be too engaging, it's just more for me to prove to myself I can ship a game properly.

There is currently not much to say about it as the game itself barely exists.

## Download

Currently undoable, no end-user executables exist yet.

For more information, refer to `docs/user/download.md`

## Build

You'll need:

- [Free Pascal Compiler](https://www.freepascal.org/)

- [Lazarus](https://www.lazarus-ide.org/)

Optionally a terminal emulator.

You can open the project file `game/shape_host.lpi` or `game/shape_host.lpr` inside of Lazarus (keybinds include Ctrl+O). When prompted with a question like "Open the project" with the path of the file or any variant thereof choose the "Open Project" option. Once inside press F9 to run the project, this builds an executable in the same directory as the project if compilation succeeds.

If you prefer doing this from the command-line, you can use the `lazbuild` command, it does the same thing as the above option, but in one command, run a command similar to this (this command is Linux and Unix-like systems specific!):

```
lazbuild "$(pwd)/game/shape_host.lpi"
```

Note this command may not run, like on my system where I need to add the `--widgetset=qt5` flag before the path for it to work. This has to do with widgetsets being weird and Lazarus for some reason still defaulting to older widgetsets that not everyone has installed.

Any Hints you get from the `lazbuild` command can probably safely be ignored since they're probably to do with the widgetset change, if the same hints appear in the Lazarus app itself when compiling then they need to be looked at.

For more information, refer to `docs/developer/build.md`

## Contributing

Depending on what you wish to contribute or your technical skill, you should refer to these two documents:

`docs/user/contributing.md`

`docs/developer/contributing.md`

## Branching Scheme

**main:** The stable game, hopefully. It is what builds will be made from.

**dev:** Active development of the game, preferably you don't build this, but I can't stop you.

dev is merged into main every night, so if the branches look identical, that's intended.

## Licence

The game is licenced under the GPLv3-or-later. I have no reason to keep what is effectively a tech demo private.
