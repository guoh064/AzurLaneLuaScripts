slot0 = class("WorldActivateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(33101, slot2_1, 33102, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(WorldProxy)

			slot1:NetUpdateWorld(slot0.world, slot0.global_flag_list or {}, slot2_1.camp)
			slot1:NetUpdateWorldCountInfo(slot0.count_info)
			slot1:NetUpdateWorldMapPressing({})
			slot1:NetUpdateWorldPressingAward(slot0.chapter_award)
			slot1:NetUpdateWorldPortShopMark(slot0.port_list, slot0.new_flag_port_list)
			nowWorld():GetBossProxy():GenFleet()
			slot0_1:sendNotification(GAME.WORLD_ACTIVATE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_activate_error_", slot0.result))
		end
	end)
end

return slot0
