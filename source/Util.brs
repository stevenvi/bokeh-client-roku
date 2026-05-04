' Utility helpers — pure functions only.

function urlEncode(s as string) as string
    if s = invalid then return ""
    ' Use roUrlTransfer for URL encoding
    http = CreateObject("roUrlTransfer")
    return http.Escape(s)
end function

function formatDuration(seconds as integer) as string
    if seconds < 0 then seconds = 0
    mins = seconds \ 60
    secs = seconds mod 60
    secStr = secs.ToStr()
    if secs < 10 then secStr = "0" + secStr
    return mins.ToStr() + ":" + secStr
end function

function formatDurationLong(totalSec as integer) as string
    if totalSec < 60
        return totalSec.ToStr() + " seconds"
    end if
    mins = totalSec \ 60
    if mins = 1 then return "1 minute"
    return mins.ToStr() + " minutes"
end function

function formatDate(isoString as string) as string
    if isoString = invalid or isoString = "" then return ""
    ' ISO 8601: YYYY-MM-DDTHH:MM:SS... or YYYY-MM-DD
    if Len(isoString) >= 4
        prefix = Left(isoString, 4)
        if isAllDigits(prefix)
            ' Verify position 5 is "-" or end of string for ISO 8601
            if Len(isoString) = 4 then return prefix
            if Mid(isoString, 5, 1) = "-" then return prefix
        end if
    end if
    return isoString
end function

function isAllDigits(s as string) as boolean
    if s = invalid or s = "" then return false
    i = 0
    while i < Len(s)
        ch = Mid(s, i + 1, 1)
        if ch < "0" or ch > "9" then return false
        i = i + 1
    end while
    return true
end function

function safeStr(value as dynamic, default as string) as string
    if value = invalid then return default
    if type(value) = "roString" or type(value) = "String" then return value
    if type(value) = "roInt" or type(value) = "Integer" or type(value) = "roInteger" then return value.ToStr()
    if type(value) = "roFloat" or type(value) = "Float" then return value.ToStr()
    return default
end function

function safeInt(value as dynamic, default as integer) as integer
    if value = invalid then return default
    t = type(value)
    if t = "roInt" or t = "Integer" or t = "roInteger" then return value
    if t = "roFloat" or t = "Float" then return Int(value)
    if t = "roString" or t = "String"
        if value = "" then return default
        return value.ToInt()
    end if
    return default
end function
