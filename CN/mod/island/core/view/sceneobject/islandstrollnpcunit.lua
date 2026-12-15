local slot0_0
slot0_0 = class("IslandStrollNpcUnit", import(".IslandDressupNpcUnit"))

slot0_0.SetupBt = function(slot0)
	if not slot0.behaviourTreeOwner then
		return
	end

	LuaHelper.NodeCanvasSetIntVariableValue(slot0.behaviourTreeOwner, "pathId", slot0.data:GetPath())
	slot0_0.super.SetupBt(slot0)
end

return slot0_0
