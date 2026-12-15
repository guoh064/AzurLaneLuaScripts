local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("NewYearsEveDinnerPage", import(".TemplatePage.SkinTemplatePage"))
slot1_0 = 3
slot2_0 = 2
slot3_0 = Vector2(760, -144)
slot4_0 = Vector2(370, -144)

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.roleTF = slot0.bg:Find("mask/role_pos")
	slot0.effectNode = slot0.bg:Find("mofang_yanwu")
	slot0.foodTF = slot0.bg:Find("food")
	slot0.dialogTF = slot0.bg:Find("dialog")
	slot0.rightPanel = slot0.bg:Find("right_panel")
	slot0.helpBtn = slot0.rightPanel:Find("help_btn")
	slot0.titleFoodTF = slot0.rightPanel:Find("menu_title/icon")
	slot0.cookBtn = slot0.rightPanel:Find("cook_btn")
	slot0.cookProgress = slot0.cookBtn:Find("progress")
	slot0.cookAwardTF = slot0.cookBtn:Find("award")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.cookActID = slot0.activity:getConfig("config_client").linkTaskPoolAct
	slot0.cookCfg = pg.activity_template[slot0.cookActID].config_client
	slot0.cookTaskIds = pg.activity_template[slot0.cookActID].config_data
	slot0.totalCookCnt = #slot0.cookTaskIds
	slot0.playerId = getProxy(PlayerProxy):getData().id
	slot0.randomSeed = slot0:GetRandomById()

	slot0_0.super.OnDataSetting(slot0)
end

slot0_0.GetRandomById = function(slot0)
	local slot2
	slot1 = slot0.playerId
	slot2 = {}

	while #slot2 < 7 do
		slot3 = slot1 % 10

		if math.floor(slot1 / 10) == 0 then
			slot1 = slot0.playerId
		end

		table.insert(slot2, slot3)
	end

	return slot2
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.sevenday_nianye.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cookBtn, function ()
		local slot0_2
		if slot0_1.isMoving then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tip_nianye"))

			return
		end

		if slot0_1.isEffectPlaying then
			return
		end

		slot0_2 = slot0_1.taskProxy:getTaskVO(slot0_1.curTaskId)

		if slot0_2:getTaskStatus() == 1 then
			setActive(slot0_1.effectNode, true)

			slot0_1.isEffectPlaying = true

			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_2)
				setActive(slot0_1.effectNode, false)

				slot0_1.isEffectPlaying = false
			end, slot2_0, nil)
		end
	end, SFX_PANEL)
	setActive(slot0_1.cookBtn:Find("shine"), false)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)

	slot0.cookAct = getProxy(ActivityProxy):getActivityById(slot0.cookActID)

	assert(slot0.cookAct and not slot0.cookAct:isEnd(), "自选任务池活动(type86)已结束")
	slot0:RefreshCookData()
	slot0:UpdateCookData()
	slot0:UpdateCookUI()
end

slot0_0.RefreshCookData = function(slot0)
	slot0.usedCnt = slot0.cookAct:getData1()
	slot1 = pg.TimeMgr.GetInstance()
	slot0.unlockCnt = (slot1:DiffDay(slot0.cookAct:getStartTime(), slot1:GetServerTime()) + 1) * slot0.cookAct:getConfig("config_id")
	slot0.unlockCnt = math.min(slot0.unlockCnt, slot0.totalCookCnt)
	slot0.remainCnt = slot0.totalCookCnt <= slot0.usedCnt and 0 or slot0.unlockCnt - slot0.usedCnt
end

slot0_0.UpdateCookData = function(slot0)
	local slot1, slot2, slot8
	slot1 = 0
	slot0.receivedTasks = {}
	slot2 = underscore.to_array(slot0.cookTaskIds)

	for slot6, slot7 in ipairs(slot0.cookTaskIds) do
		slot8 = slot0.taskProxy:getTaskVO(slot7)

		if slot8:isReceive() then
			table.insert(slot0.receivedTasks, slot8)

			slot1 = slot1 + 1

			table.removebyvalue(slot2, slot7)
		end
	end

	table.sort(slot0.receivedTasks, function (slot0, slot1)
		return slot0.submitTime < slot1.submitTime
	end)

	slot0.receivedTasks = underscore.map(slot0.receivedTasks, function (slot0)
		return slot0.id
	end)

	if slot0.usedCnt ~= slot1 then
		slot0.usedCnt = slot1
		slot3 = slot0.cookAct
		slot3.data1 = slot0.usedCnt

		getProxy(ActivityProxy):updateActivity(slot3)

		return
	end

	slot3 = slot0.remainCnt == 0 and slot0.usedCnt or slot0.usedCnt + 1

	if slot0.remainCnt == 0 then
		slot0.curTaskId = slot0.receivedTasks[#slot0.receivedTasks]
	else
		slot0.curTaskId = slot2[slot0.randomSeed[slot3] % #slot2 + 1]
	end
end

slot0_0.UpdateCookUI = function(slot0_1)
	local slot2, slot3, slot5
	setText(slot0_1.cookProgress, (slot0_1.remainCnt == 0 and slot0_1.usedCnt or slot0_1.usedCnt + 1) .. "/" .. slot0_1.totalCookCnt)

	slot2 = slot0_1.taskProxy:getTaskVO(slot0_1.curTaskId)
	slot3 = slot2:getConfig("award_display")[1]

	updateDrop(slot0_1.cookAwardTF, {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	})

	slot5 = slot2:getTaskStatus() == 2

	setActive(slot0_1.cookAwardTF:Find("got"), slot5)
	setActive(slot0_1.cookAwardTF:Find("icon_bg/count"), slot5)
	setText(slot0_1.dialogTF:Find("Text"), i18n(slot0_1.cookCfg[slot0_1.curTaskId][3]))
	GetImageSpriteFromAtlasAsync("ui/activityuipage/NewYearsEveDinnerPage_atlas", slot0_1.cookCfg[slot0_1.curTaskId][2], slot0_1.foodTF, true)
	GetImageSpriteFromAtlasAsync("ui/activityuipage/NewYearsEveDinnerPage_atlas", slot5 and slot0_1.cookCfg[slot0_1.curTaskId][2] .. "_2" or "unknown", slot0_1.titleFoodTF, true)

	slot0_1.prefabName = slot0_1.cookCfg[slot0_1.curTaskId][1]

	pg.UIMgr.GetInstance():LoadingOn()
	PoolMgr.GetInstance():GetSpineChar(slot0_1.prefabName, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.modelTf = tf(slot0)
		slot0_1.modelTf.localPosition = Vector3(0, 0, 0)
		slot0_1.modelTf.localScale = Vector3(1, 1, 1)

		slot0_1:ClearRole()
		setParent(slot0_1.modelTf, slot0_1.roleTF)
		slot0_1:PlayRoleAnim()
	end)
end

slot0_0.ClearRole = function(slot0)
	slot0.isMoving = false

	if LeanTween.isTweening(slot0.roleTF) then
		LeanTween.cancel(slot0.roleTF)
	end

	removeAllChildren(slot0.roleTF)
end

slot0_0.PlayRoleAnim = function(slot0_1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.taskProxy:getTaskVO(slot0_1.curTaskId):getTaskStatus() == 2
	slot3_1 = slot0_1.modelTf:GetComponent("SpineAnimUI")

	setActive(slot0_1.foodTF, false)
	setActive(slot0_1.dialogTF, false)
	setActive(slot0_1.cookBtn:Find("shine"), false)

	if slot2_1 then
		setAnchoredPosition(slot0_1.roleTF, slot4_0)
		slot3_1:SetAction("normal", 0)
		setActive(slot0_1.foodTF, true)
		setActive(slot0_1.dialogTF, true)
		setActive(slot0_1.cookBtn:Find("shine"), not slot2_1 and slot0_1.remainCnt > 0)
	else
		slot3_1:SetAction("move", 0)

		slot0_1.isMoving = true

		setAnchoredPosition(slot0_1.roleTF, slot3_0)
		slot0_1:managedTween(LeanTween.moveX, function ()
			slot3_1:SetAction("normal", 0)

			slot0_1.isMoving = false

			setActive(slot0_1.foodTF, slot2_1)
			setActive(slot0_1.dialogTF, slot2_1)
			setActive(slot0_1.cookBtn:Find("shine"), not slot2_1 and slot0_1.remainCnt > 0)
		end, slot0_1.roleTF, slot4_0.x, slot1_0):setEase(LeanTweenType.linear)
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.prefabName and slot0.modelTf then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefabName, slot0.modelTf.gameObject)

		slot0.prefabName = nil
		slot0.modelTf = nil
	end

	slot0:cleanManagedTween()
end

return slot0_0
