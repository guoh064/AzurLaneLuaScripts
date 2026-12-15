local slot0_0
slot0_0 = class("CourtYardReversePacmanController", import(".CourtYardController"))

slot0_0.SetUp = function(slot0)
	slot0_0.super.SetUp(slot0)
	slot0:AddChatTimer()
end

slot0_0.Dispose = function(slot0)
	slot0:RemoveChatTimer()
	slot0_0.super.Dispose(slot0)
end

slot0_0.AddChatTimer = function(slot0_1)
	slot0_1.chatTimer = Timer.New(function ()
		local slot0, slot3
		slot0 = slot0_1:GetShipChat()

		if slot0 == 0 then
			return
		end

		slot3 = slot0_1.storey:GetShip(ShipGroup.getDefaultShipConfig(pg.ship_skin_template[pg.activity_chasing_character[slot0].skin_id].ship_group).id)

		if slot3 then
			slot3:ShowChatBubble()
		end
	end, math.random(CourtYardConst.REVERSE_PACMAN_CHAT_TIME[1], CourtYardConst.REVERSE_PACMAN_CHAT_TIME[2]), -1)

	slot0_1.chatTimer:Start()
end

slot0_0.GetShipChat = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in pairs(ReversePacmanTools.GetActivity():GetFavorabilityList()) do
		table.insert(slot1, slot6)
	end

	if #slot1 <= 0 then
		return 0
	end

	return slot1[math.random(1, #slot1)]
end

slot0_0.RemoveChatTimer = function(slot0)
	if slot0.chatTimer then
		slot0.chatTimer:Stop()

		slot0.chatTimer = nil
	end
end

return slot0_0
