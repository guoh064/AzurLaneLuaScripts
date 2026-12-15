local slot0_0
slot0_0 = class("SettingsRandomFlagShipAndSkinPanel", import(".SettingsBasePanel"))
slot0_0.EVT_UPDTAE = "SettingsRandomFlagShipAndSkinPanel:EVT_UPDTAE"
slot0_0.SHIP_FREQUENTLYUSED = 1
slot0_0.SHIP_LOCKED = 2
slot0_0.COUSTOM = 3

slot0_0.GetUIName = function(slot0)
	return "RandomFlagShipAndSkin"
end

slot0_0.GetTitle = function(slot0)
	return i18n("random_ship_and_skin_title")
end

slot0_0.GetTitleEn = function(slot0)
	return "                                                                                      / RANDOM RANGE"
end

slot0_0.OnInit = function(slot0)
	local slot1
	slot1 = slot0._tf:Find("title")
	slot0.subTitleTxt = slot1:GetComponent(typeof(Text))
	slot0.shipToggles = {
		[slot0_0.SHIP_FREQUENTLYUSED] = slot0._tf:Find("1"),
		[slot0_0.SHIP_LOCKED] = slot0._tf:Find("2"),
		[slot0_0.COUSTOM] = slot0._tf:Find("3")
	}
	slot0.shipToggleTxts = {
		[slot0_0.SHIP_FREQUENTLYUSED] = i18n("random_ship_frequse_mode"),
		[slot0_0.SHIP_LOCKED] = i18n("random_ship_locked_mode"),
		[slot0_0.COUSTOM] = i18n("random_ship_custom_mode")
	}
	slot0.editBtn = findTF(slot0._tf, "edit_btn")

	slot0:UpdateSelected()
	slot0:InitToggles()
end

slot0_0.InitToggles = function(slot0_1)
	for slot4_1, slot5 in pairs(slot0_1.shipToggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:UpdateShipRandomMode(slot4_1)
			end
		end, SFX_PANEL)
		setText(slot5:Find("Text"), slot0_1.shipToggleTxts[slot4_1])
	end

	onButton(slot0_1, slot0_1.editBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.RANDOM_DOCKYARD)
	end, SFX_PANEL)
end

slot0_0.UpdateShipRandomMode = function(slot0, slot1)
	if slot1 == slot0_0.COUSTOM and not slot0.refreshFlag and #getProxy(BayProxy):getRandomFlagShipPhantomMarks() == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("random_ship_custom_mode_empty"))
	end

	slot0.refreshFlag = nil

	if slot0.randomFlagShipMode ~= slot1 then
		pg.m02:sendNotification(GAME.CHANGE_RANDOM_SHIP_MODE, {
			mode = slot1
		})
	end
end

slot0_0.UpdateSelected = function(slot0)
	slot1 = getProxy(PlayerProxy):getRawData():GetRandomFlagShipMode()
	slot0.randomFlagShipMode = slot1

	triggerToggle(slot0.shipToggles[slot1], true)
end

slot0_0.OnRandomFlagshipFlagUpdate = function(slot0)
	slot0.refreshFlag = true

	slot0:UpdateSelected()
end

return slot0_0
