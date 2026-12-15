local slot0_0
slot0_0 = class("WorldMediator", import("..base.ContextMediator"))
slot0_0.OnMapOp = "WorldMediator.OnMapOp"
slot0_0.OnMapReq = "WorldMediator.OnMapReq"
slot0_0.OnOpenLayer = "WorldMediator.OnOpenLayer"
slot0_0.OnOpenScene = "WorldMediator.OnOpenScene"
slot0_0.OnChangeScene = "WorldMediator.OnChangeScene"
slot0_0.OnOpenMarkMap = "WorldMediator.OnOpenMarkMap"
slot0_0.OnTriggerTaskGo = "WorldMediator.OnTriggerTaskGo"
slot0_0.OnAutoSubmitTask = "WorldMediator.OnAutoSubmitTask"
slot0_0.OnNotificationOpenLayer = "WorldMediator.OnNotificationOpenLayer"
slot0_0.OnStart = "WorldMediator.OnStart"
slot0_0.OnStartPerform = "WorldMediator.OnStartPerform"
slot0_0.OnStartAutoSwitch = "WorldMediator.OnStartAutoSwitch"
slot0_0.OnMoveAndOpenLayer = "WorldMediator.OnMoveAndOpenLayer"
slot0_0.OnFinishDelegate = "WorldMediator.OnFinishDelegate"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnMapOp, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_MAP_OP, slot1)
	end)
	slot0_1:bind(slot0_0.OnMapReq, function (slot0, slot1, slot2)
		assert(slot0_1.fetchCallback == nil)

		slot0_1.fetchCallback = slot2

		slot0_1:sendNotification(GAME.WORLD_MAP_REQ, {
			mapId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnOpenLayer, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, false, slot2)
	end)
	slot0_1:bind(slot0_0.OnOpenScene, function (slot0, slot1_2, ...)
		local slot2, slot3_2
		slot2 = {}

		if slot0_1.viewComponent:GetInMap() then
			table.insert(slot2, function (slot0)
				slot0_1.viewComponent:EaseOutMapUI(slot0)
			end)
		else
			table.insert(slot2, function (slot0)
				slot0_1.viewComponent:EaseOutAtlasUI(slot0)
			end)
		end

		slot3_2 = packEx(...)

		pg.UIMgr.GetInstance():LoadingOn()
		seriesAsync(slot2, function ()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:sendNotification(GAME.GO_SCENE, slot1_2, unpack(slot3_2, 1, slot3_2.len))
		end)
	end)
	slot0_1:bind(slot0_0.OnChangeScene, function (slot0, slot1_2, ...)
		local slot2, slot3_2
		slot2 = {}

		if slot0_1.viewComponent:GetInMap() then
			table.insert(slot2, function (slot0)
				slot0_1.viewComponent:EaseOutMapUI(slot0)
			end)
		else
			table.insert(slot2, function (slot0)
				slot0_1.viewComponent:EaseOutAtlasUI(slot0)
			end)
		end

		slot3_2 = packEx(...)

		pg.UIMgr.GetInstance():LoadingOn()
		seriesAsync(slot2, function ()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:sendNotification(GAME.CHANGE_SCENE, slot1_2, unpack(slot3_2, 1, slot3_2.len))
		end)
	end)
	slot0_1:bind(slot0_0.OnStart, function (slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8
		if slot3:GetLimitDamageLevel() < slot2.damageLevel then
			nowWorld():TriggerAutoFight(false)

			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideYes = true,
				content = i18n("world_low_morale")
			})
		else
			slot4 = slot0_1
			slot5 = slot4
			slot4 = slot4.sendNotification
			slot6 = GAME.BEGIN_STAGE
			slot7 = {
				system = SYSTEM_WORLD,
				stageId = slot1
			}
			slot8 = slot3:GetHP() and slot3:GetHP() / slot3:GetMaxHP()
			slot7.hpRate = slot8 or nil

			slot4(slot5, slot6, slot7)
		end
	end)
	slot0_1:bind(slot0_0.OnStartPerform, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_PERFORM,
			stageId = slot1,
			exitCallback = slot2
		})
	end)
	slot0_1:bind(slot0_0.OnAutoSubmitTask, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_AUTO_SUMBMIT_TASK, {
			taskId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.OnFinishDelegate, function (slot0)
		pg.m02:sendNotification(GAME.END_CHAPTER_AUTO, {})
	end)
	slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())
end

slot0_0.listNotificationInterests = function(slot0)
	local slot2, slot1_1
	slot1_1 = {
		PlayerProxy.UPDATED,
		GAME.WORLD_MAP_OP_DONE,
		GAME.BEGIN_STAGE_DONE,
		GAME.WORLD_STAMINA_EXCHANGE_DONE,
		WorldInventoryMediator.OnMap,
		WorldCollectionMediator.ON_MAP,
		slot0_0.OnOpenMarkMap,
		GAME.WORLD_TRIGGER_TASK_DONE,
		GAME.WORLD_SUMBMIT_TASK_DONE,
		GAME.WORLD_AUTO_SUMBMIT_TASK_DONE,
		GAME.WORLD_ITEM_USE_DONE,
		GAME.WORLD_RETREAT_FLEET,
		slot0_0.OnTriggerTaskGo,
		GAME.WORLD_MAP_REQ_DONE,
		slot0_0.OnNotificationOpenLayer,
		GAME.WORLD_TRIGGER_AUTO_FIGHT,
		GAME.WORLD_TRIGGER_AUTO_SWITCH,
		slot0_0.OnStartAutoSwitch,
		slot0_0.OnMoveAndOpenLayer,
		GAME.END_CHAPTER_AUTO_DONE,
		GAME.START_WORLD_CHAPTER_AUTO_DONE
	}
	slot2 = WorldGuider.GetInstance()

	_.each(slot2:GetWorldGuiderNotifies(), function (slot0)
		slot1_1[#slot1_1 + 1] = slot0
	end)

	return slot1_1
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getName()
	slot3_1 = slot1:getBody()
	slot4_1 = WorldGuider.GetInstance()

	slot4_1:WorldGuiderNotifyHandler(slot2_1, slot3_1, slot0_1.viewComponent)

	slot4_1 = nowWorld()

	switch(slot2_1, {
		[GAME.WORLD_MAP_OP_DONE] = function ()
			local slot2, slot3, slot4, slot0_2, slot1_2
			slot0_2 = slot3_1.mapOp
			slot1_2 = slot0_1.viewComponent:GetCommand(slot0_2.depth)

			if slot3_1.result ~= 0 then
				slot1_2:OpDone()

				if slot3_1.result == 130 then
					slot4_1.staminaMgr:Show()
				end

				return
			end

			slot2 = {}
			slot3 = nil

			slot0_1.viewComponent:RegistMapOp(slot0_2)

			if #slot0_2.drops > 0 then
				if slot0_2.op == WorldConst.OpReqCatSalvage then
					local slot4_2
					slot4_2 = slot4_1:GetFleet(slot0_2.id):GetSalvageScoreRarity()

					if slot4_1.isAutoFight then
						slot4_1:AddAutoInfo("salvage", {
							drops = slot0_2.drops,
							rarity = slot4_2
						})
					else
						table.insert(slot2, function (slot0)
							slot0_1.viewComponent:DisplayAwards(slot0_2.drops, {
								title = "commander",
								titleExtra = tostring(slot4_2)
							}, slot0)
						end)
					end
				elseif slot4_1.isAutoFight then
					slot4_1:AddAutoInfo("drops", slot0_2.drops)
				else
					table.insert(slot2, function (slot0)
						slot0_1.viewComponent:DisplayAwards(slot0_2.drops, {}, slot0)
					end)
				end
			end

			if slot0_2.routine then
				slot3 = function()
					slot0_2:routine()
				end
			else
				slot4 = slot0_2.op
				slot2_1 = WorldConst.ReqName[slot4]

				assert(slot2_1, "invalid operation: " .. slot4)

				if slot4 == WorldConst.OpReqTask then
					-- Nothing
				elseif slot4 == WorldConst.OpReqPressingMap or slot4 == WorldConst.OpReqCatSalvage then
					local slot5_2
					slot5_2 = slot2
					slot2 = {}

					slot3 = function()
						slot1_2:OpDone(slot2_1 .. "Done", slot0_2, slot5_2)
					end
				else
					slot3 = function()
						slot1_2:OpDone(slot2_1 .. "Done", slot0_2)
					end
				end
			end

			seriesAsync(slot2, slot3)
		end,
		[PlayerProxy.UPDATED] = function ()
			slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getRawData())
		end,
		[GAME.BEGIN_STAGE_DONE] = function ()
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3_1)
		end,
		[GAME.WORLD_STAMINA_EXCHANGE_DONE] = function ()
			local slot0
			if not slot0_1.viewComponent:GetInMap() then
				slot0 = slot0_1.viewComponent.svFloatPanel

				if slot0:isShowing() then
					slot0:UpdateCost()
				end
			end
		end,
		[WorldInventoryMediator.OnMap] = function ()
			slot0_1.viewComponent:Op("OpFocusTargetEntrance", slot3_1)
		end,
		[WorldCollectionMediator.ON_MAP] = function ()
			slot0_1.viewComponent:Op("OpFocusTargetEntrance", slot3_1)
		end,
		[slot0_0.OnOpenMarkMap] = function ()
			slot0_1.viewComponent:Op("OpShowMarkOverview", slot3_1)
		end,
		[GAME.WORLD_TRIGGER_TASK_DONE] = function ()
			pg.WorldToastMgr.GetInstance():ShowToast(slot3_1.task, false)
		end,
		[GAME.WORLD_SUMBMIT_TASK_DONE] = function ()
			local slot0, slot1_2
			slot0 = {}
			slot1_2 = slot3_1.task

			if #slot1_2.config.task_ed > 0 then
				table.insert(slot0, function (slot0)
					pg.NewStoryMgr.GetInstance():Play(slot1_2.config.task_ed, slot0, true)
				end)
			end

			if slot3_1.drops and #slot3_1.drops > 0 then
				if slot4_1.isAutoFight then
					slot4_1:AddAutoInfo("drops", slot3_1.drops)
				else
					table.insert(slot0, function (slot0)
						slot0_1.viewComponent:DisplayAwards(slot3_1.drops, {}, slot0)
					end)
				end
			end

			for slot5, slot6_2 in ipairs(slot3_1.expfleets) do
				table.insert(slot0, function (slot0)
					slot0_1.viewComponent:emit(BaseUI.ON_SHIP_EXP, {
						title = "without word",
						oldShips = slot6_2.oldships,
						newShips = slot6_2.newships
					}, slot0)
				end)
			end

			seriesAsync(slot0, function ()
				pg.WorldToastMgr.GetInstance():ShowToast(slot1_2, true)
			end)
		end,
		[GAME.WORLD_AUTO_SUMBMIT_TASK_DONE] = function ()
			local slot0, slot1_2
			slot0 = {}
			slot1_2 = slot3_1.task

			if #slot1_2.config.task_ed > 0 then
				table.insert(slot0, function (slot0)
					pg.NewStoryMgr.GetInstance():Play(slot1_2.config.task_ed, slot0, true)
				end)
			end

			if slot3_1.drops and #slot3_1.drops > 0 then
				if slot4_1.isAutoFight then
					slot4_1:AddAutoInfo("drops", slot3_1.drops)
				else
					table.insert(slot0, function (slot0)
						slot0_1.viewComponent:DisplayAwards(slot3_1.drops, {}, slot0)
					end)
				end
			end

			for slot5, slot6_2 in ipairs(slot3_1.expfleets) do
				table.insert(slot0, function (slot0)
					slot0_1.viewComponent:emit(BaseUI.ON_SHIP_EXP, {
						title = "without word",
						oldShips = slot6_2.oldships,
						newShips = slot6_2.newships
					}, slot0)
				end)
			end

			seriesAsync(slot0, function ()
				pg.WorldToastMgr.GetInstance():ShowToast(slot1_2, true)
				slot0_1.viewComponent:GetCommand():OpDone("OpAutoSubmitTaskDone", slot1_2)
			end)
		end,
		[GAME.WORLD_ITEM_USE_DONE] = function ()
			local slot4, slot0_2, slot1_2, slot2_2
			slot0_2 = slot3_1.item
			slot1_2 = slot3_1.drops
			slot2_2 = {}
			slot4 = slot0_2:getWorldItemType()

			switch(slot4, {
				[WorldItem.UsageWorldClean] = function ()
					table.insert(slot2_2, function (slot0)
						pg.NewStoryMgr.GetInstance():Play(pg.gameset.world_story_recycle_item.description[1], slot0, true)
					end)
					table.insert(slot2_2, function (slot0)
						slot0_1.viewComponent:GetAllPessingAward(slot0)
					end)
				end,
				[WorldItem.UsageWorldFlag] = function ()
					table.insert(slot2_2, function (slot0)
						pg.NewStoryMgr.GetInstance():Play(pg.gameset.world_story_treasure_item.description[1], slot0, true)
					end)
				end,
				[WorldItem.UsageWorldBuff] = function ()
					local slot0_3, slot1_3
					slot0_3 = slot0_2
					slot0_3, slot1_3 = slot0_3:getItemWorldBuff()
					slot1_3 = slot1_3 * slot0_2.count

					table.insert(slot2_2, function (slot0)
						slot0_1.viewComponent:ShowSubView("GlobalBuff", {
							{
								id = slot0_3,
								floor = slot1_3,
								before = slot4_1:GetGlobalBuff(slot0_3):GetFloor()
							},
							slot0
						})
					end)
					table.insert(slot2_2, function (slot0)
						slot4_1:AddGlobalBuff(slot0_3, slot1_3)
						slot0()
					end)
				end,
				[WorldItem.UsageWorldFlag] = function ()
					local slot1
					slot1 = slot0_2
					slot1 = slot1:getItemFlagKey()

					switch(slot1, {
						function ()
							table.insert(slot2_2, function (slot0)
								local slot1
								slot1 = slot4_1:GetActiveMap()

								if not slot1.visionFlag and slot4_1:IsMapVisioned(slot1.id) then
									slot1:UpdateVisionFlag(true)
								end

								slot0()
							end)
						end
					})
				end
			})

			if #slot1_2 > 0 then
				if slot4_1.isAutoFight then
					slot4_1:AddAutoInfo("drops", slot1_2)
				else
					table.insert(slot2_2, function (slot0)
						slot0_1.viewComponent:DisplayAwards(slot1_2, {}, slot0)
					end)
				end
			end

			seriesAsync(slot2_2, function ()
			end)
		end,
		[GAME.WORLD_RETREAT_FLEET] = function ()
			slot0_1.viewComponent:Op("OpReqRetreat", slot4_1:GetFleet())
		end,
		[slot0_0.OnTriggerTaskGo] = function ()
			slot0_1.viewComponent:Op("OpTaskGoto", slot3_1.taskId)
		end,
		[GAME.WORLD_MAP_REQ_DONE] = function ()
			assert(slot0_1.fetchCallback)
			existCall(slot0_1.fetchCallback)

			slot0_1.fetchCallback = nil
		end,
		[slot0_0.OnNotificationOpenLayer] = function ()
			slot0_1:addSubLayers(slot3_1.context)
		end,
		[GAME.WORLD_TRIGGER_AUTO_FIGHT] = function ()
			slot0_1.viewComponent:UpdateAutoFightDisplay()
		end,
		[GAME.WORLD_TRIGGER_AUTO_SWITCH] = function ()
			slot0_1.viewComponent:UpdateAutoSwitchDisplay()
		end,
		[slot0_0.OnStartAutoSwitch] = function ()
			slot0_1.viewComponent:StartAutoSwitch()
		end,
		[slot0_0.OnMoveAndOpenLayer] = function ()
			slot0_1.viewComponent:MoveAndOpenLayer(slot3_1)
		end,
		[GAME.END_CHAPTER_AUTO_DONE] = function ()
			local slot0
			if slot3_1.type ~= ChapterAutoProxy.TYPE.WORLD then
				return
			end

			slot0 = getProxy(WorldProxy)

			slot0:RemoveDelegateAward()

			slot0 = {}

			table.insert(slot0, function (slot0)
				slot0_1.viewComponent:GetDelegatedAwards(slot3_1.mapList, slot3_1.awards, slot3_1.proficiency, slot0)
			end)
			seriesAsync(slot0, function ()
				slot0_1.viewComponent:UpdateDelegateDisplay()
			end)
		end,
		[GAME.START_WORLD_CHAPTER_AUTO_DONE] = function ()
			slot0_1.viewComponent:UpdateDelegateDisplay()
		end
	})
end

return slot0_0
