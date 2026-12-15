slot0 = class("IslandASynLoadAndCacheSubView", import(".IslandASynLoadSubView"))

slot0.LoadUI = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1:GetPoolMgr()

	slot2:GetUI(slot0_1:GetUIName(), function (slot0)
		setParent(slot0, slot0_1:GetUIParent())
		slot1_1(slot0)
	end)
end

slot0.UnloadUI = function(slot0)
	if not slot0._go then
		return
	end

	slot0:GetPoolMgr():ReturnUI(slot0:GetUIName(), slot0._go)
end

return slot0
