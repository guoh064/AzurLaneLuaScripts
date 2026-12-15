local slot0_0
slot0_0 = class("MsgboxSubPanel", BaseSubPanel)

slot0_0.Load = function(slot0_1)
	local slot1_1
	if slot0_1._state ~= slot0_0.STATES.NONE then
		return
	end

	slot0_1._state = slot0_0.STATES.LOADING
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:LoadingOn()

	slot1_1 = PoolMgr.GetInstance()

	slot1_1:GetUI(slot0_1:getUIName(), false, function (slot0)
		if slot0_1._state == slot0_0.STATES.DESTROY then
			pg.UIMgr.GetInstance():LoadingOff()
			slot1_1:ReturnUI(slot0_1:getUIName(), slot0)
		else
			slot0_1:Loaded(slot0)
			slot0_1:Init()
		end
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
