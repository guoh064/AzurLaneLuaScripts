slot0 = class("AgoraPaveTileView", import("Mod.Island.Core.View.IslandASynLoadSubView"))

slot0.GetUIName = function(slot0)
	return "IslandAgoraPaveTileUI"
end

slot0.FirstFlush = function(slot0)
	slot0.nameTxt = slot0._tf:Find("name"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("icon"):GetComponent(typeof(Image))
	slot0.exitBtn = slot0._tf:Find("exit")
	slot0.rotation = slot0._tf:Find("revert")
	slot0.confirmBtn = slot0._tf:Find("confirm")
	slot0.mode = slot0._tf:Find("mode")

	setText(slot0._tf:Find("desc"), i18n("island_agora_pave_tip"))
	slot0:RegisterEvent()
end

slot0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.exitBtn, function ()
		slot0_1:Op("RevertPaveLayer")
		slot0_1:GetView():ExitPaveTileMode()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.mode, function (slot0)
		slot0_1:Op("ChangePaveMode", slot0)
	end, true)
	onButton(slot0_1, slot0_1.rotation, function ()
		if slot0_1.shapeId == IslandConst.AGORA_TILE_SHAPE_ALL then
			return
		end

		slot0_1.shapeId = slot0_1.shapeId + 1

		if slot0_1.maxShapeId < slot0_1.shapeId then
			slot0_1.shapeId = slot0_1.minShapeId
		end

		slot0_1:Op("ChangeSelectedShape", slot0_1.shapeId)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:GetView():ExitPaveTileMode()
	end, SFX_PANEL)
end

slot0.Flush = function(slot0_1, slot1, slot2)
	slot0_1.shapeId = slot2
	slot0_1.minShapeId = slot2
	slot0_1.maxShapeId = slot0_1.shapeId + 3
	slot0_1.nameTxt.text = slot1:GetName()

	LoadSpriteAsync("island/IslandFurnitureIcon/" .. slot1:GetIcon(), "", function (slot0)
		slot0_1.icon.sprite = slot0
	end)
	triggerToggle(slot0_1.mode, false)
end

slot0.OnDestroy = function(slot0)
end

return slot0
