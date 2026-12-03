; Like current song and play sound
^!c::
{
    ToggleSpotifyLike("like")
    SoundPlay(A_ScriptDir "\sounds\song-liked.wav")
}

; Unlike current song and play sound
^!v::
{ 
    ToggleSpotifyLike("unlike")
    SoundPlay(A_ScriptDir "\sounds\song-unliked.wav")
}

ToggleSpotifyLike(action) 
{
    script := A_ScriptDir "\spotify-liker.py"

    if !FileExist(script) 
    {
        MsgBox("Cannot find spotify-liker.py:`n" script,
            "Spotify", "Iconx")
        return
    }

    Run('pyw -3.15 "' script '" ' action, A_ScriptDir, "Hide")
}
