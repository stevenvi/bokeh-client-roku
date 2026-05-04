' Mappers for collection types.

function mediaTypeOfCollection(coll as object) as string
    if coll = invalid or coll.type = invalid then return "unknown"
    t = coll.type
    if t = "image:photo" then return "photo"
    if t = "video:movie" then return "movie"
    if t = "video:home_movie" then return "home_movie"
    if t = "audio:music" then return "music"
    if t = "audio:show" then return "show"
    return "unknown"
end function

function topLevelCategoryOf(coll as object) as string
    mt = mediaTypeOfCollection(coll)
    if mt = "photo" then return "photos"
    if mt = "movie" or mt = "home_movie" then return "videos"
    if mt = "music" or mt = "show" then return "audio"
    return "unknown"
end function
