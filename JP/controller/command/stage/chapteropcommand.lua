slot0 = class("ChapterOpCommand", import(".ChapterOpRoutine"))

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1
	slot2_1 = slot1:getBody()

	if (function ()
		local slot0, slot1, slot2, slot3
		if slot2_1.type == ChapterConst.OpRetreat then
			slot1 = getProxy(ChapterProxy):getActiveChapter()

			if not slot1 then
				return
			end

			if not slot1:CheckChapterWillWin() then
				return
			end

			slot3 = getProxy(ChapterProxy):GetContinuousData(SYSTEM_SCENARIO)
			slot2_1.arg1 = slot3 and slot3:IsRecordTime() and 1 or 0

			return
		end

		slot0 = getProxy(ChapterProxy)
		slot1 = slot0:getActiveChapter()

		if not slot1 then
			return true
		end

		if slot2_1.type == ChapterConst.OpSwitch then
			for slot5, slot6 in ipairs(slot1.fleets) do
				if slot6.id == slot2_1.id then
					slot1.findex = slot5

					break
				end
			end

			slot0:updateChapter(slot1, bit.bor(ChapterConst.DirtyStrategy, ChapterConst.DirtyFleet))
			slot0_1:sendNotification(GAME.CHAPTER_OP_DONE, {
				type = slot2_1.type
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("formation_switch_success", slot1.fleet.name))

			return true
		end

		if slot2_1.type == ChapterConst.OpStrategy and slot2_1.arg1 then
			slot2 = pg.strategy_data_template[slot2_1.arg1]

			if slot2 and slot2.type == ChapterConst.StgTypeSpecialForm then
				slot3 = slot1:getFleetById(slot2_1.id)
				slot3 = slot3 or slot1.fleet

				if not slot3:canActivateSpecialForm(slot2.id) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("chapter_tip_change_special_ban"))

					return true
				end
			end
		end
	end)() then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(13103, {
		act = slot2_1.type,
		group_id = defaultValue(slot2_1.id, 0),
		act_arg_1 = slot2_1.arg1,
		act_arg_2 = slot2_1.arg2,
		act_arg_3 = slot2_1.arg3,
		act_arg_4 = slot2_1.arg4,
		act_arg_5 = slot2_1.arg5
	}, 13104, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot7, slot8
		if slot0.result == 0 then
			slot1 = getProxy(ChapterProxy)
			slot2 = slot1:getActiveChapter()

			if not slot2 then
				return
			end

			slot3, slot4 = nil

			slot0_1:initData(slot2_1, slot0, slot2)
			slot0_1:doDropUpdate()

			if slot0_1.chapter then
				slot5 = slot0_1.items

				if slot2_1.type == ChapterConst.OpMove then
					slot0_1:doCollectCommonAction()
					slot0_1:doCollectAI()
					slot0_1:doMove()
					slot0_1:doTeleportByPortal()
					getProxy(ChapterProxy):SetExtendChapterData(slot2.id, "FleetMoveDistance", #slot0.move_path)
				elseif slot2_1.type == ChapterConst.OpBox then
					slot0_1:AddBoxAction()
					slot0_1:doCollectAI()
				else
					slot0_1:doMapUpdate()
					slot0_1:doAIUpdate()
					slot0_1:doShipUpdate()
					slot0_1:doBuffUpdate()
					slot0_1:doCellFlagUpdate()
					slot0_1:doExtraFlagUpdate()

					if slot2_1.type == ChapterConst.OpRetreat then
						if not slot2_1.id then
							slot7 = slot1:getMapById(slot2:getConfig("map")):getMapType()
							slot2_1.win = slot0_1.chapter:CheckChapterWillWin()

							if slot2_1.win then
								slot0_1.chapter:UpdateProgressOnRetreat()
								slot1:addRemasterPassCount(slot0_1.chapter.id)
							end

							slot8 = pg.TimeMgr.GetInstance()

							if slot2_1.win and slot7 == Map.ELITE and slot8:IsSameDay(slot2:getStartTime(), slot8:GetServerTime()) then
								getProxy(DailyLevelProxy):EliteCountPlus()
							end

							if slot5 and #slot5 > 0 then
								getProxy(ChapterProxy):AddExtendChapterDataArray(slot0_1.chapter.id, "ResultDrops", slot5)

								slot5 = nil
							end

							slot3 = slot1:FinishAutoFight(slot2.id)

							getProxy(ChapterProxy):SetLastFleetIndex(slot0_1.chapter:GetRegularFleetIds(), true)
						end

						slot0_1:doRetreat(slot0.auto_battle_time_update)

						if not slot2_1.id then
							slot4 = Clone(slot0_1.chapter)

							slot0_1.chapter:CleanLevelData()
						end
					elseif slot2_1.type == ChapterConst.OpStory then
						slot0_1:doCollectAI()
						slot0_1:doPlayStory()
					elseif slot2_1.type == ChapterConst.OpAmbush then
						slot0_1:doAmbush()
					elseif slot2_1.type == ChapterConst.OpStrategy then
						slot0_1:doCollectAI()
						slot0_1:doStrategy()
					elseif slot2_1.type == ChapterConst.OpRepair then
						slot0_1:doRepair()
					elseif slot2_1.type == ChapterConst.OpSupply then
						slot0_1:doSupply()
					elseif slot2_1.type == ChapterConst.OpEnemyRound then
						slot0_1:doCollectAI()
						slot0_1:doEnemyRound()
					elseif slot2_1.type == ChapterConst.OpSubState then
						slot0_1:doSubState()
					elseif slot2_1.type == ChapterConst.OpBarrier then
						slot0_1:doBarrier()
					elseif slot2_1.type == ChapterConst.OpRequest then
						slot0_1:doRequest()
					elseif slot2_1.type == ChapterConst.OpSkipBattle then
						slot0_1.chapter:UpdateProgressAfterSkipBattle()
						slot0_1:doSkipBattle()
					elseif slot2_1.type == ChapterConst.OpPreClear then
						slot0_1.chapter:CleanCurrentEnemy()
						slot0_1:doSkipBattle()
					elseif slot2_1.type == ChapterConst.OpSubTeleport then
						slot0_1:doTeleportSub()
						slot0_1:doTeleportByPortal()
					elseif slot2_1.type == ChapterConst.OPSubStrike then
						existCall(slot2_1.callback)
					end
				end

				if slot2_1.type == ChapterConst.OpEnemyRound or slot2_1.type == ChapterConst.OpMove then
					slot1:updateChapter(slot0_1.chapter, slot0_1.flag)
				else
					slot0_1.flag = bit.bor(slot0_1.flag, slot0_1.extraFlag)

					slot1:updateChapter(slot0_1.chapter, slot0_1.flag)
				end

				if slot2_1.type == ChapterConst.OpSkipBattle then
					slot0_1:sendNotification(GAME.CHAPTER_BATTLE_RESULT_REQUEST, {
						isSkipBattle = true
					})

					return
				end

				slot0_1:sendNotification(GAME.CHAPTER_OP_DONE, {
					type = slot2_1.type,
					id = slot2_1.id,
					arg1 = slot2_1.arg1,
					arg2 = slot2_1.arg2,
					path = slot0.move_path,
					fullpath = slot0_1.fullpath,
					items = slot5,
					exittype = slot2_1.exittype or 0,
					aiActs = slot0_1.aiActs,
					extraFlag = slot0_1.extraFlag,
					oldLine = slot2_1.ordLine,
					win = slot2_1.win,
					teleportPaths = slot0_1.teleportPaths,
					extendData = slot3,
					finalChapterLevelData = slot4
				})
			end
		else
			errorMsg(string.format("SLG操作%d 请求失效，重新拉取信息", slot2_1.type))
			pg.TipsMgr.GetInstance():ShowTips(errorTip("levelScene_operation", slot0.result))

			if slot2_1.type ~= ChapterConst.OpRequest and slot2_1.type ~= ChapterConst.OpRetreat and slot2_1.type ~= ChapterConst.OpSubTeleport then
				slot0_1:sendNotification(GAME.CHAPTER_OP, {
					type = ChapterConst.OpRequest,
					id = slot2_1.id
				})
			end
		end
	end)
end

slot0.PrepareChapterRetreat = function(slot0)
	seriesAsync({
		function (slot0)
			local slot1_2
			slot1_2 = getProxy(ChapterProxy):getActiveChapter()

			if slot1_2 and slot1_2:CheckChapterWillWin() and not slot1_2:IsRemaster() then
				local slot3_2, slot4_2
				slot1_2:UpdateProgressOnRetreat()

				slot3_2 = slot1_2:getConfig("defeat_story")
				slot4_2 = false

				table.SerialIpairsAsync(slot1_2:getConfig("defeat_story_count"), function (slot0, slot1, slot2)
					local slot3
					if slot1_2.defeatCount < slot1 then
						slot2()

						return
					end

					slot3 = slot3_2[slot0]

					if not slot3 or pg.NewStoryMgr.GetInstance():IsPlayed(tostring(slot3)) then
						slot2()

						return
					end

					if type(slot3) == "number" then
						pg.m02:sendNotification(GAME.BEGIN_STAGE, {
							system = SYSTEM_PERFORM,
							stageId = slot3
						})
					elseif type(slot3) == "string" then
						if ChapterOpCommand.PlayChapterStory(slot3, slot2, not slot4_2 and slot1_2:IsAutoFight()) then
							slot4_2 = true
						end
					else
						slot2()
					end
				end, slot0)

				return
			end

			slot0()
		end,
		function (slot0)
			pg.m02:sendNotification(GAME.CHAPTER_OP, {
				type = ChapterConst.OpRetreat
			})
			slot0()
		end
	}, slot0)
end

slot0.PlayChapterStory = function(slot0, slot1, slot2, slot3)
	local slot6, slot4_1
	slot4_1 = pg.NewStoryMgr.GetInstance()

	slot4_1:Play(slot0, slot1, slot3)

	if not getProxy(SettingsProxy):GetStoryAutoPlayFlag() and slot2 and slot4_1:IsRunning() then
		local slot5_1
		slot4_1:Pause()

		slot5_1 = function()
			slot4_1:Resume()
		end

		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			hideYes = true,
			parent = rtf(slot4_1._tf),
			type = MSGBOX_TYPE_STORY_CANCEL_TIP,
			onYes = function ()
				slot5_1()
				slot4_1:TriggerAutoBtn()
			end,
			onNo = slot5_1
		})

		return true
	end
end

return slot0
