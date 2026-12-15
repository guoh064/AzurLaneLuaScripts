local slot0_0
slot0_0 = class("AgoraMould", import("Mod.Island.Core.View.SceneObject.IslandSceneUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot3)

	slot0.callbacks = {}
	slot0.root = slot2.transform
	slot0.selected = slot2.transform:Find("selected")
	slot0.conflict = slot2.transform:Find("conflict")

	slot0:InitArea()
end

slot0_0.InitArea = function(slot0)
	slot1 = slot0.data:GetSize()
	slot0.selected.localScale = Vector3(slot1.x, 0.01, slot1.y)
	slot0.conflict.localScale = Vector3(slot1.x, 0.01, slot1.y)

	slot0:ShowOrHideArea(false)
end

slot0_0.ShowOrHideArea = function(slot0, slot1, slot2)
	if slot2 then
		setActive(slot0.conflict, slot1)
		setActive(slot0.selected, not slot1)
	else
		setActive(slot0.conflict, false)
		setActive(slot0.selected, false)
	end
end

slot0_0.IsFullLoaded = function(slot0)
	return slot0:IsLoaded()
end

slot0_0.OnInit = function(slot0, slot1, slot2)
	slot0._go = slot1

	UIUtil.SetLayerRecursively(slot0._go, LayerMask.NameToLayer(IslandConst.LAYER_WORLDMAP3D))

	slot0.builder = slot2
	slot0.root.name = slot0.data.id

	setParent(slot0._go, slot0.root)
	slot0:UpdatePosition(slot0.data:GetArea())
	slot0:UpdateRotation(slot0.data:GetRotation())
	slot0:AddListeners()

	slot0.behaviourTreeOwner = slot0.root:GetComponent(typeof(NodeCanvas.BehaviourTrees.BehaviourTreeOwner))

	slot0:OnAttach(slot0.root)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(ISLAND_AGORA_EVT.ITEM_POSITION_UPDATE, slot0.UpdatePosition)
	slot0:AddListener(ISLAND_AGORA_EVT.ITEM_DIR_UPDATE, slot0.UpdateRotation)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(ISLAND_AGORA_EVT.ITEM_POSITION_UPDATE, slot0.UpdatePosition)
	slot0:RemoveListener(ISLAND_AGORA_EVT.ITEM_DIR_UPDATE, slot0.UpdateRotation)
end

slot0_0.UpdatePosition = function(slot0, slot1)
	slot2 = AgoraCalc.GetAreaCenterPos(slot1)
	slot3 = Vector3(0, 0, 0)

	if slot0.data:IsBuildingType() then
		slot3 = IslandConst.AGORA_BUILDING_Y_OFFSET
	elseif slot0.data:IsNewTileType() then
		slot3 = Vector3(0, 0.01, 0)
	end

	slot0.root.position = slot2 + IslandConst.AGORA_POSITION_OFFSET + slot3
end

slot0_0.UpdateRotation = function(slot0, slot1)
	slot0.root.eulerAngles = slot1
end

slot0_0.AddListener = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = function(slot0, ...)
		slot2_1(slot0_1, ...)
	end

	slot0_1.callbacks[slot2_1] = slot3

	slot0_1.data:AddListener(slot1, slot3)
end

slot0_0.RemoveListener = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.callbacks[slot2]

	if slot3 then
		slot0.data:RemoveListener(slot1, slot3)

		slot0.callbacks[slot3] = nil
	end
end

slot0_0.Enable = function(slot0)
	if not slot0:IsLoaded() then
		return
	end

	slot0:SetupBt()
end

slot0_0.Disable = function(slot0)
	if not slot0:IsLoaded() then
		return
	end

	slot0:PauseBt()
end

slot0_0.Dispose = function(slot0)
	slot0:RemoveListeners()

	slot0.callbacks = {}

	slot0_0.super.Dispose(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0.builder:RecycleRoot(slot0.root.gameObject)

	slot0.root = nil
end

return slot0_0
