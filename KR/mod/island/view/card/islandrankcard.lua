local slot0_0
slot0_0 = class("IslandRankCard")
slot0_0.TYPE_SELF = 1
slot0_0.TYPE_OTHER = 2

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0._type = slot2
	slot0.parent = slot3
	slot0.bgTF = slot0._tf:Find("bg")
	slot0.rankText = slot0._tf:Find("rank"):GetComponent(typeof(Text))
	slot0.notOnTF = slot0._tf:Find("not_on")
	slot0.iconTF = slot0._tf:Find("icon_bg/icon")
	slot0.nameText = slot0._tf:Find("name"):GetComponent(typeof(Text))
	slot0.levelText = slot0._tf:Find("level"):GetComponent(typeof(Text))
	slot0.ptText = slot0._tf:Find("pt"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("island"), i18n("island_season_charts_level"))
	setText(slot0.notOnTF, i18n("island_season_charts_out"))

	slot0.awardsTF = slot0._tf:Find("awards")
end

slot0_0.Update = function(slot0_1, slot1, slot2)
	local slot4, slot6_1
	slot0_1.rankVO = slot1
	slot0_1.rankText.text = slot1.rank > 9 and slot1.rank or "0" .. slot1.rank
	slot0_1.nameText.text = slot1.name
	slot0_1.levelText.text = "Lv." .. slot1.arenaRank
	slot0_1.ptText.text = slot1.power

	GetImageSpriteFromAtlasAsync("ui/islandseasonrankui_atlas", "bg" .. (slot1.rank < 4 and slot1.rank or 0), slot0_1.bgTF)

	slot4 = slot0_1._type ~= slot0_0.TYPE_SELF or slot1.rank > 0

	setActive(slot0_1.rankText, slot4 and slot1.rank > 3)
	setActive(slot0_1.notOnTF, not slot4)
	GetImageSpriteFromAtlasAsync("qicon/" .. pg.ship_skin_template[slot1.skinId].prefab, "", slot0_1.iconTF)

	slot6_1 = IslandSeason.GetAwardsByRank(slot2, slot1.rank)

	UIItemList.StaticAlign(slot0_1.awardsTF, slot0_1.awardsTF:Find("tpl"), #slot6_1, function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, slot6_1[slot1_2 + 1])
			onButton(slot0_1.parent, slot2, function ()
				slot0_1.parent.contextData:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot6_1[slot1_2 + 1]
				})
			end)
		end
	end)
end

slot0_0.Dispose = function(slot0)
end

return slot0_0
