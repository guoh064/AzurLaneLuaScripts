local slot0_0
slot0_0 = class("EquipmentSkinPreviewWindow", import("view.ship.ShipPreviewLayer"))

slot0_0.getUIName = function(slot0)
	return "EquipSkinPreviewUI"
end

slot0_0.init = function(slot0)
	slot0.buttonList = slot0._tf:Find("left_panel/Buttons")
	slot0.hitToggle = slot0.buttonList:Find("HitEffect")
	slot0.spawnToggle = slot0.buttonList:Find("SpawnEffect")

	slot0_0.super.init(slot0)
	setText(slot0.hitToggle:Find("Text"), i18n("hit_preview"))
	setText(slot0.spawnToggle:Find("Text"), i18n("shoot_preview"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot4, slot3_1
	slot1 = pg.equip_skin_template[slot0_1.equipSkinId]
	slot2 = slot1.hit_fx_name ~= ""
	slot3_1 = {
		EquipType.CannonQuZhu,
		EquipType.CannonQingXun,
		EquipType.CannonZhongXun,
		EquipType.Torpedo,
		EquipType.SubmarineTorpedo
	}
	slot2 = slot2 and _.any(slot1.equip_type, function (slot0)
		return table.contains(slot3_1, slot0)
	end)

	setActive(slot0_1.hitToggle, slot2)

	if slot2 then
		slot0_1.contextData.hitEffect = defaultValue(slot0_1.contextData.hitEffect, true)

		triggerToggle(slot0_1.hitToggle, slot0_1.contextData.hitEffect)
		onToggle(slot0_1, slot0_1.hitToggle, function (slot0)
			slot0_1.contextData.hitEffect = slot0

			slot0_1:RefreshFXMode()
		end)
	else
		slot0_1.contextData.hitEffect = defaultValue(slot0_1.contextData.hitEffect, false)
	end

	slot4 = slot1.fire_fx_name ~= ""

	setActive(slot0_1.spawnToggle, slot4)

	if slot4 then
		slot0_1.contextData.spawnEffect = defaultValue(slot0_1.contextData.spawnEffect, true)

		triggerToggle(slot0_1.spawnToggle, slot0_1.contextData.spawnEffect)
		onToggle(slot0_1, slot0_1.spawnToggle, function (slot0)
			slot0_1.contextData.spawnEffect = slot0

			slot0_1:RefreshFXMode()
		end)
	else
		slot0_1.contextData.spawnEffect = defaultValue(slot0_1.contextData.spawnEffect, true)
	end

	slot0_0.super.didEnter(slot0_1)
end

slot0_0.RefreshFXMode = function(slot0)
	if not slot0.previewer then
		return
	end

	slot0.previewer:SetFXMode(slot0.contextData.spawnEffect, slot0.contextData.hitEffect)
	slot0.previewer:onWeaponUpdate()
end

slot0_0.showBarrage = function(slot0)
	slot0_0.super.showBarrage(slot0)
	slot0.previewer:SetFXMode(slot0.contextData.spawnEffect, slot0.contextData.hitEffect)
end

slot0_0.playLoadingAni = function(slot0)
	slot0_0.super.playLoadingAni(slot0)
	setActive(slot0.buttonList, false)
end

slot0_0.stopLoadingAni = function(slot0)
	slot0_0.super.stopLoadingAni(slot0)
	setActive(slot0.buttonList, true)
end

return slot0_0
