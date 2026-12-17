slot0 = class("EducatePolaroidLayer", import(".EducateCollectLayerTemplate"))

slot0.getUIName = function(slot0)
	return "EducatePolaroidUI"
end

slot0.initConfig = function(slot0)
	slot0.config = pg.child_polaroid
end

slot0.initGroups = function(slot0)
	slot0.groupIds = {}
	slot0.group2polaroidIds = {}

	for slot4, slot5 in pairs(pg.child_polaroid.get_id_list_by_group) do
		table.insert(slot0.groupIds, slot4)

		slot0.group2polaroidIds[slot4] = slot5
	end

	table.sort(slot0.groupIds)
end

slot0.initUnlockAttr = function(slot0_1)
	local slot1
	slot0_1.unlockAttrs = {}
	slot1 = getProxy(EducateProxy)
	slot0_1.endings = slot1:GetAllEndings()

	underscore.each(slot0_1.endings, function (slot0)
		local slot1
		slot1 = pg.child_ending[slot0].polaroid_condition

		if slot1 ~= 0 and not table.contains(slot0_1.unlockAttrs, slot1) then
			table.insert(slot0_1.unlockAttrs, slot1)
		end
	end)
end

slot0.didEnter = function(slot0_1)
	local slot1
	slot0_1:initGroups()
	slot0_1:initShowList()
	onButton(slot0_1, slot0_1.performTF, function ()
		setActive(slot0_1.performTF, false)
	end, SFX_PANEL)

	slot0_1.pages = math.ceil(#slot0_1.groupIds / slot0_1.onePageCnt)

	EducateTipHelper.ClearNewTip(EducateTipHelper.NEW_POLAROID)

	slot1 = slot0_1.performTF:Find("bg/lock/unlock_btn/Text")

	slot1:GetComponent("RichText"):AddSprite("gold", slot0_1._tf:Find("res/gold"):GetComponent(typeof(Image)).sprite)
	setText(slot1, i18n("child_could_buy"))
	setText(slot0_1.windowTF:Find("tip"), i18n("child_buy_polaroid_tip"))

	slot0_1.basePrice = pg.gameset.child_polaroid_basic_price.key_value
	slot0_1.addPrice = pg.gameset.child_polaroid_add_price.key_value
	slot0_1.maxPrice = pg.gameset.child_polaroid_max_price.key_value

	slot0_1:Flush()
end

slot0.initShowList = function(slot0_1)
	local slot1, slot3
	slot0_1.showIds = {}
	slot0_1.selectedIndex = 1
	slot1 = slot0_1.performTF
	slot0_1.groupsTF = slot1:Find("bg/groups")
	slot3 = slot0_1.groupsTF
	slot0_1.showList = UIItemList.New(slot0_1.groupsTF, slot3:Find("tpl"))
	slot1 = slot0_1.showList

	slot1:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.showIds[slot1_2 + 1]
			slot4_2 = slot0_1:IsUnlock(slot3_2)

			setText(slot2:Find("unlock/unselected/Text"), slot3_2)
			setText(slot2:Find("unlock/selected/Text"), slot3_2)
			setActive(slot2:Find("lock"), not slot4_2)
			setActive(slot2:Find("unlock"), slot4_2)
			setActive(slot2:Find("unlock/selected"), slot0_1.selectedIndex == slot1_2 + 1)
			setActive(slot2:Find("unlock/unselected"), slot0_1.selectedIndex ~= slot1_2 + 1)
			onButton(slot0_1, slot2, function (slot0)
				slot0_1.selectedIndex = slot1_2 + 1

				slot0_1:updatePerform(slot3_2, slot4_2)
				slot0_1.showList:align(#slot0_1.showIds)

				if not slot4_2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("child_polaroid_lock_tip"))
				end
			end)
		end
	end)
end

slot0.IsUnlock = function(slot0, slot1)
	local slot2
	if slot0.polaroidData[slot1] then
		return true
	end

	if #slot0.endings > 0 then
		slot2 = slot0.config[slot1].stage

		if slot2[1] == 2 or slot2[1] == 3 then
			return true
		elseif slot2[1] == 4 then
			return table.contains(slot0.unlockAttrs, slot0.config[slot1].xingge[1])
		end
	end

	return false
end

slot0.SetData = function(slot0)
	slot1 = getProxy(EducateProxy)
	slot0.polaroidData = slot1:GetPolaroidData()
	slot0.gameCnt = slot1:GetGameCnt()
	slot0.bugCnt = slot1:GetPolaroidBuyCnt()

	slot0:initUnlockAttr()
end

slot0.Flush = function(slot0)
	slot0:SetData()

	slot1, slot2 = getProxy(EducateProxy):GetPolaroidGroupCnt()

	setText(slot0.curCntTF, slot1)
	setText(slot0.allCntTF, "/" .. slot2)
	slot0:updatePage()

	if isActive(slot0.performTF) then
		slot3 = slot0.showIds[slot0.selectedIndex]

		slot0:updatePerform(slot3, slot0:IsUnlock(slot3))
		slot0.showList:align(#slot0.showIds)
	end
end

slot0.updatePage = function(slot0)
	local slot6, slot7
	setActive(slot0.nextBtn, slot0.pages ~= 1 and slot0.curPageIndex < slot0.pages)
	setActive(slot0.lastBtn, slot0.pages ~= 1 and slot0.curPageIndex > 1)
	setText(slot0.paginationTF, slot0.curPageIndex .. "/" .. slot0.pages)

	slot1 = (slot0.curPageIndex - 1) * slot0.onePageCnt

	for slot5 = 1, slot0.onePageCnt do
		slot6 = slot0.pageTF:Find("frame_" .. slot5)
		slot7 = slot0.groupIds[slot1 + slot5]

		if slot7 then
			setActive(slot6, true)
			slot0:updateItem(slot7, slot6)
		else
			setActive(slot6, false)
		end
	end
end

slot0.updateItem = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot3_1, slot4_1
	slot3_1 = slot0_1.group2polaroidIds[slot1]

	table.sort(slot3_1, CompareFuncs({
		function (slot0)
			return slot0_1.polaroidData[slot0] and 0 or 1
		end,
		function (slot0)
			return slot0_1.polaroidData[slot0] and slot0_1.polaroidData[slot0]:GetTimeWeight() or 1
		end,
		function (slot0)
			return slot0
		end
	}))

	slot4_1 = slot0_1.config[slot3_1[1]]
	slot5 = slot0_1.polaroidData[slot3_1[1]]

	setActive(slot2:Find("lock"), not slot5)
	setActive(slot2:Find("unlock"), slot5)

	if slot5 then
		slot6 = slot0_1.polaroidData[slot3_1[1]]

		LoadImageSpriteAsync("educatepolaroid/" .. slot4_1.pic, "", slot2:Find("unlock/mask/Image"))
		setText(slot2:Find("unlock/name"), slot4_1.title)
		onButton(slot0_1, slot2, function ()
			slot0_1:showPerformWindow(slot3_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot2)
		setText(slot2:Find("lock/desc/Text"), slot4_1.condition)

		slot6 = slot2:Find("lock/unlock_btn")

		setActive(slot6, slot0_1.gameCnt > 1)
		onButton(slot0_1, slot6, function ()
			slot0_1:OnClickBuyBtn(slot4_1)
		end, SFX_PANEL)
	end
end

slot0.showPerformWindow = function(slot0, slot1, slot2)
	slot0.showIds = slot1

	slot0.showList:align(#slot0.showIds)
	triggerButton(slot0.groupsTF:GetChild(0))
	setActive(slot0.performTF, true)
end

slot0.updatePerform = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.config[slot1]

	LoadImageSpriteAsync("educatepolaroid/" .. slot3_1.pic, "", slot0_1.performTF:Find("bg/icon/Image"))
	setActive(slot0_1.performTF:Find("bg/icon/lock"), not slot2)
	setText(slot0_1.performTF:Find("bg/Text"), slot2 and slot3_1.title or "")
	setActive(slot0_1.performTF:Find("bg/lock"), not slot2)

	if not slot2 then
		setText(slot0_1.performTF:Find("bg/lock/desc/Text"), slot3_1.condition)

		slot4 = slot0_1.performTF:Find("bg/lock/unlock_btn")

		setActive(slot4, slot0_1.gameCnt > 1)
		onButton(slot0_1, slot4, function ()
			slot0_1:OnClickBuyBtn(slot3_1)
		end, SFX_PANEL)
	end
end

slot0.OnClickBuyBtn = function(slot0_1, slot1_1)
	local slot3_1
	slot3_1 = math.min(slot0_1.maxPrice, slot0_1.basePrice + slot0_1.bugCnt * slot0_1.addPrice)

	slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
		content = i18n("child_polaroid_buy", slot3_1, slot1_1.title),
		onYes = function ()
			slot0_1:emit(EducateCollectMediatorTemplate.UNLOCK, {
				type = EducateBuyCollectCommand.TYPE.POLAROID,
				id = slot1_1.id,
				cost = slot3_1
			})
		end
	})
end

slot0.playAnimChange = function(slot0)
	slot0.anim:Stop()
	slot0.anim:Play("anim_educate_Polaroid_change")
end

slot0.playAnimClose = function(slot0)
	slot0.anim:Play("anim_educate_Polaroid_out")
end

return slot0
