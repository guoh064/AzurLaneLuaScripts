local slot0_0
slot0_0 = class("PlayRoomRankItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
	setText(slot0.uiRankText, i18n("match_ui_window_out"))
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2, slot3, slot4
	if slot1 == nil then
		return
	end

	slot2 = slot1.rankIndex

	if slot2 == 1 then
		setActive(slot0_1.uiNum1, true)
		setActive(slot0_1.uiNum2, false)
		setActive(slot0_1.uiNum3, false)
		setActive(slot0_1.uiRankNumText, false)
		setActive(slot0_1.uiRankText, false)
		setImageColor(slot0_1.uiBgImage, Color.NewHex("FFFCB0"))
		setActive(slot0_1.uiBgImage, true)
	elseif slot2 == 2 then
		setActive(slot0_1.uiNum1, false)
		setActive(slot0_1.uiNum2, true)
		setActive(slot0_1.uiNum3, false)
		setActive(slot0_1.uiRankNumText, false)
		setActive(slot0_1.uiRankText, false)
		setImageColor(slot0_1.uiBgImage, Color.NewHex("B2EAFF"))
		setActive(slot0_1.uiBgImage, true)
	elseif slot2 == 3 then
		setActive(slot0_1.uiNum1, false)
		setActive(slot0_1.uiNum2, false)
		setActive(slot0_1.uiNum3, true)
		setActive(slot0_1.uiRankNumText, false)
		setActive(slot0_1.uiRankText, false)
		setImageColor(slot0_1.uiBgImage, Color.NewHex("FDDFC7"))
		setActive(slot0_1.uiBgImage, true)
	else
		setActive(slot0_1.uiNum1, false)
		setActive(slot0_1.uiNum2, false)
		setActive(slot0_1.uiNum3, false)
		setActive(slot0_1.uiRankNumText, slot2 ~= 0)
		setActive(slot0_1.uiRankText, slot2 == 0)
		setText(slot0_1.uiRankNumText, string.format("%02d", slot2))
		setActive(slot0_1.uiBgImage, false)
	end

	slot3 = slot1.playerData

	setText(slot0_1.uiNameText, slot3.name)
	setText(slot0_1.uiLevelText, string.format("Lv.%s", slot3.level))
	setText(slot0_1.uiPtCntText, slot1.score)
	setText(slot0_1.uiServerText, PlayRoomTools.GetServerName(slot3.id))
	setActive(slot0_1.uiGuildText, slot3.guildName ~= "")
	setText(slot0_1.uiGuildText, slot3.guildName)

	slot4 = nil
	slot4 = (slot2 ~= 0 or getProxy(PlayerProxy):getData():GetFlagShip()) and Ship.New({
		configId = slot3.display.icon
	})

	LoadSpriteAsync("qicon/" .. slot4:getPrefab(), "", function (slot0)
		slot0_1.uiIcon.sprite = slot0
	end)
	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. PlayRoomTools.GetPtScoreIcon(PlayRoomTools.GetGameTypeID()), "", slot0_1.uiPtIcon)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
