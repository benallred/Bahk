#^t::TinyText_Toggle()

TinyText_Toggle()
{
    global programTitle
    static enabled := false
    ; Unicode has no superscript q and no superscript capital C, F, Q, S, X, Y, Z that
    ; common fonts render, so those use a lowercase superscript or a lookalike instead.
    static lower := "ᵃᵇᶜᵈᵉᶠᵍʰⁱʲᵏˡᵐⁿᵒᵖᑫʳˢᵗᵘᵛʷˣʸᶻ"
    static upper := "ᴬᴮᶜᴰᴱᶠᴳᴴᴵᴶᴷᴸᴹᴺᴼᴾᑫᴿˢᵀᵁⱽᵂˣʸᶻ"
    static digits := "⁰¹²³⁴⁵⁶⁷⁸⁹"

    enabled := !enabled
    state := enabled ? "On" : "Off"
    Loop, Parse, % "abcdefghijklmnopqrstuvwxyz"
    {
        lowerChar := SubStr(lower, A_Index, 1)
        upperChar := SubStr(upper, A_Index, 1)
        unshifted := Func("TinyText_SendLetter").Bind(lowerChar, upperChar)
        shifted := Func("TinyText_SendLetter").Bind(upperChar, lowerChar)
        Hotkey, % A_LoopField, % unshifted, % state
        Hotkey, % "+" A_LoopField, % shifted, % state
    }
    Loop, Parse, % "0123456789"
    {
        handler := Func("TinyText_Send").Bind(SubStr(digits, A_Index, 1))
        Hotkey, % A_LoopField, % handler, % state
    }
    for key, char in TinyText_Symbols()
    {
        handler := Func("TinyText_Send").Bind(char)
        Hotkey, % key, % handler, % state
    }
    TrayTip, % programTitle, % enabled ? "ᵀⁱⁿʸ ᵗᵉˣᵗ on" : "Tiny text off"
}

TinyText_SendLetter(char, capsLockChar)
{
    TinyText_Send(GetKeyState("CapsLock", "T") ? capsLockChar : char)
}

TinyText_Send(char)
{
    SendInput, % "{Text}" char
}

TinyText_Symbols()
{
    return { "=": "⁼"
        , "+=": "⁺"
        , "-": "⁻"
        , "+9": "⁽"
        , "+0": "⁾"
        , "+1": "ꜝ"
        , ".": "·"
        , ",": "ʼ"
        , "/": "ᐟ"
        , "+/": "ˀ" }
}
