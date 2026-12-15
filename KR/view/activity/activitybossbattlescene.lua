local slot0_0, slot1_0
slot0_0 = class("ActivityBossBattleScene", import("..base.BaseUI"))
slot1_0 = pg.expedition_data_template

slot0_0.getUIName = function(slot0)
	return "ActivityBossBattleUI"
end

slot0_0.setTaskAct = function(slot0, slot1)
	slot0.taskAct = slot1
end

slot0_0.setFleet = function(slot0, slot1)
	slot0.fleet = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0._resPanel:setResources(slot1)

	slot0.pt = slot0.player:getResource(113)
end

slot0_0.setActivity = function(slot0, slot1)
	local slot2_1
	slot0.activity = slot1
	slot2_1 = slot0.activity.data1KeyValueList[1]
	slot2_1 = slot2_1 or {}
	slot0.stages = _.map(slot1:getConfig("config_data")[4], function (slot0)
		local slot1
		slot1 = slot1_0[slot0[1]]

		return {
			config = slot1,
			count = slot0[2],
			useageCount = slot2_1[slot1.id] or 0
		}
	end)
	slot0.fStage = table.remove(slot0.stages, 1)
	slot0.inTime = pg.TimeMgr.GetInstance():inTime(slot1:getConfig("config_data")[6])
	slot0.bossId = slot0.activity.data1
	slot0.damage = slot0.activity.data2
	slot0.maxHp = slot0.activity.data4

	if Application.isEditor then
		print("damage:", slot0.damage, " MAXHp:", slot0.maxHp)
	end

	slot0:initStages()
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0:findTF("top/back")
	slot0.mainTF = slot0:findTF("main")
	slot0.forewordTF = slot0:findTF("foreword")
	slot0.fStageList = UIItemList.New(slot0:findTF("foreword/content"), slot0:findTF("foreword/content/stage"))
	slot0.stageList = UIItemList.New(slot0:findTF("main/content"), slot0:findTF("main/content/stage"))
	slot0.forwordBattleBtn = slot0:findTF("foreword/desc/battle_btn")
	slot0.helpBtn = slot0:findTF("top/help")
	slot0.rankBtn = slot0:findTF("top/rank")
	slot0.playerRes = slot0:findTF("top/playerRes")
	slot0._resPanel = PlayerResource.New()

	tf(slot0._resPanel._go):SetParent(tf(slot0.playerRes), false)

	slot0.bossPanel = slot0:findTF("main/act_boss_battle")
	slot0.awardBtn = slot0.bossPanel:Find("award_btn")
	slot0.ptTxt = slot0.bossPanel:Find("Text"):GetComponent(typeof(Text))
	slot0.slider = slot0.bossPanel:Find("slider"):GetComponent(typeof(Slider))
	slot0.sliderTxt = slot0.bossPanel:Find("slider/Text"):GetComponent(typeof(Text))
	slot0.desc1 = slot0.bossPanel:Find("desc1")
	slot0.desc2 = slot0.bossPanel:Find("desc2")
	slot0.label1 = slot0.bossPanel:Find("slider/label1")
	slot0.label2 = slot0.bossPanel:Find("slider/label3")
	slot0.bonusWindow = slot0:findTF("bonusWindow")

	setActive(slot0.bonusWindow, false)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1:showAwards()
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.forwordBattleBtn, function ()
		if not slot0_1.inTime then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			slot0_1:emit(ActivityBossBattleMediator.ON_STAGE, slot0_1.fStage.config.id, true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_activity_bossbattle.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(ActivityBossBattleMediator.ON_RANK)
	end, SFX_PANEL)
end

slot0_0.initStages = function(slot0)
	slot1 = table.contains(slot0.activity.data1_list, slot0.fStage.config.id)

	setActive(slot0.mainTF, slot1)
	setActive(slot0.forewordTF, not slot1)

	if slot1 then
		slot0:updateMain()
	else
		slot0:updateForwrod()
	end
end

slot0_0.updateMain = function(slot0_1)
	local slot2, slot4, slot3_1
	slot2 = pg.extraenemy_template[slot0_1.bossId]
	slot3_1 = slot0_1.maxHp <= slot0_1.damage

	slot0_1.stageList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.stages[slot1 + 1]

			onButton(slot0_1, slot2, function ()
				if not slot3_1 and slot3_2.useageCount == slot3_2.count then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

					return
				end

				if not slot0_1.inTime then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
				else
					slot0_1:emit(ActivityBossBattleMediator.ON_STAGE, slot3_2.config.id)
				end
			end, SFX_PANEL)

			if slot2:Find("bonusTip") then
				setActive(slot2:Find("bonusTip"), slot3_2.useageCount < (slot1 < 2 and 20 or 40))
			end
		end
	end)
	slot0_1.stageList:align(#slot0_1.stages)

	slot0_1.ptTxt.text = slot0_1.pt

	if slot3_1 then
		slot0_1.slider.value = 1
		slot0_1.sliderTxt.text = "100.00"
	else
		slot4 = slot0_1.damage / slot0_1.maxHp
		slot0_1.slider.value = slot4
		slot0_1.sliderTxt.text = string.format("%0.2f", slot4 * 100)
	end

	setActive(slot0_1.desc1, not slot3_1)
	setActive(slot0_1.desc2, slot3_1)
	setActive(slot0_1.label1, not slot3_1)
	setActive(slot0_1.label2, slot3_1)
end

slot0_0.updateForwrod = function(slot0)
	slot1 = slot0.fleet:GetCostSum()
end

slot0_0.showAwards = function(slot0_1)
	local slot2, slot3, slot1_1
	setActive(slot0_1.bonusWindow, true)

	if not slot0_1.awardList then
		slot2 = slot0_1.bonusWindow
		slot3 = slot0_1.bonusWindow
		slot0_1.awardList = UIItemList.New(slot2:Find("window/scrollview/list"), slot3:Find("window/scrollview/list/item"))

		onButton(slot0_1, slot0_1.bonusWindow, function ()
			slot0_1:closeAwards()
		end, SFX_PANEL)

		slot3 = slot0_1.bonusWindow

		onButton(slot0_1, slot3:Find("window/top/btnBack"), function ()
			slot0_1:closeAwards()
		end, SFX_PANEL)
	end

	slot1_1 = slot0_1.taskAct:getConfig("config_data")

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot8, slot11
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot4 = Task.New({
				id = slot1_1[slot1 + 1]
			})

			setText(slot2:Find("title/Text"), "PHASE" .. slot1 + 1)
			setText(slot2:Find("target/Text"), slot4:getConfig("target_num"))

			slot5 = slot4:getConfig("award_display")[1]
			slot6_2 = {
				type = slot5[1],
				id = slot5[2],
				count = slot5[3]
			}

			updateDrop(slot2:Find("award"), slot6_2)

			slot8 = getProxy(TaskProxy):getFinishTaskById(slot4.id)

			setActive(slot2:Find("award/mask"), slot8)

			slot11 = slot2

			setActive(slot2.Find(slot11, "award/mask_can"), slot8 and slot8:isFinish() and not slot8:isReceive())
			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					yesText = "text_confirm",
					hideNo = true,
					content = "",
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = slot6_2
				})
			end, SFX_PANEL)
		end
	end)
	slot0_1:updateTaskBtn()
	slot0_1.awardList:align(#slot1_1)
end

slot0_0.closeAwards = function(slot0)
	setActive(slot0.bonusWindow, false)
end

slot0_0.updateTaskBtn = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0_1.taskAct:getConfig("config_data")
	slot2 = _.any(slot1, function (slot0)
		local slot1, slot2
		slot1 = getProxy(TaskProxy)
		slot2 = slot1
		slot1 = slot1.getTaskById(slot2, slot0)

		return slot1 and slot1:isFinish() and not slot1:isReceive()
	end)
	slot3 = _.all(slot1, function (slot0)
		return getProxy(TaskProxy):getFinishTaskById(slot0) ~= nil
	end)
	slot4 = slot0_1.bonusWindow:Find("window/get")
	slot5 = slot0_1.bonusWindow:Find("window/got")
	slot6 = slot0_1.bonusWindow:Find("window/disable")

	setActive(slot4, slot2)
	setActive(slot5, slot3)
	setActive(slot6, not slot2 and not slot3)

	if slot2 then
		local slot7_1
		slot7_1 = _.detect(slot1, function (slot0)
			local slot1, slot2
			slot1 = getProxy(TaskProxy)
			slot2 = slot1
			slot1 = slot1.getTaskById(slot2, slot0)

			return slot1 and slot1:isFinish() and not slot1:isReceive()
		end)

		onButton(slot0_1, slot4, function ()
			slot0_1:emit(ActivityBossBattleMediator.ON_GET, slot7_1)
		end, SFX_PANEL)
	end
end

slot0_0.willExit = function(slot0)
end

return slot0_0
