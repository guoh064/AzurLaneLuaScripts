local slot1, slot2, slot3, slot0_0
slot0_0 = class("ShipPreviewLayer", import("..base.BaseUI"))
slot1 = 12
slot2 = 3
slot3 = Vector3(0, 1, 40)

slot0_0.getUIName = function(slot0)
	return "ShipPreviewUI"
end

slot0_0.init = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.UIMain = pg.UIMgr.GetInstance().UIMain
	slot0_1.seaCameraGO = GameObject.Find("BarrageCamera")
	slot0_1.leftPanel = slot0_1._tf:Find("left_panel")
	slot0_1.sea = slot0_1.leftPanel:Find("sea")
	slot0_1.seaCamera = slot0_1.seaCameraGO:GetComponent("Camera")
	slot0_1.seaCamera.enabled = true
	slot0_1.rawImage = slot0_1.sea:GetComponent("RawImage")

	setActive(slot0_1.rawImage, false)

	slot0_1.seaCamera.targetTexture = slot0_1.rawImage.texture
	slot0_1.healTF = slot0_1._tf:Find("resources/heal")
	slot0_1.healTF.transform.localPosition = Vector3(-360, 50, 40)

	setActive(slot0_1.healTF, false)
	slot0_1.healTF:GetComponent("DftAniEvent"):SetEndEvent(function ()
		setActive(slot0_1.healTF, false)
		setText(slot0_1.healTF:Find("text"), "")
	end)

	slot0_1.seaLoading = slot0_1.leftPanel:Find("bg/loading")

	slot0_1:playLoadingAni()
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.seaLoading, function ()
		if not slot0_1.previewer then
			slot0_1:showBarrage()
		end
	end)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
end

slot0_0.setShip = function(slot0, slot1, slot2, slot3)
	slot0.shipVO = slot1
	slot0.weaponIds = slot2
	slot0.equipSkinId = slot3
end

slot0_0.showBarrage = function(slot0_1)
	local slot1
	slot0_1.previewer = WeaponPreviewer.New(slot0_1.rawImage)
	slot1 = slot0_1.previewer

	slot1:configUI(slot0_1.healTF)

	slot1 = slot0_1.previewer

	slot1:setDisplayWeapon(slot0_1.weaponIds, slot0_1.equipSkinId, true)

	slot1 = slot0_1.previewer

	slot1:load(40000, slot0_1.shipVO, slot0_1.weaponIds, function ()
		slot0_1:stopLoadingAni()
	end)
end

slot0_0.getWaponIdsById = function(slot0, slot1)
	return slot0.ship_data_breakout[slot1].weapon_ids
end

slot0_0.playLoadingAni = function(slot0)
	setActive(slot0.seaLoading, true)
end

slot0_0.stopLoadingAni = function(slot0)
	setActive(slot0.seaLoading, false)
end

slot0_0.willExit = function(slot0)
	slot0.seaCamera.enabled = false

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.UIMain)

	if slot0.previewer then
		slot0.previewer:clear()

		slot0.previewer = nil
	end
end

return slot0_0
