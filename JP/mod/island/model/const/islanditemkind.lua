local slot0_0
slot0_0 = class("IslandItemKind")

slot0_0.Type2TagName = function(slot0)
	if not slot0_0.TagNames then
		slot0_0.TagNames = {
			i18n("island_item_type_res"),
			i18n("island_item_type_consume"),
			i18n("island_item_type_spe")
		}
	end

	return slot0_0.TagNames[slot0]
end

return slot0_0
