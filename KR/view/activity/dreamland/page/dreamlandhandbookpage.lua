local slot0_0, slot1_0, slot2_0
slot0_0 = class("DreamlandHandbookPage", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2

slot0_0.getUIName = function(slot0)
	return "DreamlandHandbookUI"
end

slot0_0.OnLoaded = function(slot0)
	local slot1, slot3, slot4, slot5
	slot1 = slot0._tf
	slot0.closeBtn = slot1:Find("bg/close")
	slot3 = slot0._tf
	slot4 = slot3
	slot5 = "bg/tags/ex"
	slot0.tags = {
		[slot1_0] = slot0._tf:Find("bg/tags/area"),
		[slot2_0] = slot3.Find(slot4, slot5)
	}
	slot0.tagTip = {}

	for slot4, slot5 in pairs(slot0.tags) do
		slot0.tagTip[slot4] = slot5:Find("tip")
	end

	slot0.mapContent = slot0._tf:Find("bg/area/content")
	slot0.mapNameTxt = slot0._tf:Find("bg/area/content/name"):GetComponent(typeof(Text))
	slot0.mapDescTxt = slot0._tf:Find("bg/area/content/scrollrect/desc"):GetComponent(typeof(Text))
	slot0.mapGoBtn = slot0._tf:Find("bg/area/content/btn_go")
	slot0.mapGetBtn = slot0._tf:Find("bg/area/content/btn_get")
	slot0.mapGotBtn = slot0._tf:Find("bg/area/content/btn_got")
	slot0.mapAwardList = UIItemList.New(slot0._tf:Find("bg/area/content/awards/list"), slot0._tf:Find("bg/area/content/awards/list/award"))
	slot0.lineUIList = UIItemList.New(slot0._tf:Find("bg/area/content/scrollrect/desc/lines"), slot0._tf:Find("bg/area/content/scrollrect/desc/lines/tpl"))
	slot0.exGoBtn = slot0._tf:Find("bg/ex/content/btn_go")
	slot0.exGetBtn = slot0._tf:Find("bg/ex/content/btn_get")
	slot0.exGotBtn = slot0._tf:Find("bg/ex/content/btn_got")
	slot0.exAwardList = UIItemList.New(slot0._tf:Find("bg/ex/content/awards/list"), slot0._tf:Find("bg/ex/content/awards/list/award"))
	slot0.exContentList = UIItemList.New(slot0._tf:Find("bg/ex/content/scrollrect/content"), slot0._tf:Find("bg/ex/content/scrollrect/content/tpl"))
	slot0.exContent = slot0._tf:Find("bg/ex/content")
	slot0.areaList = UIItemList.New(slot0._tf:Find("bg/area/list"), slot0._tf:Find("bg/area/list/1"))
	slot0.exploreList = UIItemList.New(slot0._tf:Find("bg/ex/list"), slot0._tf:Find("bg/ex/list/tpl"))

	setText(slot0._tf:Find("bg/tags/area/Text"), i18n("dreamland_label_area"))
	setText(slot0._tf:Find("bg/tags/ex/Text"), i18n("dreamland_label_explore"))
	setText(slot0._tf:Find("bg/ex/content/award_desc"), i18n("dreamland_label_explore_award_tip"))

	slot0.tipTr = slot0._tf:Find("tip")
	slot0.tipTxt = slot0.tipTr:Find("Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1_1 = Color.New(0.5843138, 0.5843138, 0.5843138, 1)
	slot2_1 = Color.New(1, 1, 1, 1)

	slot3_1 = function(slot0, slot1)
		local slot2, slot3, slot4
		slot2 = slot0:Find("icon"):GetComponent(typeof(Image))
		slot3 = slot0:Find("Text"):GetComponent(typeof(Text))
		slot4 = slot1 and slot2_1
		slot2.color = slot4 or slot1_1
		slot4 = slot1 and slot2_1
		slot3.color = slot4 or slot1_1
	end

	for slot7_1, slot8_1 in pairs(slot0_1.tags) do
		onToggle(slot0_1, slot8_1, function (slot0)
			slot0_1:SwitchPage(slot7_1)
			slot3_1(slot8_1, slot0)
		end, SFX_PANEL)
		slot3_1(slot8_1, false)
	end

	slot0_1:bind(DreamlandScene.ON_DATA_UPDATE, function (slot0, slot1)
		slot0_1:OnDataUpdate(slot1)
	end)
end

slot0_0.OnDataUpdate = function(slot0, slot1)
	slot0.gameData = slot1.data

	if not slot0:isShowing() then
		return
	end

	if slot1.cmd == DreamlandData.OP_GET_MAP_AWARD then
		slot0:UpdateAreaPage()
	elseif slot1.cmd == DreamlandData.OP_GET_EXPLORE_AWARD then
		slot0:UpdateExplorePage()
	end

	slot0:UpdateTip()
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.gameData = slot1
	slot0.selectedMapId = 1
	slot0.selectedExploreId = 1

	slot0:UpdateTip()
	triggerToggle(slot0.tags[1], true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.UpdateTip = function(slot0)
	setActive(slot0.tagTip[slot1_0], slot0.gameData:ExistAnyMapAward())
	setActive(slot0.tagTip[slot2_0], slot0.gameData:ExistAnyExploreAward())
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveHideTimer()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.SwitchPage = function(slot0, slot1)
	if slot1 == slot1_0 then
		slot0:UpdateAreaPage()
	elseif slot1 == slot2_0 then
		slot0:HideTip()
		slot0:UpdateExplorePage()

		if slot0.gameData:MarkExploreState() then
			slot0:UpdateTip()
		end
	end
end

slot0_0.InitArea = function(slot0_1, slot1_1, slot2)
	local slot4, slot5_1
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.sprite = GetSpriteFromAtlas("ui/DlHandBookUI_atlas", "area" .. slot1_1)

	slot4:SetNativeSize()

	slot5_1 = slot2:Find("selected")

	onToggle(slot0_1, slot2, function (slot0)
		local slot1
		if slot0 then
			slot0_1:UpdateArea(slot1_1)
		end

		slot1 = slot0 and not slot0_1.gameData:IsUnlockMap(slot1_1)

		if slot1 and not slot0_1.initFlag then
			slot0_1:ShowTip(i18n("dreamland_area_lock_tip"))
		end

		if slot1 then
			setActive(slot5_1, false)
		end
	end, SFX_PANEL)
end

slot0_0.GetLineCunt = function(slot0, slot1)
	return math.max(math.ceil(slot1.gameObject.transform.sizeDelta.y / slot0.lineUIList.container:GetComponent(typeof(VerticalLayoutGroup)).spacing), 4)
end

slot0_0.UpdateArea = function(slot0_1, slot1_1)
	local slot3, slot7, slot2_1, slot4_1, slot5_1
	slot2_1 = slot0_1.gameData:IsUnlockMap(slot1_1)

	if not slot2_1 then
		setActive(slot0_1.mapContent, false)

		return
	end

	setActive(slot0_1.mapContent, true)

	slot0_1.selectedMapId = slot1_1
	slot3 = slot0_1.gameData:FindMap(slot1_1)
	slot0_1.mapNameTxt.text = slot3.name
	slot0_1.mapDescTxt.text = HXSet.hxLan(slot3.desc)

	onNextTick(function ()
		slot0_1.lineUIList:align(slot0_1:GetLineCunt(slot0_1.mapDescTxt))
	end)

	slot4_1 = slot0_1.gameData:IsReceiveMapAward(slot1_1)

	setActive(slot0_1.mapGoBtn, not slot2_1)

	slot7 = slot2_1 and not slot4_1

	setActive(slot0_1.mapGetBtn, slot7)
	setActive(slot0_1.mapGotBtn, slot2_1 and slot4_1)

	slot5_1 = slot3.unlock_drop_display

	slot0_1.mapAwardList:make(function (slot0, slot1, slot2)
		local slot7
		if slot0 == UIItemList.EventUpdate then
			slot7 = slot2_1

			slot0_1:UpdateDrop(slot2, slot5_1[slot1 + 1], slot7 and slot4_1)
		end
	end)
	slot0_1.mapAwardList:align(#slot5_1)
	onButton(slot0_1, slot0_1.mapGetBtn, function ()
		if slot2_1 and not slot4_1 then
			slot0_1:CheckAwardOverflow(slot5_1, function ()
				slot0_1:emit(DreamlandMediator.GET_MAP_AWARD, slot0_1.gameData:GetActivityId(), slot1_1)
			end)
		end
	end, SFX_PANEL)
end

slot0_0.InitAreaPage = function(slot0_1)
	local slot1_1
	slot0_1.areaTrs = {}
	slot1_1 = slot0_1.gameData:GetAllMapId()

	slot0_1.areaList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:InitArea(slot1_1[slot1 + 1], slot2)

			slot0_1.areaTrs[slot1_1[slot1 + 1]] = slot2
		end
	end)
	slot0_1.areaList:align(#slot1_1)
end

slot0_0.UpdateAreaPage = function(slot0)
	local slot6, slot9
	if not slot0.isInitAreaPage then
		slot0:InitAreaPage()

		slot0.isInitAreaPage = true
	end

	for slot4, slot5 in pairs(slot0.areaTrs) do
		slot6 = slot0.gameData:IsUnlockMap(slot4)
		slot9 = slot5

		setActive(slot5.Find(slot9, "tip"), slot6 and not slot0.gameData:IsReceiveMapAward(slot4))
		setActive(slot5:Find("mask"), not slot6)
	end

	slot0.initFlag = true

	triggerToggle(slot0.areaTrs[slot0.selectedMapId], true)

	slot0.initFlag = false
end

slot0_0.InitExplore = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot5, slot6_1, slot7_1, slot8_1
	slot3 = slot0_1.gameData
	slot3 = slot3:FindMap(slot2_1)
	slot5 = slot1_1:Find("num")
	slot5 = slot5:GetComponent(typeof(Image))
	slot5.sprite = GetSpriteFromAtlas("ui/DlHandBookUI_atlas", "ex_print" .. slot2_1)

	slot5:SetNativeSize()

	slot6_1 = slot1_1:Find("Text")
	slot6_1 = slot6_1:GetComponent(typeof(Text))
	slot7_1 = Color.New(0.3058824, 0.3058824, 0.3607843)
	slot8_1 = Color.New(0.145098, 0.3215686, 0.9254902)

	onToggle(slot0_1, slot1_1, function (slot0)
		local slot1, slot2
		if slot0 then
			slot0_1:UpdateExplore(slot2_1)
		end

		if slot0 and not slot0_1.gameData:IsUnlockMap(slot2_1) then
			setActive(slot1_1:Find("selected"), false)
		end

		slot1 = slot6_1
		slot2 = slot0 and slot8_1
		slot1.color = slot2 or slot7_1
	end, SFX_PANEL)
	onButton(slot0_1, slot1_1:Find("lock"), function (slot0)
		slot0_1:ShowTip(i18n("dreamland_area_lock_tip"))
	end, SFX_PANEL)
end

slot0_0.UpdateExplore = function(slot0_1, slot1_1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	if not slot0_1.gameData:IsUnlockMap(slot1_1) then
		setActive(slot0_1.exContent, false)

		return
	end

	slot0_1.selectedExploreId = slot1_1

	setActive(slot0_1.exContent, true)

	slot2 = slot0_1.gameData:FindMap(slot1_1)
	slot3_1 = slot0_1.gameData:IsFinishMapExplore(slot1_1)
	slot4_1 = slot0_1.gameData:IsReceiveExploreAward(slot1_1)

	setActive(slot0_1.exGoBtn, not slot3_1)

	slot7 = slot3_1 and not slot4_1

	setActive(slot0_1.exGetBtn, slot7)
	setActive(slot0_1.exGotBtn, slot3_1 and slot4_1)

	slot5_1 = slot2.explore_drop_display

	slot0_1.exAwardList:make(function (slot0, slot1, slot2)
		local slot7
		if slot0 == UIItemList.EventUpdate then
			slot7 = slot3_1

			slot0_1:UpdateDrop(slot2, slot5_1[slot1 + 1], slot7 and slot4_1)
		end
	end)
	slot0_1.exAwardList:align(#slot5_1)

	slot6_1 = slot0_1.gameData:GetMainExploreInMap(slot2)

	slot0_1.exContentList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateExploreObj(slot2, slot1 + 1, slot6_1[slot1 + 1])
		end
	end)
	slot0_1.exContentList:align(#slot6_1)
	onButton(slot0_1, slot0_1.exGetBtn, function (slot0)
		if slot3_1 and not slot4_1 then
			slot0_1:CheckAwardOverflow(slot5_1, function ()
				slot0_1:emit(DreamlandMediator.GET_EXPLORE_AWARD, slot0_1.gameData:GetActivityId(), slot1_1)
			end)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateExploreObj = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot8_1
	slot4 = slot0.gameData:FindExploreObj(slot3)
	slot5 = slot1:Find("1")
	slot6 = slot1:Find("2")
	slot7 = slot2 % 2
	slot7 = slot7 == 0 and slot6 or slot5

	setActive(slot5, slot7 == slot5)
	setActive(slot6, slot7 == slot6)

	slot8_1 = slot7:Find("icon"):GetComponent(typeof(Image))

	LoadSpriteAsync("exploreObj/" .. slot4.pic, function (slot0)
		slot8_1.sprite = slot0
	end)

	slot9 = slot7:Find("tip"):GetComponent(typeof(Text))
	slot10 = slot7:Find("scrollrect/desc"):GetComponent(typeof(Text))
	slot11 = slot0.gameData:IsRecordExplore(slot3)

	setActive(slot7:Find("tipbg"), not slot11)

	slot10.text = HXSet.hxLan(slot11 and slot4.dispaly_desc or "")
	slot9.text = HXSet.hxLan(slot11 and "" or slot4.tip_desc)

	setActive(slot7:Find("lock"), not slot11)

	slot8_1.color = slot11 and Color.New(1, 1, 1, 1) or Color.New(1, 1, 1, 0.25)
end

slot0_0.InitExplorePage = function(slot0_1)
	local slot1_1
	slot0_1.exploreTrs = {}
	slot1_1 = slot0_1.gameData:GetAllMapId()

	slot0_1.exploreList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:InitExplore(slot2, slot1_1[slot1 + 1])

			slot0_1.exploreTrs[slot1_1[slot1 + 1]] = slot2
		end
	end)
	slot0_1.exploreList:align(#slot1_1)
end

slot0_0.UpdateExplorePage = function(slot0)
	local slot6
	if not slot0.isInitExplorePage then
		slot0:InitExplorePage()

		slot0.isInitExplorePage = true
	end

	for slot4, slot5 in pairs(slot0.exploreTrs) do
		slot6 = slot0.gameData:IsUnlockMap(slot4)

		setText(slot5:Find("Text"), slot6 and slot0.gameData:FindMap(slot4).name or "")
		setActive(slot5:Find("lock"), not slot6)
		setToggleEnabled(slot5, slot6)

		slot5:Find("Text"):GetComponent(typeof(Text)).color = Color.New(0.3058824, 0.3058824, 0.3607843)

		setActive(slot5:Find("tip"), slot0.gameData:IsFinishMapExplore(slot4) and not slot0.gameData:IsReceiveExploreAward(slot4))
	end

	triggerToggle(slot0.exploreTrs[slot0.selectedExploreId], true)
end

slot0_0.CheckAwardOverflow = function(slot0, slot1, slot2)
	local slot5
	slot3, slot4 = Task.StaticJudgeOverflow(false, false, false, true, true, slot1)

	if slot3 then
		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("award_max_warning"),
			items = slot4,
			onYes = slot2
		})
	else
		slot2()
	end
end

slot0_0.UpdateDrop = function(slot0_1, slot1, slot2, slot3)
	local slot4_1
	slot4_1 = Drop.New({
		type = slot2[1],
		id = slot2[2],
		count = slot2[3]
	})

	updateDrop(slot1:Find("mask_1"), slot4_1)
	onButton(slot0_1, slot1, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
	setActive(slot1:Find("mask"), slot3)
end

slot0_0.ShowTip = function(slot0, slot1)
	slot0.tipTxt.text = slot1

	setActive(slot0.tipTr, true)
	slot0:AddHideTimer()
end

slot0_0.HideTip = function(slot0)
	slot0:RemoveHideTimer()
	setActive(slot0.tipTr, false)
end

slot0_0.AddHideTimer = function(slot0_1)
	slot0_1:RemoveHideTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:RemoveHideTimer()
		setActive(slot0_1.tipTr, false)

		slot0_1.tipTxt.text = ""
	end, 3, 1)

	slot0_1.timer:Start()
end

slot0_0.RemoveHideTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
