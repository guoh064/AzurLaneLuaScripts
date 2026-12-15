local slot0_0
slot0_0 = class("EquipmentTransformInfoLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "EquipmentTransformInfoUI"
end

slot0_0.init = function(slot0)
	slot0.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot5, slot3_1, slot4_1
	assert(slot0_1.contextData.equipVO, "Not Pass EquipVO")

	slot1 = slot0_1._tf
	slot1 = slot1:Find("Main")
	slot2 = slot1:Find("item")
	slot3_1 = {
		type = DROP_TYPE_EQUIP,
		id = slot0_1.contextData.equipVO.id
	}

	updateDrop(slot2, slot3_1)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(slot0_0.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot4_1 = nil
	slot5 = pg.UIMgr.GetInstance()

	slot5:BlurPanel(slot0_1._tf)

	slot5 = slot0_1.loader

	slot5:GetPrefab("ui/equipupgradeAni", "", function (slot0)
		local slot1_2
		setParent(slot0, slot0_1._tf)
		setActive(slot0, true)

		slot1_2 = slot0:GetComponent(typeof(DftAniEvent))

		slot1_2:SetTriggerEvent(function (slot0)
			slot4_1 = true
		end)
		slot1_2:SetEndEvent(function (slot0)
			slot0_1:closeView()
		end)

		slot0_1.unloadEffect = function()
			slot1_2:SetTriggerEvent(nil)
			slot1_2:SetEndEvent(nil)
		end
	end)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot4_1 then
			slot0_1:closeView()
		end
	end)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.unloadEffect then
		slot0.unloadEffect()
	end

	slot0.loader:Clear()
end

return slot0_0
