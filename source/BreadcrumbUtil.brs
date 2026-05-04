' Breadcrumb helpers.

function truncateCrumbs(crumbs as object, maxChars as integer) as object
    if crumbs = invalid then return []
    n = crumbs.count()
    if n = 0 then return []

    ' Make a working copy
    out = []
    for each c in crumbs
        out.push(c)
    end for

    sep = " > "
    if joinedLen(out, sep) <= maxChars then return out

    ' Always preserve rightmost two entries.
    ' Walk left-to-right replacing leftmost replaceable entries with "..."
    ' until size fits or we can no longer change anything.
    i = 0
    while i < n - 2
        if out[i] <> "..."
            out[i] = "..."
            ' Collapse consecutive "..." down (keep just one leading)
            collapsed = collapseEllipses(out)
            if joinedLen(collapsed, sep) <= maxChars then return collapsed
            out = collapsed
            ' n may have shrunk
            n = out.count()
        else
            i = i + 1
        end if
    end while

    return out
end function

function joinedLen(arr as object, sep as string) as integer
    total = 0
    sepLen = Len(sep)
    first = true
    for each s in arr
        if not first then total = total + sepLen
        total = total + Len(s)
        first = false
    end for
    return total
end function

function collapseEllipses(arr as object) as object
    out = []
    prevWasEllipsis = false
    for each s in arr
        if s = "..."
            if not prevWasEllipsis then out.push(s)
            prevWasEllipsis = true
        else
            out.push(s)
            prevWasEllipsis = false
        end if
    end for
    return out
end function
