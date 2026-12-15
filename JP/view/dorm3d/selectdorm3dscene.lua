local slot0_0
slot0_0 = class("SelectDorm3DScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "SelectDorm3DUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot13, slot1_1
	slot1_1 = {}

	slot2 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot3 = pairs
	slot4 = pg.dorm3d_rooms.get_id_list_by_in_map or {}

	for slot6, slot7 in slot3(slot4) do
		for slot11, slot12 in ipairs(slot7) do
			slot13 = pg.dorm3d_rooms[slot12]

			if slot13 and slot13.assets_prefix then
				slot2(string.format("dorm3dselect/room_icon_%s", string.lower(slot13.assets_prefix)))
			end
		end
	end

	slot2("weaponframes")
	slot2("ui/dormstyledropmsgboxui")

	slot4 = "drom3d_weekly_task"
	slot3 = getDorm3dGameset(slot4)[1]

	if slot3 then
		slot4 = getProxy(TaskProxy)
		slot5 = slot4
		slot4 = slot4.getTaskVO(slot5, slot3)
	end

	slot5 = slot4 and slot4:getConfig("award_display") and slot4:getConfig("award_display")[1]

	if slot5 then
		slot6 = Drop.Create(slot5)

		if slot6.type == DROP_TYPE_DORM3D_GIFT then
			slot7 = pg.dorm3d_gift[slot6.id]

			slot2(slot7 and slot7.icon)
		else
			slot2(slot6:getIcon())
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0_1)
	slot0_1.rtMap = slot0_1._tf:Find("Map")
	slot0_1.rtIconTip = slot0_1.rtMap:Find("tip")

	setActive(slot0_1.rtIconTip, false)
	onButton(slot0_1, slot0_1.rtIconTip:Find("bg"), function ()
		slot0_1:HideIconTipWindow()
	end, SFX_CANCEL)
	setText(slot0_1.rtIconTip:Find("window/btn_cancel/Text"), i18n("text_cancel"))
	onButton(slot0_1, slot0_1.rtIconTip:Find("window/btn_cancel"), function ()
		slot0_1:HideIconTipWindow()
	end, SFX_CANCEL)
	setText(slot0_1.rtIconTip:Find("window/btn_confirm/Text"), i18n("text_confirm"))

	slot0_1.rtMain = slot0_1._tf:Find("Main")

	setText(slot0_1.rtMain:Find("title/Text"), i18n("dorm3d_role_choose"))
	onButton(slot0_1, slot0_1.rtMain:Find("btn_back"), function ()
		slot0_1.clearSceneCache = true

		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.insBtn = Dorm3dInsBtn.New(slot0_1.rtMain:Find("btn_ins"))

	onButton(slot0_1, slot0_1.insBtn.root, function ()
		slot0_1:emit(SelectDorm3DMediator.OPEN_INS_LAYER, slot0_1.insBtn.IsNewPhoneCall())
	end)
	setActive(slot0_1.rtMain:Find("btn_ins"), not DORM_LOCK_INS)

	if not pg.TimeMgr.GetInstance():IsSameWeek(pg.TimeMgr.GetInstance():GetServerTime(), PlayerPrefs.GetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dGiftWeekRefreshTimeStamp", 0)) then
		ApartmentProxy.RefreshGiftDailyTip()
	end

	setActive(slot0_1.rtMain:Find("btn_shop/tip"), Dorm3dShopUI.ShouldShowAllTip())
	onButton(slot0_1, slot0_1.rtMain:Find("btn_shop"), function ()
		slot0_1:emit(SelectDorm3DMediator.OPEN_SHOP_LAYER, function ()
			setActive(slot0_1.rtMain:Find("btn_shop/tip"), Dorm3dShopUI.ShouldShowAllTip())
		end)
	end)
	onButton(slot0_1, slot0_1.rtMain:Find("option/setting"), function ()
		slot0_1:emit(SelectDorm3DMediator.OPEN_SETTING_LAYER)
	end)
	onButton(slot0_1, slot0_1.rtMain:Find("option/home"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end)

	slot0_1.rtStamina = slot0_1.rtMain:Find("stamina")
	slot0_1.rtRes = slot0_1.rtMain:Find("res")

	slot0_1:InitResBar()

	slot0_1.rtWeekTask = slot0_1.rtMain:Find("task")

	slot0_1:UpdateWeekTask()

	slot0_1.rtLayer = slot0_1._tf:Find("Layer")
	slot0_1.floorData = _.keys(pg.dorm3d_rooms.get_id_list_by_in_map)

	table.sort(slot0_1.floorData, function (slot0, slot1)
		return (tonumber(string.match(slot0, "%d+")) or 0) < (tonumber(string.match(slot1, "%d+")) or 0)
	end)
	slot0_1:SetMapSwitch()
end

slot0_0.didEnter = function(slot0_1)
	DormGroupConst.WithDownloadResourceSnapshot(function ()
		slot0_1:SetFloor(slot0_1.floorData[slot0_1.selectedFloorId])
		slot0_1:UpdateStamina()
		slot0_1:CheckGuide("DORM3D_GUIDE_02")
		slot0_1:FlushInsBtn()

		if not ApartmentProxy.CheckDeviceRAMEnough() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("drom3d_memory_limit_tip"))
		end
	end)
end

slot0_0.FlushInsBtn = function(slot0_1)
	DormGroupConst.WithDownloadResourceSnapshot(function ()
		slot0_1.insBtn:Flush()
	end)
end

slot0_0.UpdateStamina = function(slot0)
	setText(slot0.rtStamina:Find("Text"), string.format("%d/%d", getProxy(ApartmentProxy):getStamina()))
	setActive(slot0.rtStamina:Find("vfx_ui_stamina01"), getProxy(ApartmentProxy):getStamina() > 0)
end

slot0_0.SetFloor = function(slot0_1, slot1_1)
	DormGroupConst.WithDownloadResourceSnapshot(function ()
		local slot0_2
		slot0_2 = nil

		eachChild(slot0_1.rtMap, function (slot0)
			setActive(slot0, slot0.name == slot1_1)

			if slot0.name == slot1_1 then
				slot0_2 = slot0
			end
		end)
		assert(slot0_2)

		slot0_1.roomDic = {}

		for slot4, slot5 in ipairs(pg.dorm3d_rooms.get_id_list_by_in_map[slot1_1]) do
			slot0_1.roomDic[slot5] = slot0_2:Find(pg.dorm3d_rooms[slot5].assets_prefix)

			slot0_1:InitIconTrigger(slot5)
			slot0_1:UpdateIconState(slot5)
		end

		slot0_1:ReplaceSpecialRoomIcon()
	end)
end

slot0_0.FlushFloor = function(slot0)
	slot0:SetFloor(slot0.floorData[slot0.selectedFloorId])
end

slot0_0.InitIconTrigger = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.roomDic[slot1_1]

	GetImageSpriteFromAtlasAsync(string.format("dorm3dselect/room_icon_%s", string.lower(pg.dorm3d_rooms[slot1_1].assets_prefix)), "", slot2_1:Find("icon"))
	onButton(slot0_1, slot2_1, function ()
		local slot1, slot2, slot0_2
		if BLOCK_DORM3D_ROOMS and table.contains(BLOCK_DORM3D_ROOMS, slot1_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_system_switch"))

			return
		end

		if slot1_1 ~= 1 and (not getProxy(ApartmentProxy):getRoom(1) or not pg.NewStoryMgr.GetInstance():IsPlayed("DORM3D_GUIDE_02")) and not DORM_LOCK_GUIDE then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_guide_tip"))

			return
		end

		slot0_2 = getProxy(ApartmentProxy):getRoom(slot1_1)
		slot1 = pg.dorm3d_rooms[slot1_1].type

		if slot1 == 1 then
			if slot1_1 ~= 4 and not pg.NewStoryMgr.GetInstance():IsPlayed("DORM3D_GUIDE_06") and not DORM_LOCK_GUIDE then
				pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_guide_tip2"))

				return
			end

			if not slot0_2 then
				slot0_1:emit(SelectDorm3DMediator.OPEN_ROOM_UNLOCK_WINDOW, slot1_1)
			else
				slot2 = slot0_1

				slot2:TryDownloadResource({
					click = true,
					roomId = slot1_1
				}, function ()
					local slot0, slot1
					slot0 = ApartmentProxy.GetRoomInviteList(slot1_1)

					if slot0_1:CheckGuide("DORM3D_GUIDE_06") then
						slot0 = {}
					end

					slot1 = slot0_1

					slot1:emit(SelectDorm3DMediator.OPEN_INVITE_LAYER, slot1_1, slot0, function ()
						slot0_1:FlushFloor()
					end)
				end)
			end
		elseif slot1 == 2 then
			if not slot0_2 then
				slot0_1:ShowIconTipWindow(slot1_1, slot2_1)
			else
				slot2 = slot0_1

				slot2:TryDownloadResource({
					click = true,
					roomId = slot1_1
				}, function ()
					slot0_1:emit(SelectDorm3DMediator.ON_DORM, {
						roomId = slot0_2.id,
						groupIds = slot0_2:getInviteList()
					})
				end)
			end
		else
			assert(false)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateIconState = function(slot0, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot0.roomDic[slot1]
	slot3_1 = getProxy(ApartmentProxy):getRoom(slot1)

	if slot3_1 then
		slot4_1 = slot3_1:getState()

		if not slot4_1 then
			slot4_1 = "lock"
		end
	end

	setActive(slot2_1:Find("icon/mask"), slot4_1 ~= "complete")
	eachChild(slot2_1:Find("front"), function (slot0)
		setActive(slot0, slot0.name == slot4_1)
	end)
	switch(slot4_1, {
		loading = function ()
			local slot0
			slot0 = DormGroupConst.DormDownloadLock

			setSlider(slot2_1:Find("front/loading/progress"), 0, slot0.totalSize, slot0.curSize)
		end,
		complete = function ()
			local slot0, slot1, slot2
			slot0 = slot2_1:Find("front/complete")
			slot1 = slot3_1:isPersonalRoom()

			setActive(slot0, slot1)

			if slot1 then
				local slot3_2
				slot2 = getProxy(ApartmentProxy):getApartment(slot3_1:getPersonalGroupId())
				slot3_2 = slot2:getIconTip(slot3_1:GetConfigID())

				eachChild(slot0:Find("tip"), function (slot0)
					setActive(slot0, slot0.name == slot3_2)
				end)
				setText(slot0:Find("favor/Text"), slot2.level)
			end
		end
	})

	slot5 = getProxy(PlayerProxy):getRawData().id

	if slot1 == 4 then
		setActive(slot2_1:Find("inivite_tip"), PlayerPrefs.GetInt(slot5 .. "_dorm3dRoomInviteSuccess_" .. slot1, 1) == 0)
	end

	setActive(slot2_1:Find("tip"), (function ()
		if not slot3_1 or not slot3_1:isPersonalRoom() then
			return false
		end

		return getProxy(ApartmentProxy):HasShipGroupGiftExpireSoon(slot3_1:getConfig("character")[1])
	end)())
end

slot0_0.UpdateShowIcon = function(slot0, slot1, slot2)
	removeOnButton(slot2)
	setActive(slot2:Find("icon/mask"), false)
	eachChild(slot2:Find("front"), function (slot0)
		setActive(slot0, false)
	end)
end

slot0_0.ReplaceSpecialRoomIcon = function(slot0_1)
	local slot1, slot7, slot12
	slot1 = {}

	for slot5, slot6 in pairs(getProxy(ApartmentProxy):getRawData()) do
		for slot10, slot11 in ipairs(slot6:getSpecialTalking()) do
			slot12 = pg.dorm3d_dialogue_group[slot11].trigger_config[1]

			if slot0_1.roomDic[slot12] then
				slot1[slot12] = slot1[slot12] or {}

				table.insert(slot1[slot12], slot11)
			end
		end
	end

	for slot5, slot6 in pairs(slot1) do
		local slot8_1, slot9_1
		setActive(slot0_1.roomDic[slot5], false)

		slot7 = cloneTplTo(slot0_1.roomDic[slot5], slot0_1.roomDic[slot5].parent, slot0_1.roomDic[slot5].name .. "_special")

		slot0_1:UpdateShowIcon(slot5, slot7)
		GetImageSpriteFromAtlasAsync(string.format("dorm3dselect/room_icon_%s", string.lower(pg.dorm3d_rooms[slot5].assets_prefix)), "", slot7:Find("icon"))
		setActive(slot7:Find("front/complete"), true)
		setActive(slot7:Find("front/complete/favor"), false)
		eachChild(slot7:Find("front/complete/tip"), function (slot0)
			setActive(slot0, slot0.name == "main")
		end)
		table.sort(slot6)

		slot8_1 = slot6[1]
		slot9_1 = pg.dorm3d_dialogue_group[slot8_1]

		if DORM_LOCK_GUIDE and slot8_1 == 10010 then
			return
		end

		onButton(slot0_1, slot7, function ()
			local slot0
			slot0 = slot0_1

			slot0:TryDownloadResource({
				click = true,
				roomId = slot9_1.room_id
			}, function ()
				slot0_1:emit(SelectDorm3DMediator.ON_DORM, {
					roomId = slot9_1.room_id,
					groupIds = {
						slot9_1.char_id
					},
					specialId = slot8_1
				})
			end)
		end, SFX_PANEL)
	end
end

slot0_0.DownloadUpdate = function(slot0_1, slot1_1, slot2)
	switch(slot2, {
		start = function ()
			if slot0_1.roomDic[slot1_1] then
				slot0_1:UpdateIconState(slot1_1)
			end
		end,
		loading = function ()
			local slot0
			if slot0_1.roomDic[slot1_1] then
				slot0 = DormGroupConst.DormDownloadLock

				setSlider(slot0_1.roomDic[slot1_1]:Find("front/loading/progress"), 0, slot0.totalSize, slot0.curSize)
			end
		end,
		finish = function ()
			DormGroupConst.WithDownloadResourceSnapshot(function ()
				for slot3, slot4 in pairs(slot0_1.roomDic) do
					slot0_1:UpdateIconState(slot3)
				end

				slot0_1:CheckGuide("DORM3D_GUIDE_02")
			end)
		end,
		delete = function ()
			if slot0_1.roomDic[slot1_1] then
				slot0_1:UpdateIconState(slot1_1)
			end
		end
	})
end

slot0_0.AfterRoomUnlock = function(slot0_1, slot1_1)
	local slot3, slot4, slot2_1
	slot2_1 = slot1_1.roomId

	if isActive(slot0_1.rtIconTip) then
		slot0_1:HideIconTipWindow()
	end

	slot4 = slot0_1.roomDic[slot2_1]

	eachChild(slot4:Find("icon/mask"), function (slot0)
		setActive(slot0, true)
	end)
	quickPlayAnimation(slot0_1.roomDic[slot2_1], "anim_Dorm3d_selectDorm_icon_unlock")

	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn(false)
	LeanTween.delayedCall(1.2333333333333334, System.Action(function ()
		pg.UIMgr.GetInstance():LoadingOff(false)
		slot0_1:UpdateIconState(slot2_1)
		slot0_1:TryDownloadResource(slot1_1)
		slot0_1:CheckGuide("DORM3D_GUIDE_02")
		slot0_1:SetMapSwitch()
	end))
end

slot0_0.ShowIconTipWindow = function(slot0_1, slot1_1, slot2)
	local slot3, slot4, slot5
	setLocalPosition(slot0_1.rtIconTip:Find("window"), slot0_1.rtIconTip:InverseTransformPoint(slot2.position))
	removeAllChildren(slot0_1.rtIconTip:Find("window/icon"))

	slot2 = cloneTplTo(slot2, slot0_1.rtIconTip:Find("window/icon"))

	slot0_1:UpdateShowIcon(slot1_1, slot2)
	setAnchoredPosition(slot2, Vector2.zero)

	slot3 = ApartmentRoom.New({
		id = slot1_1
	})
	slot4, slot5 = slot3:getDownloadNeedSize()

	setText(slot0_1.rtIconTip:Find("window/Text"), i18n("dorm3d_role_assets_download", ShipGroup.getDefaultShipNameByGroupID(slot3:getPersonalGroupId()), slot3:needDownload() and slot5 or "0B"))
	onButton(slot0_1, slot0_1.rtIconTip:Find("window/btn_confirm"), function ()
		slot0_1:emit(SelectDorm3DMediator.ON_UNLOCK_DORM_ROOM, slot1_1)
	end, SFX_CONFIRM)
	setActive(slot0_1.rtIconTip, true)
end

slot0_0.HideIconTipWindow = function(slot0)
	setActive(slot0.rtIconTip, false)
end

slot0_0.TryDownloadResource = function(slot0, slot1, slot2)
	local slot3, slot4
	if DormGroupConst.IsDownloading() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_now_is_downloading"))

		return
	end

	slot3 = getProxy(ApartmentProxy):getRoom(slot1.roomId)
	slot4 = slot3:getDownloadNameList()

	if #slot4 > 0 then
		DormGroupConst.DormDownload({
			isShowBox = true,
			fileList = slot4,
			finishFunc = function (slot0)
				if slot0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_resource_download_complete"))
				end
			end,
			roomId = slot3.configId
		})
	else
		existCall(slot2)
	end
end

slot0_0.InitResBar = function(slot0)
	slot0.goldMax = slot0.rtRes:Find("gold/max"):GetComponent(typeof(Text))
	slot0.goldValue = slot0.rtRes:Find("gold/Text"):GetComponent(typeof(Text))
	slot0.oilMax = slot0.rtRes:Find("oil/max"):GetComponent(typeof(Text))
	slot0.oilValue = slot0.rtRes:Find("oil/Text"):GetComponent(typeof(Text))
	slot0.gemValue = slot0.rtRes:Find("gem/Text"):GetComponent(typeof(Text))

	onButton(slot0, slot0.rtRes:Find("gold"), function ()
		pg.playerResUI:ClickGold()
	end, SFX_PANEL)
	onButton(slot0, slot0.rtRes:Find("oil"), function ()
		pg.playerResUI:ClickOil()
	end, SFX_PANEL)
	onButton(slot0, slot0.rtRes:Find("gem"), function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
	slot0:UpdateRes()
end

slot0_0.UpdateRes = function(slot0)
	PlayerResUI.StaticFlush(getProxy(PlayerProxy):getRawData(), slot0.goldMax, slot0.goldValue, slot0.oilMax, slot0.oilValue, slot0.gemValue)
end

slot0_0.UpdateWeekTask = function(slot0_1)
	local slot4, slot5, slot1_1, slot2_1, slot3_1, slot6_1
	slot1_1 = getDorm3dGameset("drom3d_weekly_task")[1]
	slot2_1 = getProxy(TaskProxy):getTaskVO(slot1_1)
	slot3_1 = slot2_1:isReceive()
	slot4 = slot3_1 and 3 or slot2_1:getProgress()
	slot5 = slot0_1.rtWeekTask:Find("content")

	for slot9 = 1, 3 do
		triggerToggle(slot5:Find("tpl_" .. slot9), slot9 <= slot4)
	end

	slot6_1 = Drop.Create(slot2_1:getConfig("award_display")[1])

	updateCustomDrop(slot5:Find("Dorm3dIconTpl"), slot6_1)
	onButton(slot0_1, slot5:Find("Dorm3dIconTpl"), function ()
		if not slot3_1 and slot2_1:isFinish() then
			slot0_1:emit(SelectDorm3DMediator.ON_SUBMIT_TASK, slot1_1)
		else
			slot0_1:emit(BaseUI.ON_NEW_DROP, {
				drop = slot6_1
			})
		end
	end, SFX_CONFIRM)
	setActive(slot5:Find("Dorm3dIconTpl/get"), not slot3_1 and slot2_1:isFinish())
	setGray(slot5:Find("Dorm3dIconTpl"), slot3_1)
	onButton(slot0_1, slot0_1._tf:Find("Main/task_done"), function ()
		setActive(slot0_1.rtWeekTask, true)
		setActive(slot0_1._tf:Find("Main/task_done"), false)
	end)
	onButton(slot0_1, slot0_1.rtWeekTask:Find("title"), function ()
		if slot3_1 then
			setActive(slot0_1.rtWeekTask, false)
			setActive(slot0_1._tf:Find("Main/task_done"), true)
		end
	end)
end

slot0_0.CheckGuide = function(slot0, slot1_1)
	if pg.NewStoryMgr.GetInstance():IsPlayed(slot1_1) then
		return
	end

	if DORM_LOCK_GUIDE then
		return false
	end

	return switch(slot1_1, {
		DORM3D_GUIDE_02 = function ()
			local slot0, slot1, slot6
			slot0 = getProxy(ApartmentProxy):getApartment(20220)

			if slot0 and not slot0:needDownload() then
				slot1 = pg.m02

				slot1:sendNotification(GAME.STORY_UPDATE, {
					storyId = slot1_1
				})

				slot1 = pg.m02
				slot6 = pg.NewStoryMgr.GetInstance()

				slot1:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(1, slot6:StoryName2StoryId(slot1_1)))

				slot1 = pg.NewGuideMgr.GetInstance()

				slot1:Play(slot1_1, nil, function ()
					pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(2, pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot1_1)))
				end)

				return true
			end
		end,
		DORM3D_GUIDE_06 = function ()
			local slot0, slot5
			slot0 = pg.m02

			slot0:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot1_1
			})

			slot0 = pg.m02
			slot5 = pg.NewStoryMgr.GetInstance()

			slot0:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(1, slot5:StoryName2StoryId(slot1_1)))

			slot0 = pg.NewGuideMgr.GetInstance()

			slot0:Play(slot1_1, nil, function ()
				pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGuide(2, pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot1_1)))
			end)

			return true
		end
	}, function ()
		return false
	end)
end

slot0_0.SetMapSwitch = function(slot0_1)
	local slot1, slot2, slot7, slot3_1, slot4_1, slot5_1
	slot1 = getProxy(PlayerProxy):getRawData().id
	slot0_1.selectedFloorId = PlayerPrefs.GetInt("DORM_SELECTED_FLOOR_ID" .. slot1, 1)

	if pg.NewGuideMgr.GetInstance():GetCurrentGuideName() == "DORM3D_GUIDE_01" then
		slot0_1.selectedFloorId = 1
	elseif not DORM_LOCK_SELECT_NEW then
		slot2 = pg.dorm3d_set.drom3d_new_room_remind.key_value_int

		if PlayerPrefs.GetInt("DORM_SELECTED_NEW_ROOM_FLOOR" .. slot1 .. slot2, 0) == 0 then
			slot0_1.selectedFloorId = table.indexof(slot0_1.floorData, pg.dorm3d_rooms[slot2].in_map)

			PlayerPrefs.SetInt("DORM_SELECTED_NEW_ROOM_FLOOR" .. slot1 .. slot2, 1)
		end
	end

	slot2 = slot0_1._tf:Find("interludeAni")
	slot3_1 = slot2:GetComponent(typeof(Animation))
	slot4_1 = slot2:GetComponent(typeof(DftAniEvent))

	onButton(slot0_1, slot0_1.rtMain:Find("btn_switch/left"), function ()
		slot4_1:SetTriggerEvent(function ()
			slot0_1:ChangeMap(slot0_1.selectedFloorId - 1)
		end)
		slot3_1:Play("anim_InterludeAni")
	end)
	onButton(slot0_1, slot0_1.rtMain:Find("btn_switch/right"), function ()
		slot4_1:SetTriggerEvent(function ()
			slot0_1:ChangeMap(slot0_1.selectedFloorId + 1)
		end)
		slot3_1:Play("anim_InterludeAni")
	end)
	setActive(slot0_1.rtMain:Find("btn_switch/switchPanel"), false)

	slot5_1 = slot0_1.rtMain:Find("btn_switch/switchPanel"):GetComponent(typeof(Animation))

	slot0_1.rtMain:Find("btn_switch/switchPanel"):GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
		setActive(slot0_1.rtMain:Find("btn_switch/switchPanel"), false)
	end)
	onButton(slot0_1, slot0_1.rtMain:Find("btn_switch/switch"), function ()
		setActive(slot0_1.rtMain:Find("btn_switch/switchPanel"), true)
	end)
	onButton(slot0_1, slot0_1.rtMain:Find("btn_switch/switchPanel"), function ()
		slot5_1:Play("anim_switchPanel_exit")
	end)

	slot7 = UIItemList.New(slot0_1.rtMain:Find("btn_switch/switchPanel/switchScrollView/Viewport/Content"), slot0_1.rtMain:Find("btn_switch/switchPanel/switchScrollView/Viewport/Content/floor"))

	slot7:make(function (slot0, slot1_2, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot0_1.floorData[slot1_2 + 1]
			slot4_2 = Clone(pg.dorm3d_rooms.get_id_list_by_in_map[slot3])

			for slot8 = #slot4_2, 1, -1 do
				if pg.dorm3d_rooms[slot4_2[slot8]].is_common == 1 then
					table.remove(slot4_2, slot8)
				end
			end

			setActive(slot2:Find("select"), slot1_2 + 1 == slot0_1.selectedFloorId)
			setText(slot2:Find("name"), i18n("dorm3d_room_" .. slot3))
			table.sort(slot4_2, CompareFuncs({
				function (slot0)
					local slot1
					slot1 = getProxy(ApartmentProxy):getRoom(slot0)

					return (slot1 and slot1:getState() or "lock") == "complete" and 0 or 1
				end,
				function (slot0)
					return pg.dorm3d_rooms[slot0].type == 2 and 0 or 1
				end
			}))

			slot5 = UIItemList.New(slot2:Find("rooms"), slot2:Find("rooms/room"))

			slot5:make(function (slot0, slot1, slot2)
				local slot3, slot5
				if slot0 == UIItemList.EventUpdate then
					slot3 = slot4_2[slot1 + 1]
					slot5 = getProxy(ApartmentProxy):getRoom(slot3)

					setActive(slot2:Find("lock"), (slot5 and slot5:getState() or "lock") ~= "complete")
					GetImageSpriteFromAtlasAsync(string.format("dorm3dselect/room_icon_%s", string.lower(pg.dorm3d_rooms[slot3].assets_prefix)), "", slot2:Find("normal/mask/icon"), false)
					setText(slot2:Find("roomId"), slot3)
				end
			end)
			slot5:align(#slot4_2)
			onButton(slot0_1, slot2, function ()
				slot4_1:SetTriggerEvent(function ()
					slot0_1:ChangeMap(slot1_2 + 1)
				end)
				slot3_1:Play("anim_InterludeAni")
				slot5_1:Play("anim_switchPanel_exit")
			end, SFX_PANEL)
		end
	end)
	slot7:align(#slot0_1.floorData)
	slot0_1:ChangeMap(slot0_1.selectedFloorId)
end

slot0_0.ChangeMap = function(slot0, slot1)
	local slot2, slot7, slot9, slot16, slot17
	slot0.selectedFloorId = slot1
	slot2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("DORM_SELECTED_FLOOR_ID" .. slot2, slot0.selectedFloorId)
	slot0:SetFloor(slot0.floorData[slot0.selectedFloorId])
	setActive(slot0.rtMain:Find("btn_switch/left"), slot0.selectedFloorId > 1)
	setActive(slot0.rtMain:Find("btn_switch/right"), slot0.selectedFloorId < #slot0.floorData)
	setText(slot0.rtMain:Find("btn_switch/switch/currentName"), i18n("dorm3d_room_" .. slot0.floorData[slot0.selectedFloorId]))

	for slot6 = 0, #slot0.floorData - 1 do
		setActive(slot0.rtMain:Find("btn_switch/switchPanel/switchScrollView/Viewport/Content"):GetChild(slot6):Find("select"), slot6 + 1 == slot1)
	end

	slot0.floorTipFlag = {}
	slot0.floorRoomTipFlag = {}

	for slot6, slot7 in ipairs(slot0.floorData) do
		slot8 = false
		slot9 = {}

		for slot14, slot15 in ipairs(pg.dorm3d_rooms.get_id_list_by_in_map[slot7]) do
			if pg.dorm3d_rooms[slot15].is_common == 0 then
				slot9[slot15] = false
				slot16 = getProxy(ApartmentProxy):getRoom(slot15)
				slot17 = slot16 and slot16:getState()
				slot17 = slot17 or "lock"

				if slot17 == "complete" and slot16:isPersonalRoom() and getProxy(ApartmentProxy):getApartment(slot16:getPersonalGroupId()):getIconTip(slot16:GetConfigID()) then
					slot8 = true
					slot9[slot15] = true
				end

				if slot17 == "complete" and not slot16:isPersonalRoom() then
					slot9[slot15] = PlayerPrefs.GetInt(slot2 .. "_dorm3dRoomInviteSuccess_" .. slot15, 1) == 0
				end
			end
		end

		table.insert(slot0.floorTipFlag, slot8)
		table.insert(slot0.floorRoomTipFlag, slot9)
	end

	if slot0.selectedFloorId > 1 then
		setActive(slot0.rtMain:Find("btn_switch/left/tip"), slot0.floorTipFlag[slot0.selectedFloorId - 1])
	end

	if slot0.selectedFloorId < #slot0.floorData then
		setActive(slot0.rtMain:Find("btn_switch/right/tip"), slot0.floorTipFlag[slot0.selectedFloorId + 1])
	end

	setActive(slot0.rtMain:Find("btn_switch/switch/tip"), table.contains(slot0.floorTipFlag, true))

	slot6 = "btn_switch/switchPanel/switchScrollView/Viewport/Content"

	for slot6 = 0, slot0.rtMain:Find(slot6).childCount - 1 do
		slot7 = slot0.rtMain:Find("btn_switch/switchPanel/switchScrollView/Viewport/Content"):GetChild(slot6)
		slot11 = "rooms"

		for slot11 = 0, slot7:Find(slot11).childCount - 1 do
			slot12 = slot7:Find("rooms"):GetChild(slot11)

			setActive(slot12:Find("normal/tip"), slot0.floorRoomTipFlag[slot6 + 1][tonumber(slot12:Find("roomId"):GetComponent(typeof(Text)).text)])
		end
	end
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.rtIconTip) then
		slot0:HideIconTipWindow()
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.willExit = function(slot0)
	if isActive(slot0.rtIconTip) then
		slot0:HideIconTipWindow()
	end

	if slot0.clearSceneCache then
		-- Nothing
	end
end

return slot0_0
