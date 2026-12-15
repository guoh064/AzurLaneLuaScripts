local slot0_0
slot0_0 = class("AgoraOpView", import("Mod.Island.Core.View.IslandOpView"))

slot0_0.GetUIName = function(slot0)
	return "IslandAgoraOpUI"
end

slot0_0.OnInit = function(slot0, slot1)
	slot0_0.super.OnInit(slot0, slot1)
	slot0.opUI:SetAsFirstSibling()

	slot0.agoraPanel = slot0._tf:Find("agora_op_btns")
	slot0.lookBtn = slot0.opUI:Find("look")
	slot0.moveBtn = slot0.opUI:Find("move")
	slot0.agoraMoveBtn = slot0.agoraPanel:Find("move")
	slot0.agoraMoveDirTr = slot0._tf:Find("agora_op_btns/move/Area/dir")
	slot0.dragBtn = slot0.agoraPanel:Find("drag")
	slot0.confirmBtn = slot0.dragBtn:Find("ok")
	slot0.removeBtn = slot0.dragBtn:Find("cancel")
	slot0.rotationBtn = slot0.dragBtn:Find("rotation")
	slot0.signInTip = slot0._tf:Find("adapt/signIn_tip")
	slot0.isDraging = false

	slot0:ShowOrHideGameObject(slot0.agoraPanel, false)

	slot0.animator = slot0.agoraPanel:GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot0.agoraPanel:GetComponent(typeof(DftAniEvent))

	setText(slot0.signInTip:Find("Text"), i18n("island_agora_signIn_tip"))
	slot0:UpdateSignInTip()
end

slot0_0.DisablePlayerOp = function(slot0)
	slot0_0.super.DisablePlayerOp(slot0)
	setActive(slot0.signInTip, false)
end

slot0_0.EnablePlayerOp = function(slot0)
	slot0_0.super.EnablePlayerOp(slot0)
	slot0:UpdateSignInTip()
end

slot0_0.OnUpdate = function(slot0)
	slot0_0.super.OnUpdate(slot0)

	if slot0.activeMould and not slot0.isDraging then
		slot0:UpdateDragPosition(slot0.activeMould)
	end
end

slot0_0.UpdateSignInTip = function(slot0)
	if not slot0:GetView():IsSelfIsland() then
		setActive(slot0.signInTip, false)
	else
		setActive(slot0.signInTip, slot0:GetView():GetIsland():GetSignInAgency():CanSignIn())
	end
end

slot0_0.ShowMoveBtn = function(slot0, slot1)
	slot0:ShowOrHideGameObject(slot0.agoraPanel, slot1)
end

slot0_0.ActiveDragBtn = function(slot0_1, slot1_1)
	slot0_1.dftAniEvent:SetEndEvent(nil)
	slot0_1:UpdateDragPosition(slot1_1)

	slot0_1.activeMould = slot1_1

	slot0_1.animator:Stop()
	slot0_1.dftAniEvent:SetEndEvent(function ()
		slot0_1.dftAniEvent:SetEndEvent(nil)
		slot0_1:AddDraglistener(slot1_1)
	end)
	slot0_1.animator:Play("anim_IslandAgoraOpUI_Agora_In")
end

slot0_0.InActiveDragBtn = function(slot0_1)
	slot0_1.activeMould = nil
	slot0_1.isDraging = false

	slot0_1.animator:Stop()
	removeOnButton(slot0_1.confirmBtn)
	removeOnButton(slot0_1.removeBtn)
	removeOnButton(slot0_1.rotationBtn)
	slot0_1.dftAniEvent:SetEndEvent(nil)
	slot0_1.dftAniEvent:SetEndEvent(function ()
		slot0_1.dftAniEvent:SetEndEvent(nil)
		slot0_1:RemoveDraglistener()

		slot0_1.dragBtn.localPosition = Vector3(10000, 10000, 0)
	end)
	slot0_1.animator:Play("anim_IslandAgoraOpUI_Agora_Out")
end

slot0_0.UpdateDragPosition = function(slot0, slot1)
	slot0.dragBtn.localPosition = AgoraCalc.ScreenPosition2LocalPosition(slot0.dragBtn.parent, AgoraCalc.WorldPosition2ScreenPosition(slot1.root.position))
end

slot0_0.AddDraglistener = function(slot0_1, slot1_1)
	local slot2
	slot2 = GetOrAddComponent(slot0_1.dragBtn, typeof(EventTriggerListener))

	slot2:AddBeginDragFunc(function (slot0, slot1)
		slot0_1.isDraging = true

		slot0_1:Op("BeginDragItem")
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		slot0_1:Op("DragItem", AgoraCalc.ScreenPostion2MapPosition(slot1.position))
		slot0_1:UpdateDragPosition(slot1_1)
	end)
	slot2:AddDragEndFunc(function (slot0, slot1)
		slot0_1:Op("EndDragItem", AgoraCalc.ScreenPostion2MapPosition(slot1.position))
		slot0_1:UpdateDragPosition(slot1_1)

		slot0_1.isDraging = false
	end)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Op("ConfirmSelectedItem")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.removeBtn, function ()
		slot0_1:Op("RemovePlaceItem")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rotationBtn, function ()
		slot0_1:Op("RotationItem")
	end, SFX_PANEL)
end

slot0_0.RemoveDraglistener = function(slot0)
	slot1 = GetOrAddComponent(slot0.dragBtn, typeof(EventTriggerListener))

	slot1:AddBeginDragFunc(nil)
	slot1:AddDragFunc(nil)
	slot1:AddDragEndFunc(nil)
	removeOnButton(slot0.confirmBtn)
	removeOnButton(slot0.removeBtn)
end

slot0_0.EnterMode = function(slot0, slot1)
	if slot1 == AgoraView.MODE_OVERVIEW then
		slot0:ShowOrHideGameObject(slot0.moveBtn, true)
		slot0:ShowOrHideGameObject(slot0.agoraPanel, false)
		slot0:TryEnablePlayerOp()
		slot0.inputController:ActivePlayerActionMap(IslandConst.PLAYER_INPUT_INDEX)
		slot0:RemoveEditModeListener()
	elseif slot1 == AgoraView.MODE_EDIT then
		slot0:ShowOrHideGameObject(slot0.moveBtn, false)
		slot0:ShowOrHideGameObject(slot0.agoraPanel, true)

		if not slot0.mode or slot0.mode == AgoraView.MODE_OVERVIEW then
			slot0:TryDisablePlayerOp()
		end

		slot0.inputController:ActivePlayerActionMap(IslandConst.AGORA_INPUT_INDEX)
		slot0.inputController:EnableAgoraLook()
		slot0:RemovePaveTileModeListener()
		slot0:AddEditModeListener()
	elseif slot1 == AgoraView.MODE_PAVE_TILE then
		slot0.inputController:DisableAgoraLook()
		slot0:RemoveEditModeListener()
		slot0:AddPaveTileModeListener()
	end

	slot0.mode = slot1
end

slot0_0.OnEditModeClick = function(slot0, slot1)
	local slot2
	slot2 = IslandHelper.Raycast4Agora(slot1, IslandConst.UNIT_LIST_AGORA, IslandConst.LAYER_WORLDMAP3D)

	if slot2 > 0 then
		slot0:Op("TrySelectItemById", slot2)
	end
end

slot0_0.AddEditModeListener = function(slot0_1)
	local slot1, slot2_1
	slot1 = GetOrAddComponent(slot0_1.lookBtn, typeof(EventTriggerListener))
	slot2_1 = nil

	slot1:AddPointDownFunc(function (slot0, slot1)
		slot2_1 = slot1.position
	end)
	slot1:AddPointUpFunc(function (slot0, slot1)
		if not slot2_1 or slot2_1 ~= slot1.position then
			return
		end

		slot0_1:OnEditModeClick(slot1.position)

		slot2_1 = nil
	end)
end

slot0_0.RemoveEditModeListener = function(slot0)
	local slot1
	slot1 = slot0.lookBtn:GetComponent(typeof(EventTriggerListener))

	if slot1 then
		slot1:AddPointDownFunc(nil)
		slot1:AddPointUpFunc(nil)
	end
end

slot0_0.AddPaveTileModeListener = function(slot0_1)
	local slot1, slot2_1
	slot1 = GetOrAddComponent(slot0_1.lookBtn, typeof(EventTriggerListener))
	slot2_1 = nil

	slot1:AddPointDownFunc(function (slot0, slot1)
		slot2_1 = slot1.position
	end)
	slot1:AddPointUpFunc(function (slot0, slot1)
		local slot2
		if not slot2_1 or slot2_1 ~= slot1.position then
			return
		end

		slot0_1:Op("OpLayer", AgoraCalc.ScreenPostion2MapPosition(slot1.position))

		slot2 = nil
	end)
	slot1:AddBeginDragFunc(function (slot0, slot1)
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		slot0_1:Op("OpLayer", AgoraCalc.ScreenPostion2MapPosition(slot1.position))
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
	end)
end

slot0_0.RemovePaveTileModeListener = function(slot0)
	local slot1
	slot1 = slot0.lookBtn:GetComponent(typeof(EventTriggerListener))

	if slot1 then
		slot1:AddPointDownFunc(nil)
		slot1:AddPointUpFunc(nil)
		slot1:AddBeginDragFunc(nil)
		slot1:AddDragFunc(nil)
		slot1:AddDragEndFunc(nil)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0:RemovePaveTileModeListener()
	slot0:RemoveDraglistener()
	slot0.dftAniEvent:SetEndEvent(nil)
end

return slot0_0
