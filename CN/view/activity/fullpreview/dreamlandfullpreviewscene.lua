local slot0_0
slot0_0 = class("DreamlandFullPreviewScene", import(".FullPreviewSceneTemplate"))
slot0_0.MINIGAME_ID = 66

slot0_0.getUIName = function(slot0)
	return "DreamlandFullPreviewUI"
end

slot0_0.init = function(slot0)
	slot1 = slot0._tf:Find("btns")
	slot0.dreamlandBtn = slot1:Find("dreamland")
	slot0.skinBtn = slot1:Find("skin")
	slot0.buildBtn = slot1:Find("build")
	slot0.battleBtn = slot1:Find("battle")
	slot0.minigameBtn = slot1:Find("minigame")

	setText(slot0._tf:Find("top/info/Text"), i18n("dreamland_main_desc"))

	slot0.preActId = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_DREAMLAND):getConfig("config_client").preActID
	slot3 = underscore.flatten(pg.activity_template[slot0.preActId].config_data)
	slot0.taskId = slot3[#slot3]
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("top/back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.dreamland_main_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.dreamlandBtn, function ()
		if slot0_1.isFinishPre then
			slot0_1:emit(FullPreviewMediatorTemplate.GO_SCENE, SCENE.DREAMLAND)
		else
			slot0_1:emit(FullPreviewMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
				id = slot0_1.preActId
			})
		end
	end, SFX_PANEL)
	slot0_1:BindSkinShop(slot0_1.skinBtn)
	slot0_1:BindBuildShip(slot0_1.buildBtn)
	slot0_1:BindBattle(slot0_1.battleBtn)
	slot0_1:BindMiniGame(slot0_1.minigameBtn, slot0_0.MINIGAME_ID)
	slot0_1:UpdateView()
end

slot0_0.IsFinishPreAct = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(TaskProxy)
	slot3 = slot1
	slot2 = slot1.getTaskById(slot3, slot0.taskId)

	if not slot2 then
		slot3 = slot1
		slot2 = slot1.getFinishTaskById(slot3, slot0.taskId)
	end

	return slot2 and slot2:getTaskStatus() == 2
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.minigameBtn:Find("tip"), slot0_0.MiniGameTip())
	setActive(slot0.dreamlandBtn:Find("dreamland/tip"), slot0_0.DreamlandTip())

	slot0.isFinishPre = slot0:IsFinishPreAct()

	setActive(slot0.dreamlandBtn:Find("dreamland"), slot0.isFinishPre)
	setActive(slot0.dreamlandBtn:Find("pre_act"), not slot0.isFinishPre)
	setActive(slot0.dreamlandBtn:Find("pre_act/tip"), slot0_0.ActivityTip(getProxy(ActivityProxy):getActivityById(slot0.preActId)))
end

slot0_0.MiniGameTip = function()
	return slot0_0.IsMiniGameTip(slot0_0.MINIGAME_ID)
end

slot0_0.DreamlandTip = function()
	return DreamlandData.New(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_DREAMLAND), getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2)):ExistAnyMapOrExploreAward()
end

slot0_0.ActivityTip = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot7
	if not slot0 or slot0:isEnd() then
		return false
	end

	slot1 = getProxy(TaskProxy)
	slot2 = underscore.flatten(slot0:getConfig("config_data"))
	slot3 = slot0.data3
	slot4 = slot2[slot3]
	slot5 = slot1:getTaskById(slot4)
	slot5 = slot5 or slot1:getFinishTaskById(slot4)
	slot7 = math.min(slot0:getDayIndex(), #slot2) - slot3

	if slot5:getTaskStatus() == 1 then
		slot7 = slot7 + 1
	end

	return slot7 > 0
end

slot0_0.IsShowMainTip = function(slot0)
	return slot0_0.MiniGameTip() or slot0_0.DreamlandTip()
end

return slot0_0
