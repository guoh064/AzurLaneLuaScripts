slot0 = class("CommanderFormationOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot13, slot15, slot16, slot17, slot18, slot19, slot20, slot3_1, slot7_1, slot11_1, slot12_1, slot16_1, slot22_1, slot14_1
	slot3_1 = slot1:getBody().data
	slot4 = slot3_1.FleetType
	slot5 = getProxy(CommanderProxy)
	slot6 = getProxy(ChapterProxy)
	slot7_1 = getProxy(FleetProxy)
	slot8 = slot3_1.data

	if slot8.type == LevelUIConst.COMMANDER_OP_RENAME then
		slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB_NAME, {
			id = slot8.id,
			name = slot8.str,
			onFailed = slot8.onFailed
		})

		return
	end

	if slot4 == LevelUIConst.FLEET_TYPE_SELECT then
		local slot10_1
		slot9 = slot8.id
		slot10_1 = slot3_1.fleetId
		slot11 = slot3_1.chapterId

		if slot8.type == LevelUIConst.COMMANDER_OP_RECORD_PREFAB then
			slot13 = slot7_1:getFleetById(slot10_1):getCommanders()

			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB, {
				id = slot9,
				commanders = slot13
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_USE_PREFAB then
			slot0_1:sendNotification(GAME.USE_COMMANDER_PREFBA, {
				pid = slot9,
				fleetId = slot10_1
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_REST_ALL then
			seriesAsync({
				function (slot0)
					slot0_1:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
						commanderId = 0,
						pos = 1,
						fleetId = slot10_1,
						callback = slot0
					})
				end,
				function (slot0)
					slot0_1:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
						commanderId = 0,
						pos = 2,
						fleetId = slot10_1,
						callback = slot0
					})
				end
			})
		end

		return
	end

	if slot4 == LevelUIConst.FLEET_TYPE_EDIT then
		local slot21_1
		slot9 = slot8.id
		slot10 = slot5:getPrefabFleetById(slot9)
		slot11_1 = slot3_1.index
		slot12_1 = slot3_1.chapterId

		if slot8.type == LevelUIConst.COMMANDER_OP_RECORD_PREFAB then
			slot13 = slot6:getChapterById(slot12_1)
			slot15 = slot13:getEliteFleetCommanders()[slot11_1]

			if table.getCount(slot15) == 0 then
				return
			end

			slot16_1 = {}

			for slot20 = 1, 2 do
				slot22_1 = slot5:getCommanderById(slot15[slot20])

				if slot22_1 then
					slot16_1[slot20] = slot22_1
				end
			end

			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB, {
				id = slot9,
				commanders = slot16_1
			})
			slot6:updateChapter(slot13)
			slot0_1:sendNotification(GAME.COMMANDER_ELIT_FORMATION_OP_DONE, {
				chapterId = slot13.id,
				index = slot11_1
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_USE_PREFAB then
			slot13 = {}

			for slot17 = 1, 2 do
				slot18 = slot10:getCommanderByPos(slot17)

				if slot18 then
					slot19, slot20 = Commander.canEquipToEliteChapter(slot12_1, slot11_1, slot17, slot18.id)

					if not slot19 then
						pg.TipsMgr.GetInstance():ShowTips(slot20)

						return
					end
				end
			end

			slot14_1 = slot6:getChapterById(slot12_1)

			if slot10:isSameId(slot14_1:getEliteFleetCommanders()[slot11_1]) then
				return
			end

			for slot20 = 1, 2 do
				slot21_1 = slot10:getCommanderByPos(slot20)

				if slot21_1 then
					slot0_1:sendNotification(GAME.SELECT_ELIT_CHAPTER_COMMANDER, {
						chapterId = slot12_1,
						index = slot11_1,
						pos = slot20,
						commanderId = slot21_1.id
					})
				else
					slot0_1:sendNotification(GAME.SELECT_ELIT_CHAPTER_COMMANDER, {
						commanderId = 0,
						chapterId = slot12_1,
						index = slot11_1,
						pos = slot20
					})
				end
			end

			slot0_1:sendNotification(GAME.COMMANDER_ELIT_FORMATION_OP_DONE, {
				chapterId = slot14_1.id,
				index = slot11_1
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_REST_ALL then
			slot13 = slot6:getChapterById(slot12_1)

			for slot17 = 1, 2 do
				slot21_1 = {
					commanderId = 0,
					chapterId = slot12_1,
					index = slot11_1,
					pos = slot17
				}

				slot0_1:sendNotification(GAME.SELECT_ELIT_CHAPTER_COMMANDER, slot21_1)
			end

			slot0_1:sendNotification(GAME.COMMANDER_ELIT_FORMATION_OP_DONE, {
				chapterId = slot13.id,
				index = slot11_1
			})
		end
	elseif slot4 == LevelUIConst.FLEET_TYPE_ACTIVITY then
		slot9 = slot8.id
		slot10 = slot5:getPrefabFleetById(slot9)
		slot11_1 = slot3_1.fleetId
		slot12_1 = slot3_1.actId

		if slot8.type == LevelUIConst.COMMANDER_OP_RECORD_PREFAB then
			slot14_1 = slot7_1:getActivityFleets()[slot12_1][slot11_1]:getCommanders()

			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB, {
				id = slot9,
				commanders = slot14_1
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_USE_PREFAB then
			slot13 = {}
			slot14_1 = slot7_1:getActivityFleets()[slot12_1]
			slot15 = pg.activity_template[slot12_1]
			slot16_1 = slot15 and slot15.type or 0

			slot17 = function(slot0)
				local slot6
				for slot4, slot5 in pairs(slot14_1) do
					slot6 = slot11_1 ~= slot4

					if slot16_1 == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 or slot16_1 == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE or slot16_1 == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE then
						slot6 = slot4 == ActivityBossMediatorTemplate.GetPairedFleetIndex(slot11_1)
					end

					if slot6 then
						for slot11, slot12 in pairs(slot5:getCommanders()) do
							if slot0 == slot12.id then
								return slot4, slot11
							end
						end
					end
				end

				return nil
			end

			for slot21_1 = 1, 2 do
				slot22_1 = slot10:getCommanderByPos(slot21_1)

				if slot22_1 then
					local slot23_1, slot24_1
					slot23_1, slot24_1 = slot17(slot22_1.id)

					if slot23_1 and slot24_1 then
						table.insert(slot13, function (slot0_2)
							local slot3
							slot3 = pg.MsgboxMgr.GetInstance()

							slot3:ShowMsgBox({
								content = i18n("comander_repalce_tip", Fleet.DEFAULT_NAME[slot23_1], slot24_1 == 1 and i18n("commander_main_pos") or i18n("commander_assistant_pos")),
								onYes = function ()
									local slot0, slot1
									slot0 = slot14_1[slot23_1]

									slot0:updateCommanderByPos(slot24_1, nil)
									slot7_1:updateActivityFleet(slot12_1, slot23_1, slot0)

									slot1 = slot14_1[slot11_1]

									slot1:updateCommanderByPos(slot21_1, slot22_1)
									slot7_1:updateActivityFleet(slot12_1, slot11_1, slot1)
									slot0_2()
								end,
								onNo = slot0_2
							})
						end)
					else
						table.insert(slot13, function (slot0)
							local slot1
							slot1 = slot14_1[slot11_1]

							slot1:updateCommanderByPos(slot21_1, slot22_1)
							slot7_1:updateActivityFleet(slot12_1, slot11_1, slot1)
							slot0()
						end)
					end
				else
					table.insert(slot13, function (slot0)
						local slot1
						slot1 = slot14_1[slot11_1]

						slot1:updateCommanderByPos(slot21_1, nil)
						slot7_1:updateActivityFleet(slot12_1, slot11_1, slot1)
						slot0()
					end)
				end
			end

			seriesAsync(slot13, function ()
				slot0_1:sendNotification(GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE, {
					actId = slot12_1,
					fleetId = slot11_1
				})
			end)
		elseif slot8.type == LevelUIConst.COMMANDER_OP_REST_ALL then
			slot13 = slot7_1:getActivityFleets()[slot12_1][slot11_1]

			for slot17 = 1, 2 do
				local slot21_1_1
				slot21_1_1 = nil

				slot13:updateCommanderByPos(slot17, slot21_1_1)
			end

			slot7_1:updateActivityFleet(slot12_1, slot11_1, slot13)
			slot0_1:sendNotification(GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE, {
				actId = slot12_1,
				fleetId = slot11_1
			})
		end
	elseif slot4 == LevelUIConst.FLEET_TYPE_WORLD then
		local slot11_1_1, slot14_1_1, slot15_1
		slot9 = slot8.id
		slot10 = slot5:getPrefabFleetById(slot9)
		slot11_1_1 = slot3_1.fleets
		slot14_1_1 = slot11_1_1[slot3_1.fleetType][slot3_1.fleetIndex]
		slot15_1 = Fleet.New({
			ship_list = {},
			commanders = slot14_1_1.commanders
		})

		if slot8.type == LevelUIConst.COMMANDER_OP_RECORD_PREFAB then
			slot16 = slot15_1:getCommanders()

			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB, {
				id = slot9,
				commanders = slot16
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_USE_PREFAB then
			slot16 = {}

			slot17 = function(slot0)
				for slot4, slot5 in pairs(slot11_1_1) do
					for slot9, slot10 in pairs(slot5) do
						if slot14_1_1 ~= slot10 then
							for slot14, slot15 in ipairs(slot10.commanders) do
								if slot15.id == slot0 then
									return slot4, slot9, slot15.pos
								end
							end
						end
					end
				end

				return nil
			end

			for slot21_1_1 = 1, 2 do
				local slot22_1_1
				slot22_1_1 = slot10:getCommanderByPos(slot21_1_1)

				if slot22_1_1 then
					local slot23_1_1, slot24_1_1, slot25_1
					slot23_1_1, slot24_1_1, slot25_1 = slot17(slot22_1_1.id)

					if slot23_1_1 and slot24_1_1 and slot25_1 then
						table.insert(slot16, function (slot0_2)
							local slot3
							slot3 = slot24_1_1
							slot3 = pg.MsgboxMgr.GetInstance()

							slot3:ShowMsgBox({
								content = i18n("comander_repalce_tip", Fleet.DEFAULT_NAME[slot3 + (slot23_1_1 == FleetType.Submarine and 10 or 0)], slot25_1 == 1 and i18n("commander_main_pos") or i18n("commander_assistant_pos")),
								onYes = function ()
									local slot0, slot1
									slot0 = slot11_1_1[slot23_1_1][slot24_1_1]
									slot1 = Fleet.New({
										ship_list = {},
										commanders = slot0.commanders
									})

									slot1:updateCommanderByPos(slot21_1_1, nil)

									slot0.commanders = slot1:outputCommanders()

									slot15_1:updateCommanderByPos(slot21_1_1, slot22_1_1)

									slot14_1_1.commanders = slot15_1:outputCommanders()

									slot0_2()
								end,
								onNo = slot0_2
							})
						end)
					else
						table.insert(slot16, function (slot0)
							slot15_1:updateCommanderByPos(slot21_1_1, slot22_1_1)

							slot14_1_1.commanders = slot15_1:outputCommanders()

							slot0()
						end)
					end
				else
					table.insert(slot16, function (slot0)
						slot15_1:updateCommanderByPos(slot21_1_1, nil)

						slot14_1_1.commanders = slot15_1:outputCommanders()

						slot0()
					end)
				end
			end

			seriesAsync(slot16, function ()
				slot0_1:sendNotification(GAME.COMMANDER_WORLD_FORMATION_OP_DONE, {
					fleet = slot15_1
				})
			end)
		elseif slot8.type == LevelUIConst.COMMANDER_OP_REST_ALL then
			local slot19_1
			for slot19 = 1, 2 do
				slot15_1:updateCommanderByPos(slot19, nil)
			end

			slot14_1_1.commanders = slot15_1:outputCommanders()
			slot19_1 = {
				fleet = slot15_1
			}

			slot0_1:sendNotification(GAME.COMMANDER_WORLD_FORMATION_OP_DONE, slot19_1)
		end
	elseif slot4 == LevelUIConst.FLEET_TYPE_BOSSRUSH then
		local slot11_1_2, slot12_1_1, slot14_1_2
		slot9 = slot8.id
		slot10 = slot5:getPrefabFleetById(slot9)
		slot11_1_2 = slot3_1.fleetId
		slot12_1_1 = slot3_1.actId

		if slot8.type == LevelUIConst.COMMANDER_OP_RECORD_PREFAB then
			slot14_1_2 = slot7_1:getActivityFleets()[slot12_1_1][slot11_1_2]:getCommanders()

			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB, {
				id = slot9,
				commanders = slot14_1_2
			})
		elseif slot8.type == LevelUIConst.COMMANDER_OP_USE_PREFAB then
			slot13 = {}
			slot14_1_2 = {}

			_.each(slot3_1.fleets, function (slot0)
				slot14_1_2[slot0.id] = slot0
			end)

			slot15 = function(slot0)
				for slot4, slot5 in pairs(slot14_1_2) do
					if slot11_1_2 ~= slot4 then
						for slot11, slot12 in pairs(slot5:getCommanders()) do
							if slot0 == slot12.id then
								return slot4, slot11
							end
						end
					end
				end

				return nil
			end

			for slot19_1 = 1, 2 do
				local slot20_1
				slot20_1 = slot10:getCommanderByPos(slot19_1)

				if slot20_1 then
					local slot21_1_2, slot22_1_2
					slot21_1_2, slot22_1_2 = slot15(slot20_1.id)

					if slot21_1_2 and slot22_1_2 then
						table.insert(slot13, function (slot0_2)
							local slot4
							slot4 = pg.MsgboxMgr.GetInstance()

							slot4:ShowMsgBox({
								content = i18n("comander_repalce_tip", Fleet.DEFAULT_NAME[table.indexof(slot3_1.fleets, slot14_1_2[slot21_1_2])], slot22_1_2 == 1 and i18n("commander_main_pos") or i18n("commander_assistant_pos")),
								onYes = function ()
									local slot0, slot1
									slot0 = slot14_1_2[slot21_1_2]

									slot0:updateCommanderByPos(slot22_1_2, nil)
									slot7_1:updateActivityFleet(slot12_1_1, slot21_1_2, slot0)

									slot1 = slot14_1_2[slot11_1_2]

									slot1:updateCommanderByPos(slot19_1, slot20_1)
									slot7_1:updateActivityFleet(slot12_1_1, slot11_1_2, slot1)
									slot0_2()
								end,
								onNo = slot0_2
							})
						end)
					else
						table.insert(slot13, function (slot0)
							local slot1
							slot1 = slot14_1_2[slot11_1_2]

							slot1:updateCommanderByPos(slot19_1, slot20_1)
							slot7_1:updateActivityFleet(slot12_1_1, slot11_1_2, slot1)
							slot0()
						end)
					end
				else
					table.insert(slot13, function (slot0)
						local slot1
						slot1 = slot14_1_2[slot11_1_2]

						slot1:updateCommanderByPos(slot19_1, nil)
						slot7_1:updateActivityFleet(slot12_1_1, slot11_1_2, slot1)
						slot0()
					end)
				end
			end

			seriesAsync(slot13, function ()
				slot0_1:sendNotification(GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE, {
					actId = slot12_1_1,
					fleetId = slot11_1_2
				})
			end)
		elseif slot8.type == LevelUIConst.COMMANDER_OP_REST_ALL then
			slot13 = slot7_1:getActivityFleets()[slot12_1_1][slot11_1_2]

			for slot17 = 1, 2 do
				slot13:updateCommanderByPos(slot17, nil)
			end

			slot7_1:updateActivityFleet(slot12_1_1, slot11_1_2, slot13)
			slot0_1:sendNotification(GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE, {
				actId = slot12_1_1,
				fleetId = slot11_1_2
			})
		end
	end
end

return slot0
