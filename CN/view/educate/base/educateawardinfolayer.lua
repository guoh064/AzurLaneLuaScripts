local slot1, slot2, slot0_0, slot3_0
slot0_0 = class("EducateAwardInfoLayer", import("..base.EducateBaseUI"))
slot1 = {
	Vector2(0, 115),
	Vector2(0, 162)
}
slot2 = {
	Vector2(0, -280),
	Vector2(0, -315)
}
slot3_0 = 0.4

slot0_0.getUIName = function(slot0)
	return "EducateAwardInfoUI"
end

slot0_0.init = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.drops = slot0_1.contextData.items or {}
	slot0_1.awardWindow = slot0_1._tf:Find("award_window")
	slot0_1.anim = slot0_1.awardWindow:GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1.awardWindow:GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		if #slot0_1.showPolaroidDrops > 0 then
			setActive(slot0_1.awardWindow, false)
			setActive(slot0_1.polaroidWindow, true)

			slot0_1.polaroidIndex = 1

			slot0_1:showPolaroidAnim()
		else
			slot0_1:emit(slot0_0.ON_CLOSE)
		end
	end)

	slot0_1.tipTF = slot0_1.awardWindow:Find("tip")

	setText(slot0_1.tipTF, i18n("child_close_tip"))

	slot0_1.itemContent = slot0_1.awardWindow:Find("content/items")
	slot0_1.itemContainer = slot0_1.itemContent:Find("items_scroll/content")
	slot0_1.itemTpl = slot0_1.awardWindow:Find("item_tpl")

	setActive(slot0_1.itemTpl, false)

	slot0_1.attrContent = slot0_1.awardWindow:Find("content/attrs")
	slot0_1.attrContainer = slot0_1.attrContent:Find("attrs_scroll/content")
	slot0_1.attrTpl = slot0_1.awardWindow:Find("attr_tpl")

	setActive(slot0_1.attrTpl, false)

	slot0_1.polaroidWindow = slot0_1._tf:Find("polaroid_window")
	slot0_1.polaroidIconTF = slot0_1.polaroidWindow:Find("content/mask/icon")
	slot0_1.polaroidDescTF = slot0_1.polaroidWindow:Find("content/desc")

	setActive(slot0_1.awardWindow, false)
	setActive(slot0_1.polaroidWindow, false)
	slot0_1._tf:SetAsLastSibling()
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.awardWindow:Find("close"), function ()
		slot0_1:_close()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.polaroidWindow, function ()
		if slot0_1.playing then
			return
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("child_polaroid_get_tip"))

		if slot0_1.polaroidIndex <= #slot0_1.showPolaroidDrops then
			slot0_1:showPolaroidAnim()
		else
			slot0_1:emit(slot0_0.ON_CLOSE)
		end
	end, SFX_CANCEL)

	slot0_1.showAwardDrops = slot0_1:getAwardDrops()
	slot0_1.showAttrDrops = slot0_1:getAttrDrops()
	slot0_1.showPolaroidDrops = slot0_1:getPolaroidDrops()

	setActive(slot0_1.attrContent, #slot0_1.showAttrDrops > 0)
	slot0_1:showWindow()
end

slot0_0.showWindow = function(slot0_1)
	local slot2, slot3
	if #slot0_1.showAwardDrops > 0 then
		slot0_1.inAnimPlaying = true

		setActive(slot0_1.awardWindow, true)
		slot0_1.anim:Play(#slot0_1.showAttrDrops > 0 and "anim_educate_awardinfo_awardattr_in" or "anim_educate_awardinfo_award_in")

		slot2 = {}

		table.insert(slot2, function (slot0_2)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.33, nil)
		end)

		slot3 = math.max(#slot0_1.showAttrDrops, #slot0_1.showAwardDrops)

		for slot7_1 = 1, slot3 do
			table.insert(slot2, function (slot0_2)
				local slot2, slot3, slot1_2
				slot1_2 = slot0_1.showAwardDrops[slot7_1]

				if slot1_2 then
					slot2 = cloneTplTo(slot0_1.itemTpl, slot0_1.itemContainer)

					EducateHelper.UpdateDropShow(slot2, slot1_2)
					onButton(slot0_1, slot2, function ()
						slot0_1:emit(slot0_0.EDUCATE_ON_ITEM, {
							drop = slot1_2
						})
					end)
				end

				slot2 = slot0_1.showAttrDrops[slot7_1]

				if slot2 then
					EducateHelper.UpdateDropShowForAttr(cloneTplTo(slot0_1.attrTpl, slot0_1.attrContainer), slot2)
				end

				slot3 = slot0_1

				slot3:managedTween(LeanTween.delayedCall, function ()
					slot0_2()
				end, 0.066, nil)
			end)
		end

		seriesAsync(slot2, function ()
			local slot0
			slot0 = slot0_1

			slot0:managedTween(LeanTween.delayedCall, function ()
				slot0_1.inAnimPlaying = false
			end, 0.066, nil)
		end)
	elseif #slot0_1.showPolaroidDrops > 0 then
		setActive(slot0_1.polaroidWindow, true)

		slot0_1.polaroidIndex = 1

		slot0_1:showPolaroidAnim()
	else
		assert(nil, "不合法掉落, award/polaroid都为空, 请检查对应配置~")
	end
end

slot0_0.getAwardDrops = function(slot0)
	return EducateHelper.FilterDropByTypes(slot0.drops, {
		EducateConst.DROP_TYPE_ATTR,
		EducateConst.DROP_TYPE_RES,
		EducateConst.DROP_TYPE_ITEM,
		EducateConst.DROP_TYPE_BUFF
	})
end

slot0_0.getAttrDrops = function(slot0)
	local slot2_1
	slot2_1 = {}

	underscore.each(EducateHelper.FilterDropByTypes(slot0.drops, {
		EducateConst.DROP_TYPE_ITEM
	}), function (slot0)
		slot2_1 = table.mergeArray(slot2_1, EducateHelper.GetItemAddDrops(slot0))
	end)

	return slot2_1
end

slot0_0.getPolaroidDrops = function(slot0)
	return EducateHelper.FilterDropByTypes(slot0.drops, {
		EducateConst.DROP_TYPE_POLAROID
	})
end

slot0_0.showPolaroidAnim = function(slot0_1)
	local slot2, slot3
	slot0_1.playing = true

	setActive(slot0_1.polaroidDescTF, false)

	slot2 = pg.child_polaroid[slot0_1.showPolaroidDrops[slot0_1.polaroidIndex].id]

	LoadImageSpriteAsync("educatepolaroid/" .. slot2.pic, "", slot0_1.polaroidIconTF)
	setText(slot0_1.polaroidDescTF, slot2.title)

	slot3 = {}

	table.insert(slot3, function (slot0_2)
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			setActive(slot0_1.polaroidDescTF, true)
			slot0_2()
		end, slot3_0, nil)
	end)

	if getProxy(EducateProxy):CheckNewSecretaryTip() then
		table.insert(slot3, function (slot0)
			slot0_1:emit(slot0_0.EDUCATE_ON_UNLOCK_TIP, {
				type = EducateUnlockTipLayer.UNLOCK_NEW_SECRETARY,
				onExit = slot0
			})
		end)
	end

	seriesAsync(slot3, function ()
		slot0_1.playing = false
		slot0_1.polaroidIndex = slot0_1.polaroidIndex + 1
	end)
end

slot0_0._close = function(slot0)
	if pg.NewGuideMgr.GetInstance():IsBusy() then
		slot0:emit(slot0_0.ON_CLOSE)

		return
	end

	if slot0.inAnimPlaying or slot0.isCloseAnim then
		return
	end

	slot0.anim:Play("anim_educate_awardinfo_award_out")

	slot0.isCloseAnim = true
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.contextData.removeFunc then
		slot0.contextData.removeFunc()

		slot0.contextData.removeFunc = nil
	end
end

return slot0_0
