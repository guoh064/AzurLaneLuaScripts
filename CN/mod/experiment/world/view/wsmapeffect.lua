local slot0_0
slot0_0 = class("WSMapEffect", import(".WSMapTransform"))
slot0_0.Fields = {
	resPath = "string",
	resName = "string"
}

slot0_0.Dispose = function(slot0)
	slot0:Unload()
	slot0_0.super.Dispose(slot0)
end

slot0_0.Setup = function(slot0, slot1, slot2)
	slot0.resPath = slot1
	slot0.resName = slot2
end

slot0_0.Load = function(slot0_1, slot1_1)
	slot0_1:LoadModel(WorldConst.ModelPrefab, slot0_1.resPath, slot0_1.resName, true, function ()
		setParent(slot0_1.model, slot0_1.transform, false)

		return existCall(slot1_1)
	end)
end

slot0_0.Unload = function(slot0)
	slot0:UnloadModel()
end

return slot0_0
