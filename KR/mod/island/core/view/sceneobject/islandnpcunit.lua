local slot0_0, slot1_0
slot0_0 = class("IslandNpcUnit", import(".IslandNavigableUnit"))
slot1_0 = {
	JumpHandle = 1,
	LoadToolHandle = 2
}

slot0_0.OnAttach = function(slot0_1, slot1)
	local slot2, slot3
	slot0_0.super.OnAttach(slot0_1, slot1)

	slot2 = slot0_1._go
	slot0_1.characterHandleController = slot2:GetComponent(typeof(CharacterHandleController))
	slot2 = slot0_1.characterHandleController

	slot2:AddStateEnterFunc(function (slot0, slot1)
		slot0_1:StateEnterHandle(slot0, slot1)
	end)

	slot2 = slot0_1.characterHandleController

	slot2:AddStateExitFunc(function (slot0, slot1)
		slot0_1:StateExitHandle(slot0, slot1)
	end)

	slot2 = slot0_1.characterHandleController

	slot2:AddStateEnterFixCompleteFunc(function (slot0, slot1)
		slot0_1:StateEnterFixHandle(slot0, slot1)
	end)

	slot2 = slot0_1.characterHandleController

	slot2:AddStateExitFixCompleteFunc(function (slot0, slot1)
	end)

	slot0_1.objTfList = {}
	slot0_1.toolIdMap = {}

	if slot0_1.behaviourTreeOwner then
		slot2, slot3 = slot0_1:GetDataVO():GetPersonality()

		LuaHelper.NodeCanvasSetIntVariableValue(slot0_1.behaviourTreeOwner, "personality", slot2)
		LuaHelper.NodeCanvasSetIntVariableValue(slot0_1.behaviourTreeOwner, "proactive", slot3)
	end
end

slot0_0.StateEnterHandle = function(slot0, slot1, slot2)
	if slot1 == slot1_0.LoadToolHandle then
		slot0:LoadInteractiveTool(slot2)
	end
end

slot0_0.StateEnterFixHandle = function(slot0, slot1, slot2)
	local slot3
	if slot1 == slot1_0.LoadToolHandle then
		slot3 = slot0.toolIdMap[slot2]
		slot3 = slot3 or slot0.currentToolId or slot0:GetToolId(slot2)

		if slot3 and slot0.objTfList[slot3] then
			pg.ViewUtils.SetLayer(slot0.objTfList[slot3], Layer.Default)
		end
	end
end

slot0_0.StateExitHandle = function(slot0, slot1, slot2)
	if slot1 == slot1_0.LoadToolHandle then
		slot0:UnLoadInteractiveTool(slot2)
	end
end

slot0_0.GetToolId = function(slot0, slot1)
	if slot1 ~= 0 then
		return slot1
	end
end

slot0_0.LoadInteractiveTool = function(slot0, slot1)
	local slot3, slot4, slot6
	slot1 = IslandAnimationAttachmentHelper.ResolveId(slot0:GetAnimator(), slot1)
	slot0.currentToolId = slot1
	slot0.toolIdMap[slot1] = slot1
	slot3 = slot0.objTfList[slot1]

	if slot3 then
		setActive(slot3, true)
		setParent(slot3, slot0._tf)
		pg.ViewUtils.SetLayer(slot3, Layer.UIHidden)

		return
	end

	slot4 = pg.island_animation_attachments[slot1]
	slot5 = slot4.model

	if slot1 == pg.island_set.island_manage_animation_extroversion.key_value_int or slot1 == pg.island_set.island_manage_animation_introverted.key_value_int then
		slot6 = slot0.behaviourTreeOwner.graph.blackboard:GetVariable("systemId").value

		if slot6 ~= 0 then
			slot5 = pg.island_manage_restaurant[slot6].performance_param
		end
	end

	slot0.objTfList[slot1] = Object.Instantiate(LoadAny(slot5, nil)).transform
	GetOrAddComponent(slot0.objTfList[slot1], typeof(Animator)).runtimeAnimatorController = LoadAny(slot4.animator, nil, typeof(RuntimeAnimatorController))

	setParent(slot0.objTfList[slot1], slot0._tf)
	pg.ViewUtils.SetLayer(slot0.objTfList[slot1], Layer.UIHidden)
end

slot0_0.UnLoadInteractiveTool = function(slot0, slot1)
	slot1 = slot0.toolIdMap[slot1] or IslandAnimationAttachmentHelper.ResolveId(slot0:GetAnimator(), slot1)

	if slot0.objTfList[slot1] then
		setActive(slot0.objTfList[slot1], false)
	end
end

slot0_0.DestroyInteractiveTools = function(slot0)
	for slot4, slot5 in pairs(slot0.objTfList) do
		Object.Destroy(slot5.gameObject)
	end

	slot0.objTfList = {}
end

return slot0_0
