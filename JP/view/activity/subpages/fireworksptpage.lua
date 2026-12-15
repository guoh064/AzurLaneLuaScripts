local slot0_0
slot0_0 = class("FireworksPtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot0.fireworkNameText = slot0.bg:Find("firework_text")
	slot0.fireworkNumText = slot0.bg:Find("firework_text/num_text")
	slot0.ptText = slot0.bg:Find("pt_text")
	slot0.fireBtn = slot0.bg:Find("fire_btn")
	slot1 = slot0.bg
	slot0.fireworkPanel = slot1:Find("frame")
	slot0.dots = {
		slot0.fireworkPanel:Find("dots/1"),
		slot0.fireworkPanel:Find("dots/2"),
		slot0.fireworkPanel:Find("dots/3")
	}
	slot0.fireworkPages = {
		slot0.fireworkPanel:Find("content/1"),
		slot0.fireworkPanel:Find("content/2"),
		slot0.fireworkPanel:Find("content/3")
	}
	slot0.nextPageBtn = slot0.fireworkPanel:Find("right_btn")
	slot0.lastPageBtn = slot0.fireworkPanel:Find("left_btn")
end

slot0_0.OnDataSetting = function(slot0)
	local slot1
	slot0_0.super.OnDataSetting(slot0)

	slot0.fireworkActID = slot0.activity:getConfig("config_client").fireworkActID
	slot1 = pg.activity_template[slot0.fireworkActID].config_data
	slot0.ptID = slot1[2][1]
	slot0.ptConsume = slot1[2][2]
	slot0.fireworkIds = slot1[3]
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.fireBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SPRING_FESTIVAL_BACKHILL_2023, {
			openFireworkLayer = true
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextPageBtn, function ()
		slot0_1:UpdateFrieworkPanel(slot0_1.pageIndex + 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lastPageBtn, function ()
		slot0_1:UpdateFrieworkPanel(slot0_1.pageIndex - 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	setText(slot0_1.fireworkNameText, i18n("activity_yanhua_tip1"))
	slot0_1:UpdataPageIndex()
end

slot0_0.UpdataPageIndex = function(slot0_1)
	slot0_1.fireworkAct = getProxy(ActivityProxy):getActivityById(slot0_1.fireworkActID)

	assert(slot0_1.fireworkAct and not slot0_1.fireworkAct:isEnd(), "烟花活动(type92)已结束")

	slot0_1.unlockCount = slot0_1.fireworkAct:getData1()
	slot0_1.unlockIds = slot0_1.fireworkAct:getData1List()

	for slot4 = #slot0_1.fireworkPages, 1, -1 do
		local slot5_1
		slot5_1 = 0

		eachChild(slot0_1.fireworkPages[slot4], function (slot0)
			if table.contains(slot0_1.unlockIds, tonumber(slot0.name)) then
				slot5_1 = slot5_1 + 1
			end
		end)

		if slot5_1 ~= slot0_1.fireworkPages[slot4].childCount then
			slot0_1.pageIndex = slot4
		end
	end

	if #slot0_1.unlockIds == #slot0_1.fireworkIds then
		slot0_1.pageIndex = 1
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1
	slot0_0.super.OnUpdateFlush(slot0)
	slot0:UpdateFrieworkPanel(slot0.pageIndex)

	if #slot0.unlockIds == 0 then
		slot1 = pg.activity_template[slot0.fireworkActID].config_client.story

		if slot1 and type(slot1) == "table" then
			for slot5, slot6 in ipairs(slot1) do
				if slot6[1] == 0 then
					pg.NewStoryMgr.GetInstance():Play(slot6[2])
				end
			end
		end
	end
end

slot0_0.UpdateFrieworkPanel = function(slot0_1, slot1)
	local slot2
	slot0_1.fireworkAct = getProxy(ActivityProxy):getActivityById(slot0_1.fireworkActID)

	assert(slot0_1.fireworkAct and not slot0_1.fireworkAct:isEnd(), "烟花活动(type92)已结束")

	slot0_1.unlockCount = slot0_1.fireworkAct:getData1()
	slot0_1.unlockIds = slot0_1.fireworkAct:getData1List()

	for slot5 = #slot0_1.fireworkPages, 1, -1 do
		eachChild(slot0_1.fireworkPages[slot5], function (slot0)
			local slot1_2
			slot1_2 = tonumber(slot0.name)

			if table.contains(slot0_1.unlockIds, slot1_2) then
				setActive(slot0, false)
			else
				setActive(slot0, true)
				onButton(slot0_1, slot0, function ()
					slot0_1:OnUnlockClick(slot1_2)
				end, SFX_PANEL)
			end
		end)
	end

	slot2 = #slot0_1.fireworkPages

	if slot1 > slot2 or slot1 < 1 then
		return
	end

	slot0_1.pageIndex = slot1

	for slot6, slot7 in ipairs(slot0_1.fireworkPages) do
		setActive(slot7, tonumber(slot7.name) == slot1)
	end

	for slot6, slot7 in ipairs(slot0_1.dots) do
		setActive(slot7, tonumber(slot7.name) == slot1)
	end

	setButtonEnabled(slot0_1.nextPageBtn, slot1 ~= slot2)
	setButtonEnabled(slot0_1.lastPageBtn, slot1 ~= 1)
	setText(slot0_1.fireworkNumText, #slot0_1.unlockIds .. "/" .. #slot0_1.fireworkIds)

	slot0_1.ptNum = getProxy(PlayerProxy):getRawData():getResource(slot0_1.ptID)

	setText(slot0_1.ptText, slot0_1.ptNum)
end

slot0_0.OnUnlockClick = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.unlockCount <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("activity_yanhua_tip6"))

		return
	end

	slot2 = pg.MsgboxMgr.GetInstance()

	slot2:ShowMsgBox({
		content = i18n("activity_yanhua_tip4", slot0_1.ptConsume),
		onYes = function ()
			if slot0_1.ptNum < slot0_1.ptConsume then
				pg.TipsMgr.GetInstance():ShowTips(i18n("activity_yanhua_tip5"))
			else
				slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.fireworkActID,
					arg1 = slot1_1
				})
			end
		end
	})
end

return slot0_0
