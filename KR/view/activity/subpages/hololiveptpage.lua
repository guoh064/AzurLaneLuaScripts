local slot0_0
slot0_0 = class("HoloLivePtPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.charImg = slot0.bg:Find("charImg")
	slot0.numImg = slot0.bg:Find("numImg")
	slot0.chapterImg = slot0.bg:Find("chapterImg")
	slot0.spineCharContainer = slot0.bg:Find("SpineChar")
	slot0.scrollTextMask = slot0.bg:Find("ScrollText")
	slot0.scrollTextContainer = slot0.bg:Find("ScrollText/TextList")
	slot0.scrollTextTpl = slot0.bg:Find("TextTpl")
end

slot0_0.OnDataSetting = function(slot0)
	slot0_0.super.OnDataSetting(slot0)

	slot0.ptCount = slot0.ptData:GetResProgress()
	slot0.ptRank = pg.activity_event_pt[slot0.activity.id].pt_list
	slot0.picNameList = pg.activity_event_pt[slot0.activity.id].pic_list
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot2, slot5, slot4_1
	slot0_0.super.OnFirstFlush(slot0_1)
	slot0_1:initScrollTextList()

	slot2 = math.floor(slot0_1.ptCount / (slot0_1.ptRank[2] - slot0_1.ptRank[1])) + 1

	if slot2 > #slot0_1.picNameList then
		slot2 = #slot0_1.picNameList
	end

	LoadSpriteAtlasAsync("ui/activityuipage/hololiveptpage", slot0_1.picNameList[slot2], function (slot0)
		setImageSprite(slot0_1.charImg, slot0)
	end)
	LoadSpriteAtlasAsync("ui/activityuipage/hololiveptpage", "#" .. slot2, function (slot0)
		setImageSprite(slot0_1.numImg, slot0)
	end)
	LoadSpriteAtlasAsync("ui/activityuipage/hololiveptpage", "jiaobiao_" .. slot2, function (slot0)
		setImageSprite(slot0_1.chapterImg, slot0)
	end)

	slot4_1 = "vtuber_shion"
	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn()

	slot5 = PoolMgr.GetInstance()

	slot5:GetSpineChar(slot4_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.prefab = slot4_1
		slot0_1.model = slot0
		tf(slot0).localScale = Vector3(1, 1, 1)

		slot0:GetComponent("SpineAnimUI"):SetAction("stand", 0)
		setParent(slot0, slot0_1.spineCharContainer)
	end)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.scrollTextTimer then
		slot0.scrollTextTimer:Stop()

		slot0.scrollTextTimer = nil
	end

	if slot0.prefab and slot0.model then
		PoolMgr.GetInstance():ReturnSpineChar(slot0.prefab, slot0.model)

		slot0.prefab = nil
		slot0.model = nil
	end
end

slot0_0.initScrollTextList = function(slot0_1)
	local slot6_1, slot7_1, slot8_1, slot10_1
	setText(slot0_1.scrollTextTpl, slot0_1.activity:getConfig("config_client").scrollStr)

	slot6_1 = slot0_1.scrollTextContainer.localPosition.x - (GetComponent(slot0_1.scrollTextTpl, "Text").preferredWidth + slot0_1.scrollTextMask.rect.width + 50)
	slot7_1 = 50
	slot8_1 = 0.016666666666666666

	UIItemList.New(slot0_1.scrollTextContainer, slot0_1.scrollTextTpl):align(2)

	slot10_1 = slot0_1.scrollTextContainer:GetChild(1)
	slot0_1.scrollTextTimer = Timer.New(function ()
		local slot0
		slot0 = slot0_1.scrollTextContainer.localPosition.x - slot7_1 * slot8_1

		if slot0 <= slot6_1 then
			slot0 = slot10_1.localPosition.x + slot0_1.scrollTextContainer.localPosition.x
		end

		slot0_1.scrollTextContainer.localPosition = Vector3(slot0, 0, 0)
	end, slot8_1, -1, true)

	slot0_1.scrollTextTimer:Start()
end

return slot0_0
