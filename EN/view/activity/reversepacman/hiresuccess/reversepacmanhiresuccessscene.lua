slot0 = class("ReversePacmanHireSuccessScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ReversePacmanHireSuccessUI"
end

slot0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)

	slot0_1.nameView = ReversePacmanInterviewRoleName.New(slot0_1.uiNamePanel, slot0_1)
end

slot0.didEnter = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot7, slot6_1
	slot0_1:BlurPanel(slot0_1._tf)

	slot1 = slot0_1.contextData.roleID

	slot0_1.nameView:RefreshUI(slot1)

	slot2 = pg.activity_chasing_character[slot1]
	slot3 = slot2.skin_id
	slot4 = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2.skin_id].ship_group).id

	setText(slot0_1.uiDescText, pg.ship_skin_words[slot4] and pg.ship_skin_words[slot4].unlock or "")

	slot6_1 = Ship.New({
		id = slot4,
		configId = slot4,
		skin_id = slot2.skin_id
	}):getPrefab()

	pg.UIMgr.GetInstance():LoadingOn()

	slot7 = SpineAnimChar.New()

	slot7:SetPaint(slot6_1)
	slot7:Load(true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.shipPrefab = slot6_1
		slot0_1.shipModel = slot0

		slot0:SetLocalScale(Vector3(1, 1, 1))
		slot0:SetParent(slot0_1.uiCharaParent)
		slot0:SetAction("victory", 0)
	end)
end

slot0.recycleSpineChar = function(slot0)
	if slot0.shipPrefab and slot0.shipModel then
		slot0.shipModel:Dispose()

		slot0.shipPrefab = nil
		slot0.shipModel = nil
	end
end

slot0.willExit = function(slot0)
	slot0:recycleSpineChar()
	slot0.nameView:willExit()

	slot0.nameView = nil

	slot0:UnOverlayPanel(slot0._tf)
end

return slot0
