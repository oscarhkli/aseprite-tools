-- Export each tag of the active sprite as a separate PNG+JSON pair.
local spr = app.activeSprite
if not spr then return print('No active sprite') end

if #spr.tags == 0 then
  return app.alert('No tags found in this sprite -- nothing to export.')
end

local seen = {}
for i, tag in ipairs(spr.tags) do
  if seen[tag.name] then
    return app.alert('Duplicate tag name "' .. tag.name .. '" -- rename tags so each is unique before exporting.')
  end
  seen[tag.name] = true
end

local base = app.fs.joinPath(app.fs.filePath(spr.filename), app.fs.fileTitle(spr.filename))

local dlg = Dialog("Export Tags to Sheets")
dlg:label{ text = "Export the following tag(s)?" }
for i, tag in ipairs(spr.tags) do
  dlg:newrow()
  dlg:label{ text = '- ' .. base .. '-' .. tag.name .. '.[png|json]' }
end
dlg:newrow()
dlg:check{ id = "trim", text = "Trim empty space", selected = false }
dlg:button{ id = "ok", text = "&Yes" }
dlg:button{ id = "cancel", text = "&No" }
dlg:show()

if not dlg.data.ok then return end

local trim = dlg.data.trim

local exported = {}
for i, tag in ipairs(spr.tags) do
  local fn = base .. '-' .. tag.name
  app.command.ExportSpriteSheet{
    ui = false,
    type = SpriteSheetType.HORIZONTAL,
    textureFilename = fn .. '.png',
    dataFilename = fn .. '.json',
    dataFormat = SpriteSheetDataFormat.JSON_ARRAY,
    tag = tag.name,
    trim = trim,
    listLayers = false,
    listTags = false,
    listSlices = false,
  }
  table.insert(exported, fn .. '.png')
  table.insert(exported, fn .. '.json')
end

print('Export complete. Files written:')
for i, fn in ipairs(exported) do
  print('  ' .. fn)
end
