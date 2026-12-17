local slot0_0
slot0_0 = class("MsgboxSubPanel", BaseSubPanel)

slot0_0.Load = function(slot0_1)
	local slot1
	if slot0_1._state ~= slot0_0.STATES.NONE then
		return
	end

	slot0_1._state = slot0_0.STATES.LOADING

	slot0_1:setAutoLoaderRegister(true)

	slot1 = pg.UIMgr.GetInstance()

	slot1:LoadingOn()

	slot1 = slot0_1._loader

	slot1:GetPrefab("ui/" .. slot0_1:getUIName(), "", false, function (slot0)
		slot0_1:Loaded(slot0)
		slot0_1:Init()
	end)
end

slot0_0.SetWindowSize = function(slot0, slot1)
	setSizeDelta(slot0.viewParent._window, slot1)
end

slot0_0.UpdateView = function(slot0, slot1)
	slot0:PreRefresh(slot1)
	slot0:OnRefresh(slot1)
	slot0:PostRefresh(slot1)
end

slot0_0.PreRefresh = function(slot0, slot1)
	slot0.viewParent:commonSetting(slot1)
	slot0:Show()
end

slot0_0.PostRefresh = function(slot0, slot1)
	slot0.viewParent:Loaded(slot1)
end

slot0_0.OnRefresh = function(slot0, slot1)
end

slot0_0.closeView = function(slot0)
	pg.MsgboxMgr.GetInstance():hide()
end

return slot0_0
