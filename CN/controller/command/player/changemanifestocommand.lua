slot0 = class("ChangeManifestoCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = slot1:getBody().manifesto
	slot4_1 = getProxy(PlayerProxy)
	slot5_1 = slot4_1:getData()
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11009, {
		adv = slot3_1
	}, 11010, function (slot0)
		if slot0.result == 0 then
			slot5_1.manifesto = slot3_1

			slot4_1:updatePlayer(slot5_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("player_changeManifesto_ok"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("player_changeManifesto", slot0.result))
		end
	end)
end

return slot0
