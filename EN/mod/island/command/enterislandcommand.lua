slot0 = class("EnterIslandCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot5, slot7
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.code
	slot5 = slot2.reconnect
	slot7 = getProxy(PlayerProxy):getRawData()

	if slot7 then
		slot8, slot9 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot7.level, IslandMediator.__cname)

		if not slot8 then
			pg.TipsMgr.GetInstance():ShowTips(slot9)

			return
		end
	end

	if slot4 and slot4 ~= "" then
		slot0:Send(0, slot4, slot5)
	else
		slot0:Send(slot3, 0, slot5)
	end
end

slot0.Send = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21202, {
		island_id = slot1_1,
		code = tostring(slot2)
	}, 21203, function (slot0_2)
		local slot1
		if slot0_2.result == 0 then
			local slot2_2, slot3_2
			slot1 = {}
			slot2_2 = slot0_1
			slot2_2 = slot2_2:IsSelf(slot1_1)

			table.insert(slot1, function (slot0)
				slot0_1:sendNotification(GAME.ISLAND_GET_DATA, {
					id = slot0_2.island_id,
					list = slot0_2.player_list,
					reconnect = slot3_1,
					checkCanEnterMap = slot0
				})
			end)

			slot3_2 = false

			table.insert(slot1, function (slot0)
				if slot2_2 then
					slot3_2 = getProxy(IslandProxy):GetIsland():GetSeasonAgency():NeedReset()

					if slot3_2 then
						slot0_1:sendNotification(GAME.ISLAND_RESET_SEASON, {
							callback = slot0
						})
					else
						slot0()
					end
				else
					slot0()
				end
			end)
			table.insert(slot1, function (slot0)
				if slot3_2 then
					slot0_1:sendNotification(GAME.ISLAND_GET_DATA, {
						id = slot0_2.island_id,
						list = slot0_2.player_list,
						reconnect = slot3_1,
						checkCanEnterMap = slot0
					})
				else
					slot0()
				end
			end)
			seriesAsync(slot1, function ()
				local slot0
				slot0 = slot2_2 and getProxy(IslandProxy):GetIsland()
				slot0 = slot0 or getProxy(IslandProxy):GetSharedIsland()

				slot0_1:sendNotification(GAME.ISLAND_ENTER_MAP, {
					islandId = slot0_2.island_id,
					mapId = slot0:GetMapId(),
					callback = function ()
						slot0_1:GoScene(slot0_2.island_id)
					end
				})
				getProxy(IslandProxy):EnterIsland(slot0_2.island_id)
			end)

			return
		end

		if slot0_2.result == 6 then
			slot0_1:sendNotification(GAME.ISLAND_QUEUE_UP, {
				pos = slot0_2.pos,
				id = slot0_2.island_id
			})
		elseif slot0_2.result == 19 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip5", pg.TimeMgr.GetInstance():DescCDTime(slot0_2.cd - pg.TimeMgr.GetInstance():GetServerTime())))
		elseif slot0_2.result == 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip1"))
		elseif slot0_2.result == 20 or slot0_2.result == 40 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip2"))
		elseif slot0_2.result == 9 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip3"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0_2.result] .. slot0_2.result)
		end
	end)
end

slot0.IsSelf = function(slot0, slot1)
	return getProxy(PlayerProxy):getRawData().id == slot1
end

slot0.GoScene = function(slot0, slot1)
	if slot0:IsSelf(slot1) then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.ISLAND, {
			id = slot1
		})
	else
		slot0:sendNotification(GAME.GO_SCENE, SCENE.SHARED_ISLAND, {
			id = slot1
		})
	end
end

return slot0
