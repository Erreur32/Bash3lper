# Bash3lper demo, rendered by VHS (see Dockerfile next to this file).
Output "/out/demo.gif"

Set Shell bash
Set FontFamily "JetBrains Mono"
Set FontSize 14
Set LineHeight 1.1
Set Width 1120
Set Height 840
Set Padding 14
Set Framerate 12
Set TypingSpeed 60ms
Set Theme "Dracula"
Set WaitTimeout 60s

# Start
Type "sudo ./bash3lper"
Sleep 400ms
Enter
Wait+Screen /Categories/
Sleep 1.5s

# Walk through the main menu, open System
Down@250ms 4
Up@250ms 4
Sleep 300ms
Enter
Wait+Screen /Hardware/
Sleep 1.8s
Type "q"
Wait+Screen /Categories/
Sleep 600ms

# Disk: install duf, then run it
Type "k"
Wait+Screen /ncdu/
Sleep 1.5s
Type "d"
Wait+Screen /Run install now/
Sleep 1.2s
Type "y"
Enter
Wait+Screen /Press any key/
Sleep 1.2s
Space
Sleep 1.2s
Type "d"
Wait+Screen /Press any key/
Sleep 2.2s
Space
Sleep 500ms
Type "q"
Wait+Screen /Categories/
Sleep 500ms

# Monitoring: install btop, then run it
Type "m"
Wait+Screen /htop/
Sleep 1.2s
Type "b"
Wait+Screen /Run install now/
Sleep 800ms
Type "y"
Enter
Wait+Screen /Press any key/
Sleep 1s
Space
Sleep 800ms
Type "b"
Sleep 5s
Type "q"
Wait+Screen /Press any key/
Space
Sleep 600ms
# Pin it as a favorite
Type "*"
Sleep 1.2s
Type "q"
Wait+Screen /Categories/
Sleep 500ms

# Search, install and run figlet
Type "/"
Sleep 300ms
Type "figlet"
Sleep 400ms
Enter
Wait+Screen /Search: figlet/
Sleep 1.2s
Enter
Wait+Screen /Run install now/
Sleep 600ms
Type "y"
Enter
Wait+Screen /Press any key/
Sleep 800ms
Space
Sleep 500ms
Enter
Wait+Screen /Text to render/
Type "Bash3lper"
Enter
Wait+Screen /Font:/
Type "slant"
Enter
Wait+Screen /Width/
Enter
Wait+Screen /Press any key/
Sleep 2.5s
Space
Sleep 400ms
Type "q"
Wait+Screen /Categories/
Sleep 400ms

# Favorites, then leave
Type "*"
Wait+Screen /FAVORITES/
Sleep 2s
Type "q"
Wait+Screen /Categories/
Sleep 600ms
Type "q"
Sleep 1s
