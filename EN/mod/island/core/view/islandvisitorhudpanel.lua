slot0 = class("IslandVisitorHudPanel", import("Mod.Island.Core.View.IslandBaseHudPanel"))

slot0.GetUIName = function(slot0)
	return "IslandVisitorHud"
end

slot0.OnInit = function(slot0)
	local slot2, slot3
	slot0.nameTF = slot0._tf:Find("name")
	slot0.playerId = tonumber(slot0.param1)

	if not slot0.playerId then
		return
	end

	slot2 = getProxy(IslandProxy):GetSharedIsland()
	slot3 = getProxy(IslandProxy):GetIsland():GetVisitorAgency():GetPlayer(slot0.playerId)
	slot3 = slot3 or slot2:GetVisitorAgency():GetPlayer(slot0.playerId)
	slot0.name = slot3:GetName()

	setText(slot0.nameTF, slot0.name)
end

return slot0
