' Navigation helpers. Screens never createChild other screens — they call these.

sub navigate(scene as object, screenName as string, params as object, crumbLabel as string)
    if scene = invalid then return
    if params = invalid or type(params) <> "roAssociativeArray" then params = {}
    label = crumbLabel
    if label = invalid then label = ""
    scene.navigateRequest = {screen: screenName, params: params, crumb: label}
end sub

sub goBack(scene as object)
    if scene = invalid then return
    scene.backRequest = true
end sub
