local slot0_0
slot0_0 = class("ClassResourcePage", import(".ResourcePage"))

slot0_0.getUIName = function(slot0)
	return "ClassResourcePage"
end

slot0_0.getResource = function(slot0)
	return {
		"ui/classresourcepage",
		"ui/resourcefieldui_atlas"
	}
end

slot0_0.Load = function(slot0_1, slot1_1)
	if slot0_1._state ~= slot0_0.STATES.NONE or slot0_1.isDownloadingResource then
		return
	end

	slot0_1.isDownloadingResource = true

	SplitPackConst.DownloadByLuaArr(slot0_1:getResource(), function ()
		slot0_1.isDownloadingResource = nil

		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot0_0.super.Load(slot0_1, slot1_1)
	end)
end

slot0_0.OnUpgrade = function(slot0)
	slot0:emit(ClassMediator.UPGRADE_FIELD, slot0.resourceField:GetUpgradeType())
end

return slot0_0
