slot0 = class("EducateArchivePanel", import("...base.BaseSubView"))
slot1 = 0.005

slot0.getUIName = function(slot0)
	return "EducateArchivePanel"
end

slot0.OnInit = function(slot0_1)
	slot0_1.config = pg.child_attr
	slot0_1.foldPanelTF = slot0_1._tf:Find("fold_panel")
	slot0_1.showBtn = slot0_1.foldPanelTF:Find("show_btn")
	slot0_1.showPanelTF = slot0_1._tf:Find("show_panel")
	slot0_1.showAnim = slot0_1.showPanelTF:GetComponent(typeof(Animation))
	slot0_1.showAnimEvent = slot0_1.showPanelTF:GetComponent(typeof(DftAniEvent))

	slot0_1.showAnimEvent:SetEndEvent(function ()
		setActive(slot0_1.showPanelTF, false)
	end)

	slot0_1.blurBg = slot0_1.showPanelTF:Find("panel")
	slot0_1.foldBtn = slot0_1.showPanelTF:Find("fold_btn")
	slot0_1.pageSnap = slot0_1.showPanelTF:Find("panel/event"):GetComponent("HScrollSnap")

	slot0_1.pageSnap:Init()

	slot0_1.page1 = slot0_1.showPanelTF:Find("panel/event/content/page1")

	setText(slot0_1.page1:Find("title/name_title/name"), i18n("child_archive_name"))
	setText(slot0_1.page1:Find("attr_title/Text"), i18n("child_attr_name1"))
	setText(slot0_1.page1:Find("buff_title/Text"), i18n("child_buff_name"))

	slot0_1.avatarImageTF = slot0_1.page1:Find("title/avatar")
	slot0_1.attrsList1 = UIItemList.New(slot0_1.page1:Find("attrs/content"), slot0_1.page1:Find("attrs/tpl"))
	slot0_1.gradientBgTF = slot0_1.page1:Find("attrs/bg_gradient")
	slot0_1.buffContentTF = slot0_1.page1:Find("buff/content")
	slot0_1.buffItemList = UIItemList.New(slot0_1.page1:Find("buff/content/content"), slot0_1.page1:Find("buff/tpl"))
	slot0_1.buffLockTF = slot0_1.page1:Find("buff/lock")
	slot0_1.page2 = slot0_1.showPanelTF:Find("panel/event/content/page2")

	setText(slot0_1.page2:Find("attr_title/Text"), i18n("child_attr_name2"))

	slot0_1.attr3UnlockTF = slot0_1.page2:Find("attrs/unlock")
	slot0_1.attr3LockTF = slot0_1.page2:Find("attrs/lock")
	slot0_1.attrsList2 = UIItemList.New(slot0_1.attr3UnlockTF:Find("content"), slot0_1.attr3UnlockTF:Find("tpl"))
	slot0_1.attr2UnlockTF = slot0_1.page2:Find("nature/unlock")
	slot0_1.attr2LockTF = slot0_1.page2:Find("nature/lock")
	slot0_1.natureContent = slot0_1.attr2UnlockTF:Find("content")
	slot0_1.avatarTF = slot0_1.page2:Find("avatar")

	slot0_1:addListener()
	slot0_1:initAttrsPanel()
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = -1,
		pbList = {
			slot0_1.blurBg
		}
	})
	setActive(slot0_1.foldPanelTF, true)
	setActive(slot0_1.showPanelTF, false)

	if slot0_1.contextData and slot0_1.contextData.isShow then
		if slot0_1.contextData.isMainEnter then
			onDelayTick(function ()
				slot0_1:showPanel()
			end, 0.396)
		else
			slot0_1:showPanel()
		end
	end
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.showBtn, function ()
		slot0_1:showPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.foldBtn, function ()
		slot0_1:hidePanel()
	end, SFX_PANEL)
end

slot0.showPanel = function(slot0)
	setActive(slot0.foldPanelTF, false)
	setActive(slot0.showPanelTF, true)
end

slot0.hidePanel = function(slot0)
	setActive(slot0.foldPanelTF, true)
	slot0.showAnim:Play("anim_educate_archive_show_out")
end

slot0.initAttrsPanel = function(slot0_1)
	slot0_1.attrsList1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateAttr1Item(slot1, slot2)
		end
	end)
	slot0_1.buffItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateBuffItem(slot1, slot2)
		end
	end)
	slot0_1.attrsList2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateAttr2Item(slot1, slot2)
		end
	end)
	slot0_1:Flush()
end

slot0.updateAttr1Item = function(slot0, slot1, slot2)
	slot4 = slot0.char:GetAttrGroupByType(EducateChar.ATTR_TYPE_MAJOR)[slot1 + 1][1]

	GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot4, slot2:Find("icon_bg/icon"), true)
	setScrollText(slot2:Find("name_mask/name"), slot0.config[slot4].name)

	slot6, slot7 = slot0.char:GetAttrInfo(slot4)

	setText(slot2:Find("grade/Text"), slot6)
	setText(slot2:Find("value"), slot7)
	setImageColor(slot0.gradientBgTF:GetChild(slot1), Color.NewHex(EducateConst.GRADE_2_COLOR[slot6][1]))
	setImageColor(slot2:Find("grade"), Color.NewHex(EducateConst.GRADE_2_COLOR[slot6][2]))
end

slot0.updateBuffItem = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.buffList[slot1 + 1]

	LoadImageSpriteAsync("educateprops/" .. slot3_1:getConfig("icon"), "", slot2:Find("icon"))
	setText(slot2:Find("time/Text"), slot3_1:GetReaminWeek() .. i18n("word_week"))
	onButton(slot0_1, slot2, function ()
		slot0_1:showBuffBox(slot3_1.id)
	end, SFX_PANEL)
end

slot0.showBuffBox = function(slot0, slot1)
	slot0:emit(EducateBaseUI.EDUCATE_ON_ITEM, {
		drop = {
			number = 1,
			type = EducateConst.DROP_TYPE_BUFF,
			id = slot1
		}
	})
end

slot0.updateAttr2Item = function(slot0, slot1, slot2)
	slot4 = slot0.char:GetAttrGroupByType(EducateChar.ATTR_TYPE_MINOR)[slot1 + 1][1]

	GetImageSpriteFromAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot4, slot2:Find("icon"), true)
	setText(slot2:Find("name"), slot0.config[slot4].name)
	setText(slot2:Find("value"), slot0.char:GetAttrById(slot4))
end

slot0.updateNature = function(slot0)
	slot4 = EducateChar.ATTR_TYPE_PERSONALITY

	for slot4, slot5 in ipairs(slot0.char:GetAttrGroupByType(slot4)) do
		slot6 = slot0.natureContent:GetChild(slot4 - 1)
		slot6.name = slot5[1]

		setScrollText(slot6:Find("Text"), slot0.config[slot5[1]].name .. " " .. slot5[2])
	end
end

slot0.Flush = function(slot0)
	if not slot0:GetLoaded() then
		return
	end

	slot0.educateProxy = getProxy(EducateProxy)
	slot0.char = slot0.educateProxy:GetCharData()

	slot0.attrsList1:align(#slot0.char:GetAttrGroupByType(EducateChar.ATTR_TYPE_MAJOR))

	slot0.buffList = slot0.educateProxy:GetBuffList()

	slot0.buffItemList:align(#slot0.buffList)
	slot0.attrsList2:align(#slot0.char:GetAttrGroupByType(EducateChar.ATTR_TYPE_MINOR))

	slot1 = slot0.char:GetPaintingName()

	setImageSprite(slot0.avatarImageTF, LoadSprite("educateavatar/" .. slot1), true)
	slot0:updateNature()
	setImageSprite(slot0.avatarTF:Find("mask/Image"), LoadSprite("squareicon/" .. slot1), true)
	setText(slot0.page1:Find("title/name/Text"), slot0.char:GetName())

	slot2 = EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_BUFF)

	setActive(slot0.buffContentTF, slot2)
	setActive(slot0.buffLockTF, not slot2)

	slot3 = EducateHelper.IsShowNature()

	setActive(slot0.attr2UnlockTF, slot3)
	setActive(slot0.attr2LockTF, not slot3)

	slot4 = EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_ATTR_3)

	setActive(slot0.attr3UnlockTF, slot4)
	setActive(slot0.attr3LockTF, not slot4)

	slot5 = slot4

	setActive(slot0.showPanelTF:Find("pagination"), slot5)
	setActive(slot0.page2, slot5)

	slot0.pageSnap.enabled = slot5
end

slot0.OnDestroy = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0
