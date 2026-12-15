local slot0_0
slot0_0 = class("IslandCheaterTavernMenuPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandCheaterTavernMenuUI"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.AddListeners = function(slot0)
end

slot0_0.RemoveListeners = function(slot0)
end

slot0_0.OnInit = function(slot0)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:Flush()
end

slot0_0.Flush = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
end

slot0_0.OnHide = function(slot0)
end

return slot0_0
