local slot0_0
slot0_0 = class("CourtYardVisitorShipModule", import(".CourtYardShipModule"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.nameTF = slot0._tf:Find("name")

	setText(slot0.nameTF, slot0.data:GetName())
end

slot0_0.InitAttachment = function(slot0)
end

slot0_0.OnBeginDrag = function(slot0)
end

slot0_0.OnDragging = function(slot0, slot1)
end

slot0_0.OnDragEnd = function(slot0, slot1)
end

slot0_0.OnInimacyChange = function(slot0, slot1)
end

slot0_0.OnCoinChange = function(slot0, slot1)
end

return slot0_0
