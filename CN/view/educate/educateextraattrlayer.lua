local slot0_0
slot0_0 = class("EducateExtraAttrLayer", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateExtraAttrUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.char = getProxy(EducateProxy):GetCharData()
	slot0.attrList = slot0.char:GetAttrIdsByType(EducateChar.ATTR_TYPE_PERSONALITY)
	slot0.selectedIndex = 0
end

slot0_0.findUI = function(slot0)
	slot0.windowTF = slot0._tf:Find("window")
	slot0.attrUIList = UIItemList.New(slot0.windowTF:Find("content"), slot0.windowTF:Find("content/tpl"))
	slot0.avatarTF = slot0.windowTF:Find("avatar")
	slot0.curPersonalText = slot0.avatarTF:Find("Text")
	slot0.sureBtn = slot0.windowTF:Find("sure_btn")
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		if slot0_1.selectedIndex == 0 then
			return
		end

		slot0_1:emit(slot0_0.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_extraAttr_sure_tip"),
			onYes = function ()
				slot0_1:emit(EducateExtraAttrMediator.ON_ATTR_ADD, {
					id = slot0_1.attrList[slot0_1.selectedIndex]
				})
				slot0_1:emit(slot0_0.ON_CLOSE)
			end
		})
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})
	slot0_1.attrUIList:make(function (slot0, slot1_2, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			slot3 = pg.child_attr[slot0_1.attrList[slot1_2 + 1]]

			LoadImageSpriteAsync("educateprops/" .. slot3.icon, "", slot2:Find("icon"), true)
			setText(slot2:Find("name"), slot3.name)
			onButton(slot0_1, slot2, function ()
				if slot0_1.selectedIndex == slot1_2 + 1 then
					return
				end

				slot0_1.selectedIndex = slot1_2 + 1

				slot0_1:updateView()
			end, SFX_PANEL)
		elseif slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("selected"), slot0_1.selectedIndex == slot1_2 + 1)
		end
	end)
	slot0_1:updateView()
end

slot0_0.updateView = function(slot0)
	slot0.attrUIList:align(#slot0.attrList)

	slot1 = slot0.char:GetPaintingName()

	setText(slot0.curPersonalText, "当前主导个性：" .. pg.child_attr[slot0.char:GetPersonalityId()].name)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
