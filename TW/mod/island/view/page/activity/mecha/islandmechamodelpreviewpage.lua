local slot0_0
slot0_0 = class("IslandMechaModelPreviewPage", import("Mod.Island.View.page.ship.IslandBaseShipDisplayPage"))

slot0_0.getUIName = function(slot0)
	return "IslandMechaModePreviewUI"
end

slot0_0.NeedCache = function(slot0)
	return false
end

slot0_0.GetActiveCamName = function(slot0)
	return IslandConst.MODEL_PREVIEW_CAMERA_NAME
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/left_panel/back")

	setText(slot0._tf:Find("adapt/left_panel/title/Text"), i18n("island_dressup_titile"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	local slot1
	slot0_0.super.Show(slot0)

	slot1 = pg.island_unit_character[0]

	slot0:LoadCharacter({
		model = slot1.model,
		animator = slot1.animator
	}, false)
end

slot0_0.GetSmoothRotateObject = function(slot0)
	return slot0._tf:Find("adapt/char")
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.timer then
		slot0.timer:Stop()
	end
end

slot0_0.SetObjInitRotaion = function(slot0, slot1)
	local slot3_1
	slot3_1 = GetOrAddComponent(slot0:GetSmoothRotateObject(), typeof(SmoothRotateObject))
	slot3_1.rotationSpeed = 5

	ReflectionHelp.RefSetProperty(typeof(SmoothRotateObject), "targetRotation", slot3_1, slot1)

	if slot0.timer then
		slot0.timer:Stop()
	end

	slot0.timer = Timer.New(function ()
		slot3_1.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int
	end, 0.5, 1)

	slot0.timer:Start()
end

slot0_0.IsPreviewScene = function(slot0)
	return true
end

slot0_0.GetDressByType = function(slot0)
	return {
		[IslandShipDressHelperNew.DressType.Body] = 1060013
	}
end

return slot0_0
