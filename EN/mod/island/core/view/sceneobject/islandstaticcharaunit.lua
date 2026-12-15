local slot0_0
slot0_0 = class("IslandStaticCharaUnit", import(".IslandSceneUnit"))

slot0_0.SetupBt = function(slot0)
	if not slot0.behaviourTreeOwner then
		return
	end

	if not slot0:GetView():IsInit() then
		slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("working", true)
	end

	slot0_0.super.SetupBt(slot0)
end

return slot0_0
