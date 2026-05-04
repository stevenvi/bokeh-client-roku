' Shared logic to apply tile fields to a MediaButton node.

sub applyTileFields(button as object, fields as object)
    if button = invalid or fields = invalid then return
    if fields.aspect <> invalid then button.aspect = fields.aspect
    if fields.tileSize <> invalid then button.tileSize = fields.tileSize
    if fields.coverUrl <> invalid then button.coverUrl = fields.coverUrl
    if fields.labelTop <> invalid then button.labelTop = fields.labelTop
    if fields.labelBottom <> invalid then button.labelBottom = fields.labelBottom
    if fields.labelRows <> invalid then button.labelRows = fields.labelRows
    if fields.itemId <> invalid then button.itemId = fields.itemId
end sub
