slot0 = class("LoadLive2dRequestPackage", import(".RequestPackage"))

slot0.__call = function(slot0_1)
	local slot1
	if slot0_1.stopped then
		return
	end

	slot1 = ResourceMgr.Inst

	slot1:getAssetAsync(slot0_1.path, slot0_1.name, UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		if slot0_1.stopped then
			return
		end

		if slot0_1.onLoaded then
			slot0_1.onLoaded(Object.Instantiate(slot0))
		end
	end), true, true)

	return slot0_1
end

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.path = slot1
	slot0.name = slot2
	slot0.onLoaded = slot3
end

return slot0
