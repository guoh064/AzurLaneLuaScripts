local slot0_0
slot0_0 = class("MainBasePanel", import(".MainBaseView"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.contextData = slot3
	slot0.btns = slot0:GetBtns()

	slot0:Register()
end

slot0_0.Init = function(slot0)
	for slot4, slot5_1 in ipairs(slot0.btns) do
		onButton(slot0, slot5_1:GetTarget(), function ()
			slot5_1:OnClick()
		end, SFX_PANEL)
		slot5_1:Flush(true)
	end
end

slot0_0.Register = function(slot0_1)
	slot0_1:bind(PlayerProxy.UPDATED, function (slot0)
		slot0_1:Refresh()
	end)
end

slot0_0.Refresh = function(slot0)
	for slot4, slot5 in ipairs(slot0.btns) do
		slot5:Flush(false)
	end
end

slot0_0.ShowOrHideBtnEffect = function(slot0)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	for slot4, slot5 in ipairs(slot0.btns) do
		slot5:Dispose()
	end

	slot0.btns = {}

	slot0:OnDispose()
end

slot0_0.GetBtns = function(slot0)
	return {}
end

slot0_0.OnDispose = function(slot0)
end

return slot0_0
