slot0 = class("WorldBossBattleQuitCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot5, slot6, slot7, slot9
	slot3 = slot1:getBody().id

	if not slot3 then
		return
	end

	slot5 = nowWorld():GetBossProxy()
	slot6 = slot5:GetBossById(slot3)

	if slot6 and not slot5:IsSelfBoss(slot6) then
		slot5:RemoveCacheBoss(slot3)

		slot7 = getProxy(ChatProxy)
		slot12 = slot6.lastTime

		for slot12, slot13 in ipairs(slot7:GetMessagesByUniqueId(slot3 .. "_" .. slot12)) do
			slot13.args.isDeath = true

			slot7:UpdateMsg(slot13)
		end

		slot9 = getProxy(GuildProxy)
		slot14 = slot6.lastTime

		for slot14, slot15 in ipairs(slot9:GetMessagesByUniqueId(slot3 .. "_" .. slot14)) do
			slot15.args.isDeath = true

			slot9:UpdateMsg(slot15)
		end
	end
end

return slot0
