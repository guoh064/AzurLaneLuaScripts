local slot0_0, slot1_0, slot2_0
slot0_0 = class("EducateBagLayer", import(".base.EducateBaseUI"))
slot1_0 = "FFFFFF"
slot2_0 = "939495"

slot0_0.getUIName = function(slot0)
	return "EducateBagUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.itemVOs = getProxy(EducateProxy):GetItemList()
end

slot0_0.findUI = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")

	setText(slot0_1.windowTF:Find("title/Text"), i18n("child_btn_bag"))

	slot0_1.closeBtn = slot0_1.windowTF:Find("close_btn")
	slot0_1.togglesTF = slot0_1.windowTF:Find("toggles")
	slot0_1.itemView = slot0_1.windowTF:Find("item_scrollview")
	slot0_1.emptyTF = slot0_1.windowTF:Find("empty")

	setText(slot0_1.emptyTF:Find("Text"), i18n("child_bag_empty_tip"))
end

slot0_0.addListener = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("anim_root/bg"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:_close()
	end, SFX_PANEL)
	eachChild(slot0_1.togglesTF, function (slot0_2)
		setText(slot0_2:Find("Text"), i18n("child_item_type" .. slot0_2.name))
		onToggle(slot0_1, slot0_2, function (slot0)
			local slot1
			slot1 = slot0 and slot1_0
			slot1 = slot1 or slot2_0

			setImageColor(slot0_2:Find("icon"), Color.NewHex(slot1))
			setTextColor(slot0_2:Find("Text"), Color.NewHex(slot1))

			if slot0 then
				slot0_1.anim:Play("anim_educate_bag_change")
				slot0_1:updateItems(tonumber(slot0_2.name))
			end
		end)
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 1
	})
	slot0:initItems()
	triggerToggle(slot0.togglesTF:Find("0"), true)
end

slot0_0.initItems = function(slot0_1)
	local slot1
	slot1 = slot0_1.itemView
	slot0_1.itemRect = slot1:GetComponent("LScrollRect")

	slot0_1.itemRect.onInitItem = function(slot0)
		slot0_1:initItem(slot0)
	end

	slot0_1.itemRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateItem(slot0, slot1)
	end

	slot0_1.itemRect.onReturnItem = function(slot0, slot1)
		slot0_1:returnItem(slot0, slot1)
	end
end

slot0_0.updateItems = function(slot0, slot1_1)
	slot0.showVOs = {}
	slot0.showVOs = underscore.select(slot0.itemVOs, function (slot0)
		return slot0:IsShow() and (slot1_1 == 0 or slot0:GetType() == slot1_1)
	end)

	table.sort(slot0.showVOs, CompareFuncs({
		function (slot0)
			return slot0:CanUse() and 1 or 0
		end,
		function (slot0)
			return -slot0:GetRarity()
		end,
		function (slot0)
			return -slot0.count
		end,
		function (slot0)
			return -slot0.id
		end
	}))
	slot0.itemRect:SetTotalCount(#slot0.showVOs, -1)
	setActive(slot0.emptyTF, #slot0.showVOs <= 0)
end

slot0_0.initItem = function(slot0, slot1)
end

slot0_0.updateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0_1.showVOs[slot1 + 1]
	slot4_1 = slot3:GetShowInfo()

	EducateHelper.UpdateDropShow(slot2, slot4_1)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(slot0_0.EDUCATE_ON_ITEM, {
			drop = slot4_1
		})
	end, SFX_PANEL)
end

slot0_0.returnItem = function(slot0, slot1, slot2)
	removeOnButton(slot2)
end

slot0_0._close = function(slot0)
	slot0.anim:Play("anim_educate_bag_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
