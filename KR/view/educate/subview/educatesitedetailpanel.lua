local slot0, slot1_0, slot2_0
slot0 = class("EducateSiteDetailPanel", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "EducateSiteDetailUI"
end

slot0.OnInit = function(slot0_1)
	setActive(slot0_1._tf, false)

	slot0_1.anim = slot0_1._tf:Find("adapt"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("adapt"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		setActive(slot0_1._tf, false)

		if slot0_1.contextData.onExit then
			slot0_1.contextData.onExit()
		end
	end)

	slot0_1.windowTF = slot0_1._tf:Find("adapt/window")
	slot0_1.closeBtn = slot0_1.windowTF:Find("close_btn")
	slot0_1.nameTF = slot0_1.windowTF:Find("name_bg/name")
	slot0_1.picTF = slot0_1.windowTF:Find("pic")
	slot0_1.descTF = slot0_1.windowTF:Find("desc")
	slot0_1.optionsTF = slot0_1.windowTF:Find("options/content")
	slot0_1.optionTpl = slot0_1.windowTF:Find("option_tpl")

	setText(slot0_1.optionTpl:Find("limit/Text"), i18n("child_option_limit"))
	setText(slot0_1.optionTpl:Find("type_2/awards/polaroid/Text"), i18n("child_random_polaroid_drop"))
	setActive(slot0_1.optionTpl, false)

	slot0_1.optionUIList = UIItemList.New(slot0_1.optionsTF, slot0_1.optionTpl)
	slot0_1.performTF = slot0_1._tf:Find("perform")
	slot0_1.performName = slot0_1.performTF:Find("name")

	slot0_1:addListener()
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = -2
	})
end

slot0.addListener = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:onClose()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:onClose()
	end, SFX_PANEL)

	slot1 = slot0_1.optionUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateOptionItem(slot1, slot2)
		end
	end)

	slot0_1.optionIds = {}
end

slot0.checkSpecEvent = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(EducateProxy):GetEventProxy():GetSiteSpecEvents(slot1)

	if #slot3 > 0 then
		slot0:emit(EducateMapMediator.ON_SPECIAL_EVENT_TRIGGER, {
			siteId = slot1,
			id = slot3[1].id,
			callback = slot2
		})
	else
		slot2()
	end
end

slot0.showSpecEvent = function(slot0_1, slot1_1, slot2, slot3, slot4_1)
	local slot5, slot6, slot8, slot7_1
	slot5 = pg.child_event_special[slot2].performance
	slot6 = EducateHelper.GetDialogueShowDrops(slot3)
	slot7_1 = EducateHelper.GetCommonShowDrops(slot3)

	slot8 = function()
		if #slot7_1 > 0 then
			slot0_1:emit(EducateBaseUI.EDUCATE_ON_AWARD, {
				items = slot7_1,
				removeFunc = function ()
					slot0_1:checkSpecEvent(slot1_1, slot4_1)
				end
			})
		else
			slot0_1:checkSpecEvent(slot1_1, slot4_1)
		end

		setActive(slot0_1.performTF, false)
	end

	if #slot5 > 0 then
		setActive(slot0_1.performTF, true)
		pg.PerformMgr.GetInstance():PlayGroup(slot5, slot8, slot6)
	elseif slot8 then
		slot8()
	end
end

slot0.showSiteDetailById = function(slot0_1, slot1)
	if slot0_1.siteId == slot1 then
		return
	end

	slot0_1.siteId = slot1
	slot0_1.config = pg.child_site[slot0_1.siteId]

	slot0_1:checkSpecEvent(slot0_1.siteId, function ()
		slot0_1:showDetailPanel()
	end)
end

slot0.addTaskProgress = function(slot0)
	local slot2, slot3, slot4
	slot2 = {}
	slot3 = {}
	slot4 = {}

	for slot8, slot9 in ipairs(getProxy(EducateProxy):GetTaskProxy():GetSiteEnterAddTasks(slot0.siteId)) do
		if slot9:IsMind() then
			table.insert(slot2, {
				progress = 1,
				task_id = slot9.id
			})
		end

		if slot9:IsTarget() then
			table.insert(slot3, {
				progress = 1,
				task_id = slot9.id
			})
		end

		if slot9:IsMain() then
			table.insert(slot4, {
				progress = 1,
				task_id = slot9.id
			})
		end
	end

	if #slot2 > 0 then
		slot0:emit(EducateMapMediator.ON_ADD_TASK_PROGRESS, {
			system = EducateTask.SYSTEM_TYPE_MIND,
			progresses = slot2
		})
	end

	if #slot3 > 0 then
		slot0:emit(EducateMapMediator.ON_ADD_TASK_PROGRESS, {
			system = EducateTask.SYSTEM_TYPE_TARGET,
			progresses = slot3
		})
	end

	if #slot4 > 0 then
		slot0:emit(EducateMapMediator.ON_ADD_TASK_PROGRESS, {
			system = EducateTask.STSTEM_TYPE_MAIN,
			progresses = slot4
		})
	end
end

slot1_0 = function(slot0, slot1, slot2)
	if slot1[2] == -1 then
		LoadImageSpriteAtlasAsync("ui/educatecommonui_atlas", "res_-1", findTF(slot0, "Image"), true)
		setText(findTF(slot0, "Text"), i18n("child_random_ops_drop"))
	else
		slot3 = ""
		slot4 = ""

		if slot1[1] == EducateConst.DROP_TYPE_ATTR then
			slot3 = "attr_"
			slot4 = pg.child_attr[slot1[2]].name
		elseif slot1[1] == EducateConst.DROP_TYPE_RES then
			slot3 = "res_"
			slot4 = pg.child_resource[slot1[2]].name
		end

		LoadImageSpriteAtlasAsync("ui/educatecommonui_atlas", slot3 .. slot1[2], findTF(slot0, "Image"), true)
		setText(findTF(slot0, "Text"), slot4 .. "+" .. slot1[3])
	end
end

slot2_0 = function(slot0, slot1)
	slot2 = ""

	if slot1[1] == EducateConst.DROP_TYPE_ATTR then
		slot2 = "attr_"
	elseif slot1[1] == EducateConst.DROP_TYPE_RES then
		slot2 = "res_"
	end

	LoadImageSpriteAtlasAsync("ui/educatecommonui_atlas", slot2 .. slot1[2], findTF(slot0, "Image"), true)
	setText(findTF(slot0, "Text"), "-" .. slot1[3])
end

slot0.updateOptionItem = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1, slot5_1, slot6_1
	GetOrAddComponent(slot2_1, "CanvasGroup").alpha = 1
	slot2_1.name = tostring(slot1 + 1)
	slot3_1 = slot0_1.optionVOs[slot1 + 1]

	setActive(slot2_1:Find("limit"), slot3_1:IsShowLimit())

	slot4 = slot3_1:GetType()

	for slot8 = 1, 3 do
		setActive(slot2_1:Find("type_" .. slot8), slot8 == slot4)
	end

	slot5_1 = slot2_1:Find("type_" .. slot4)
	slot6_1 = not slot3_1:IsCountLimit() and true or slot3_1:CanTrigger()

	setGray(slot2_1, not slot6_1)
	switch(slot4, {
		[EducateSiteOption.TYPE_SHOP] = function ()
			setText(slot5_1:Find("name/Text"), slot3_1:getConfig("name"))
			onButton(slot0_1, slot2_1, function ()
				slot0_1:emit(EducateMapMediator.ON_OPEN_SHOP, slot3_1:GetLinkId())
			end, SFX_PANEL)
		end,
		[EducateSiteOption.TYPE_EVENT] = function ()
			local slot0, slot1, slot3, slot6, slot2_2, slot5_2
			setText(slot5_1:Find("name"), shortenString(slot3_1:getConfig("name") .. slot3_1:GetCntText(), 12))

			slot0 = slot3_1:IsShowPolaroid()

			setActive(slot5_1:Find("awards/polaroid"), slot0)

			slot1 = slot0 and 2 or 3
			slot2_2 = slot3_1:GetResults()
			slot3 = UIItemList.New(slot5_1:Find("awards/normal"), slot5_1:Find("awards/normal/tpl"))

			slot3:make(function (slot0, slot1, slot2)
				if slot0 == UIItemList.EventUpdate then
					slot1_0(slot2, slot2_2[slot1 + 1])
				end
			end)
			slot3:align(slot1 < #slot2_2 and slot1 or #slot2_2)

			slot5_2 = slot3_1:GetCost()
			slot6 = UIItemList.New(slot5_1:Find("costs"), slot5_1:Find("costs/tpl"))

			slot6:make(function (slot0, slot1, slot2)
				if slot0 == UIItemList.EventUpdate then
					slot2_0(slot2, slot5_2[slot1 + 1], "-")
				end
			end)
			slot6:align(#slot5_2)
			onButton(slot0_1, slot2_1, function ()
				if not slot6_1 then
					return
				end

				slot0_1:emit(EducateMapMediator.ON_MAP_SITE_OPERATE, {
					siteId = slot0_1.siteId,
					optionVO = slot3_1
				})
			end, SFX_PANEL)
		end,
		[EducateSiteOption.TYPE_SITE] = function ()
			setText(slot5_1:Find("name/Text"), slot3_1:getConfig("name"))
			onButton(slot0_1, slot2_1, function ()
				local slot0
				slot0 = slot3_1:GetLinkId()

				assert(pg.child_site[slot0], "child_site不存在id:" .. slot0)
				table.insert(slot0_1.siteQueue, slot0)
				slot0_1:showSiteDetailById(slot0)
			end, SFX_PANEL)
		end
	})
end

slot0.showDetailPanel = function(slot0)
	slot0:addTaskProgress()
	setActive(slot0.windowTF, true)
	setText(slot0.nameTF, slot0.config.name)
	setText(slot0.descTF, slot0.config.desc)
	LoadImageSpriteAsync("educatesite/" .. slot0.config.pic, slot0.picTF, true)

	slot0.optionVOs = getProxy(EducateProxy):GetOptionsBySiteId(slot0.siteId)

	slot0.optionUIList:align(#slot0.optionVOs)
end

slot0.showSitePerform = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	local slot9, slot12, slot6_1, slot7_1, slot8_1, slot10_1, slot11_1
	slot6_1 = EducateHelper.GetDialogueShowDrops(slot4)
	slot7_1 = EducateHelper.GetDialogueShowDrops(slot5)
	slot8_1 = table.mergeArray(EducateHelper.GetCommonShowDrops(slot4), EducateHelper.GetCommonShowDrops(slot5))
	slot9 = {}
	slot10_1 = pg.child_site_option_branch[slot2].performance
	slot11_1 = pg.child_site_option[slot1].name

	table.insert(slot9, function (slot0)
		pg.PerformMgr.GetInstance():PlayGroupNoHide(slot10_1, slot0, slot6_1, slot11_1)
	end)

	if slot3 and #slot3 > 0 then
		for slot15, slot16 in ipairs(slot3) do
			local slot17_1
			slot17_1 = pg.child_event[slot16].performance

			table.insert(slot9, function (slot0)
				pg.PerformMgr.GetInstance():PlayGroupNoHide(slot17_1, slot0, slot7_1)
			end)
		end
	end

	setText(slot0_1.performName, slot11_1)
	setActive(slot0_1.performTF, true)

	slot12 = pg.PerformMgr.GetInstance()

	slot12:Show()
	seriesAsync(slot9, function ()
		setActive(slot0_1.performTF, false)

		if #slot8_1 > 0 then
			slot0_1:emit(EducateBaseUI.EDUCATE_ON_AWARD, {
				items = slot8_1
			})
		end

		pg.PerformMgr.GetInstance():Hide()
		slot0_1:showDetailPanel()
	end)
end

slot0.Hide = function(slot0)
	slot0.anim:Play("anim_educate_sitedatail_out")
end

slot0.Show = function(slot0_1, slot1)
	if not slot0_1:GetLoaded() then
		return
	end

	slot0_1.siteId = slot1
	slot0_1.config = pg.child_site[slot0_1.siteId]

	assert(slot0_1.config, "child_site不存在id:" .. slot0_1.siteId)
	setActive(slot0_1._tf, true)
	setActive(slot0_1.windowTF, false)

	slot0_1.siteQueue = {
		slot0_1.siteId
	}

	slot0_1:checkSpecEvent(slot0_1.siteId, function ()
		slot0_1:showDetailPanel()

		if slot0_1.contextData.onEnter then
			slot0_1.contextData.onEnter()
		end
	end)
	EducateTipHelper.ClearNewTip(EducateTipHelper.NEW_SITE, slot0_1.siteId)
end

slot0.onClose = function(slot0)
	if #slot0.siteQueue > 1 then
		table.remove(slot0.siteQueue, #slot0.siteQueue)
		slot0:showSiteDetailById(slot0.siteQueue[#slot0.siteQueue])
	else
		slot0:Hide()
	end
end

slot0.OnDestroy = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0
