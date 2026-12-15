local slot0_0
slot0_0 = class("FriendBlackListCard", import(".FriendCard"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.btn = slot0.tf:Find("frame/occupy_btn")
end

slot0_0.update = function(slot0, slot1)
	slot0_0.super.update(slot0, slot1)
end

return slot0_0
