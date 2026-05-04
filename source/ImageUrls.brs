' Image URL builders. All Poster.uri requests must include access_token in the
' query because Roku's Poster cannot send Authorization headers.

function _imageAuthSuffix() as string
    token = ""
    if m.global <> invalid and m.global.accessToken <> invalid
        token = m.global.accessToken
    end if
    return "&access_token=" + token
end function

function coverForCollection(serverUrl as string, collectionId as integer) as string
    return serverUrl + "/images/collections/" + collectionId.ToStr() + "/cover?accept=webp" + _imageAuthSuffix()
end function

function coverForVideo(serverUrl as string, videoId as integer) as string
    return serverUrl + "/images/videos/" + videoId.ToStr() + "/cover?accept=webp" + _imageAuthSuffix()
end function

function coverForArtist(serverUrl as string, artistId as integer) as string
    return serverUrl + "/images/artists/" + artistId.ToStr() + "/cover?accept=webp" + _imageAuthSuffix()
end function

function coverForAlbum(serverUrl as string, albumId as integer) as string
    return serverUrl + "/images/albums/" + albumId.ToStr() + "/cover?accept=webp" + _imageAuthSuffix()
end function

function coverForShow(serverUrl as string, showId as integer) as string
    ' Shows are modeled like artists on this server
    return serverUrl + "/images/artists/" + showId.ToStr() + "/cover?accept=webp" + _imageAuthSuffix()
end function

function photoVariant(serverUrl as string, photoId as integer, variant as string) as string
    return serverUrl + "/images/" + photoId.ToStr() + "/" + variant + "?accept=webp" + _imageAuthSuffix()
end function
