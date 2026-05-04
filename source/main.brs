sub Main()
    showChannelSGScreen()
end sub

sub showChannelSGScreen()
    screen = CreateObject("roSGScreen")
    m.port = CreateObject("roMessagePort")
    screen.setMessagePort(m.port)
    m.global = screen.getGlobalNode()

    ' Initialize all global fields with correct types before any component reads them
    m.global.addFields({
        serverUrl: "",
        accessToken: "",
        refreshToken: "",
        tokenIssuedAt: 0,
        tokenExpiresIn: 900,
        deviceUuid: "",
        username: "",
        isRefreshing: false,
        musicPlayerState: {
            status: "stopped",
            action: "",
            queue: [],
            queueIndex: 0,
            albumId: 0,
            albumName: "",
            albumCoverUrl: ""
        },
        breadcrumb: []
    })

    ' Load persisted auth data from Registry
    reg = CreateObject("roRegistrySection", "auth")

    serverUrl = reg.Read("serverUrl")
    if serverUrl <> "" and serverUrl <> invalid
        m.global.serverUrl = serverUrl
    end if

    accessToken = reg.Read("accessToken")
    if accessToken <> "" and accessToken <> invalid
        m.global.accessToken = accessToken
    end if

    refreshToken = reg.Read("refreshToken")
    if refreshToken <> "" and refreshToken <> invalid
        m.global.refreshToken = refreshToken
    end if

    issuedAtStr = reg.Read("tokenIssuedAt")
    if issuedAtStr <> "" and issuedAtStr <> invalid
        m.global.tokenIssuedAt = issuedAtStr.ToInt()
    end if

    expiresInStr = reg.Read("tokenExpiresIn")
    if expiresInStr <> "" and expiresInStr <> invalid
        expiresIn = expiresInStr.ToInt()
        if expiresIn > 0
            m.global.tokenExpiresIn = expiresIn
        end if
    end if

    username = reg.Read("username")
    if username <> "" and username <> invalid
        m.global.username = username
    end if

    ' Get or create a stable device UUID
    deviceUuid = reg.Read("deviceUuid")
    if deviceUuid = "" or deviceUuid = invalid
        di = CreateObject("roDeviceInfo")
        deviceUuid = di.GetChannelClientId()
        reg.Write("deviceUuid", deviceUuid)
        reg.Flush()
    end if
    m.global.deviceUuid = deviceUuid

    screen.createScene("MainScene")
    screen.show()

    while true
        msg = wait(0, m.port)
        if type(msg) = "roSGScreenEvent"
            if msg.isScreenClosed()
                return
            end if
        end if
    end while
end sub
