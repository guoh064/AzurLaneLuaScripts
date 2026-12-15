local slot0_0
slot0_0 = class("MallStaffLayer", import("view.base.BaseUI"))
slot0_0.ATTR_INFOS = {
	{
		"ring_yellow",
		"#ffe59b"
	},
	{
		"ring_green",
		"#9ecf76"
	},
	{
		"ring_blue",
		"#769acf"
	}
}

slot0_0.getUIName = function(slot0)
	return "MallStaffUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHomeBtn, function ()
		slot0_1:quickExitFunc()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHelpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.mall_help.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1.uiFloorsTF
	slot0_1.floorsUIList = UIItemList.New(slot0_1.uiFloorsTF, slot3:Find("tpl"))
	slot1 = slot0_1.floorsUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitFloorTpl(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateFloorTpl(slot1, slot2)
		end
	end)

	slot3 = slot0_1.uiTargetTF
	slot0_1.targetUIList = UIItemList.New(slot0_1.uiTargetTF, slot3:Find("tpl"))
	slot1 = slot0_1.targetUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTargetTpl(slot1, slot2)
		end
	end)

	slot1 = slot0_1.uiScrollTF
	slot0_1.scrollCom = slot1:GetComponent("LScrollRect")

	slot0_1.scrollCom.onInitItem = function(slot0)
		slot0_1:OnInitStaffItem(slot0)
	end

	slot0_1.scrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateStaffItem(slot0, slot1)
	end

	setText(slot0_1.uiTitleText, i18n("mall_title"))
	setText(slot0_1.uiTitleEnText, i18n("mall_title_en"))

	slot2 = slot0_1.uiFloorsTF

	setText(slot2:Find("tpl/lock/Text"), i18n("mall_floor_lock"))

	slot2 = slot0_1.uiRankTF

	eachChild(slot2:Find("open"), function (slot0)
		setText(slot0, MallUtil.RANK2NAME[tonumber(slot0.name)])
	end)
end

slot0_0.didEnter = function(slot0)
	slot0.curFloorId = slot0.contextData.floorId

	slot0:UpdateData()
	slot0:UpdateView()
end

slot0_0.UpdateData = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot0.level = slot0.activity:GetLevelData().level
	slot0.floorList = slot0.activity:GetFloorList()
	slot0.staffList = slot0.activity:GetStaffList()
	slot0.cards = {}
end

slot0_0.UpdateView = function(slot0)
	slot0.floorsUIList:align(#slot0.floorList)
	triggerButton(slot0.floorsUIList.container:Find(tostring(slot0.curFloorId)))
end

slot0_0.InitFloorTpl = function(slot0, slot1, slot2)
	slot3 = slot0.floorList[slot1 + 1]
	slot2.name = slot3.id

	GetImageSpriteFromAtlasAsync("ui/mallstaffui_atlas", slot3.id .. "f", slot2:Find("unsel/f"), true)
	GetImageSpriteFromAtlasAsync("ui/mallstaffui_atlas", slot3.id .. "f_sel", slot2:Find("sel/f"), true)
end

slot0_0.UpdateFloorTpl = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1, slot5_1
	slot3_1 = slot0_1.floorList[slot1 + 1]

	setActive(slot2_1:Find("lock"), not slot3_1:IsUnlock())

	slot4 = slot3_1.id == slot0_1.curFloorId

	setActive(slot2_1:Find("sel"), slot4)
	setActive(slot2_1:Find("unsel"), not slot4)

	if not slot3_1:IsUnlock() then
		setActive(slot2_1:Find("staffs"), false)

		return
	end

	setActive(slot2_1:Find("staffs"), true)

	slot5_1 = slot3_1:GetStaffList()

	UIItemList.StaticAlign(slot2_1:Find("staffs"), slot2_1:Find("staffs/tpl"), #slot5_1, function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot4_2 = slot0_1.activity:GetStaff(slot5_1[slot1_2 + 1])

			setActive(slot2:Find("icon"), slot4_2)

			if slot4_2 then
				MallStaffCard.StaticUpdateIcon(slot2:Find("icon"), slot4_2.tid)
			end

			onButton(slot0_1, slot2, function ()
				if slot0_1.curFloorId ~= slot3_1.id then
					triggerButton(slot2_1)

					return
				end

				if not slot4_2 then
					return
				end

				slot0_1.activity:SetFloorStaff(slot3_1.id, slot1_2 + 1, 0)
				slot0_1:UpdateView()
			end)
		end
	end)
	onButton(slot0_1, slot2_1, function ()
		if not slot3_1:IsUnlock() then
			return
		end

		slot0_1.curFloorId = slot3_1.id

		slot0_1.floorsUIList:eachActive(function (slot0, slot1)
			local slot2_3
			slot2_3 = slot0_1.floorList[slot0 + 1].id == slot0_1.curFloorId

			setActive(slot1:Find("sel"), slot2_3)
			setActive(slot1:Find("unsel"), not slot2_3)
			eachChild(slot1:Find("staffs"), function (slot0)
				setActive(slot0:Find("c_sel"), slot2_3)
				setActive(slot0:Find("c"), not slot2_3)
			end)
		end)
		slot0_0.CheckUpdateFloorStaffs(slot0_1.activity)
		slot0_1:UpdataRight()
	end)
end

slot0_0.UpdataRight = function(slot0)
	local slot1, slot5, slot7, slot4_1
	slot0.selIds = underscore.select(slot0.activity:GetFloor(slot0.curFloorId):GetStaffList(), function (slot0)
		return slot0 ~= 0
	end)

	GetImageSpriteFromAtlasAsync("ui/mallstaffui_atlas", "title_" .. slot0.curFloorId .. "f", slot0.uiRightTitleTF, true)

	slot0.allAttrDatas = {}
	slot1 = slot0.activity:GetFloor(slot0.curFloorId)
	slot5 = slot0.level

	for slot5, slot6 in ipairs(slot1:GetTargetInfos(slot5)) do
		table.insert(slot0.allAttrDatas, {
			cur = 0,
			id = slot5,
			base = slot6[1],
			max = slot6[2]
		})
	end

	for slot5, slot6 in ipairs(slot1:GetStaffList()) do
		if slot6 ~= 0 then
			for slot11, slot12 in ipairs(slot0.activity:GetStaff(slot6):GetAttrList()) do
				slot0.allAttrDatas[slot11].cur = slot0.allAttrDatas[slot11].cur + slot12
			end
		end
	end

	slot0.showAttrDatas = underscore.select(slot0.allAttrDatas, function (slot0)
		return slot0.base ~= 0 and slot0.max ~= 0
	end)

	table.sort(slot0.showAttrDatas, CompareFuncs({
		function (slot0)
			return slot0.id
		end
	}))

	slot4_1 = MallUtil.GetFloorRank(underscore.reduce(slot0.showAttrDatas, 0, function (slot0, slot1)
		return slot0 + slot1.cur
	end), underscore.reduce(slot0.showAttrDatas, 0, function (slot0, slot1)
		return slot0 + slot1.base
	end))
	slot5 = slot4_1 ~= MallUtil.FLOOR_RANK.CLOSE

	setActive(slot0.uiRankTF:Find("open"), slot5)
	setActive(slot0.uiRankTF:Find("close"), not slot5)

	if slot5 then
		slot7 = slot0.uiRankTF

		eachChild(slot7:Find("open"), function (slot0)
			setActive(slot0, tonumber(slot0.name) == slot4_1)
		end)
	end

	slot0.targetUIList:align(#slot0.showAttrDatas)
	slot0:SortList()
	slot0.scrollCom:SetTotalCount(#slot0.staffList)
end

slot0_0.SortList = function(slot0_1)
	table.sort(slot0_1.staffList, CompareFuncs({
		function (slot0)
			slot1, slot2 = slot0:GetStatusInfos()

			return slot1 == MallStaff.STATUS.ORDER and 1 or 0
		end,
		function (slot0)
			local slot1, slot2
			slot1, slot2 = slot0:GetStatusInfos()

			return slot1 == MallStaff.STATUS.FLOOR and slot2.floorId ~= slot0_1.curFloorId and 1 or 0
		end,
		function (slot0)
			return -slot0.id
		end
	}))
end

slot0_0.UpdateTargetTpl = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.showAttrDatas[slot1 + 1]

	GetImageSpriteFromAtlasAsync("ui/mallstaffui_atlas", "attr" .. slot3.id, slot2:Find("icon"), true)

	slot5 = slot0:GetAttrInfos(slot3)

	GetImageSpriteFromAtlasAsync("ui/mallstaffui_atlas", slot5[1], slot2:Find("ring/v"), true)
	setFillAmount(slot2:Find("ring/r"), slot3.base / slot3.max)
	setFillAmount(slot2:Find("ring/v"), slot3.cur / slot3.max)
	setText(slot2:Find("bg/Text"), (setColorStr(slot3.cur, slot5[2]) or slot3.cur) .. "/" .. slot3.max)
end

slot0_0.GetAttrInfos = function(slot0, slot1)
	if slot1.max <= slot1.cur then
		return slot0_0.ATTR_INFOS[3]
	end

	if slot1.base <= slot1.cur then
		return slot0_0.ATTR_INFOS[2]
	end

	return slot0_0.ATTR_INFOS[1]
end

slot0_0.OnInitStaffItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = MallStaffCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		local slot0_2, slot1_2, slot2_2
		slot0_2 = slot0_1.activity:GetFloor(slot0_1.curFloorId):GetEmptyIdx()

		if not slot0_2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mall_staff_position_full_tip"))

			return
		end

		slot1_2, slot2_2 = slot2_1.staff:GetStatusInfos()

		if slot1_2 == MallStaff.STATUS.ORDER then
			return
		end

		if slot1_2 == MallStaff.STATUS.FLOOR and slot2_2.floorId == slot0_1.curFloorId then
			return
		end

		seriesAsync({
			function (slot0_3)
				local slot1
				if slot1_2 == MallStaff.STATUS.FLOOR then
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("mall_change_floor_sure"),
						onYes = function ()
							slot0_1.activity:SetFloorStaff(slot2_2.floorId, slot2_2.floorIdx, 0)
							slot0_3()
						end
					})
				else
					slot0_3()
				end
			end
		}, function ()
			slot0_1.activity:SetFloorStaff(slot0_1.curFloorId, slot0_2, slot2_1.id)
			slot0_1:UpdateView()
		end)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateStaffItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitStaffItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.staffList[slot1 + 1], slot0.selIds, true, underscore.map(slot0.showAttrDatas, function (slot0)
		return slot0.id
	end))
end

slot0_0.willExit = function(slot0)
	slot0_0.CheckUpdateFloorStaffs(slot0.activity)
	ClearLScrollrect(slot0.scrollCom)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

slot0_0.CheckUpdateFloorStaffs = function(slot0, slot1)
	if slot0:NeedUpdateFloorStaff() then
		pg.m02:sendNotification(GAME.ACTIVITY_MALL_OP, {
			activity_id = slot0.id,
			cmd = ActivityMallOPCommand.CMD.SET_FLOOR_STAFF,
			arg_list = slot0:GetFloorStaffList(),
			callback = slot1
		})
	end
end

return slot0_0
