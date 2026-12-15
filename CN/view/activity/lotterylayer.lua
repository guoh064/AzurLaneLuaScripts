local slot0_0, slot1_0, slot2_0
slot0_0 = class("LotteryLayer", import("..base.BaseUI"))
slot1_0 = pg.activity_random_award_template
slot2_0 = true

slot0_0.getUIName = function(slot0)
	if slot2_0 then
		return "LotteryForCHTUI"
	else
		return "LotteryUI"
	end
end

slot0_0.setPlayerVO = function(slot0, slot1)
	slot0.playerVO = slot1

	slot0:updateResource()
end

slot0_0.updateResource = function(slot0)
	slot0.resCount = slot0.playerVO[id2res(slot0.resId)]

	setText(slot0.resource:Find("Text"), slot0.resCount)
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activityVO = slot1
	slot0.resId = slot0.activityVO:getConfig("config_client").resId
	slot0.awardInfos = slot1:getAwardInfos()

	slot0:initActivityPools()
end

slot0_0.initActivityPools = function(slot0)
	local slot3, slot9, slot1_1
	slot0.activityPools = {}
	slot1_1 = slot0.activityVO
	slot1_1 = slot1_1:getConfig("config_data")
	slot3 = nil

	for slot7, slot8 in ipairs(_.select(slot1_0.all, function (slot0)
		return table.contains(slot1_1, slot0)
	end)) do
		slot9 = ActivityItemPool.New({
			id = slot8,
			awards = slot0.awardInfos[slot8],
			prevId = slot3,
			index = slot7
		})
		slot3 = slot8
		slot0.activityPools[slot9.id] = slot9
	end

	slot0.activityPool = slot0.activityPools[slot0.activityVO.data1 or slot1_1[1]]
end

slot0_0.init = function(slot0)
	slot0.lotteryPoolContainer = slot0._tf:Find("left_panel/pool_list/content")
	slot0.attrs = slot0._tf:Find("left_panel/pool_list/arrs")
	slot0.mainItenContainer = slot0._tf:Find("right_panel/main_item_list/content")
	slot0.mainItenTpl = slot0.mainItenContainer:Find("equipmenttpl")
	slot0.resource = slot0._tf:Find("left_panel/resource")
	slot0.launchOneBtn = slot0._tf:Find("left_panel/launch_one_btn")
	slot0.launchOneBtnTxt = slot0.launchOneBtn:Find("res/Text"):GetComponent(typeof(Text))
	slot0.launchTenBtn = slot0._tf:Find("left_panel/launch_ten_btn")
	slot0.launchTenBtnTxt = slot0.launchTenBtn:Find("res/Text"):GetComponent(typeof(Text))
	slot0.launchMaxBtn = slot0._tf:Find("left_panel/launch_max_btn")
	slot0.launchMaxBtnTxt = slot0.launchMaxBtn:Find("res/Text"):GetComponent(typeof(Text))
	slot0.awardsCounttxt = slot0._tf:Find("right_panel/count_container/Text"):GetComponent(typeof(Text))
	slot0.bgTF = slot0._tf:Find("right_panel"):GetComponent(typeof(Image))
	slot0.descBtn = slot0._tf:Find("right_panel/desc_btn")
	slot0.bonusWindow = slot0._tf:Find("Msgbox")

	setActive(slot0.bonusWindow, false)

	slot0.topPanel = slot0._tf:Find("top")
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot5, slot6, slot7, slot9, slot2_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/back_btn"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)

	slot2_1 = {
		1,
		10,
		"max"
	}

	for slot6_1, slot7 in ipairs({
		slot0_1.launchOneBtn,
		slot0_1.launchTenBtn,
		slot0_1.launchMaxBtn
	}) do
		slot9 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot0_1.resId
		})

		GetImageSpriteFromAtlasAsync(slot9:getIcon(), "", slot7:Find("res/icon"), true)
		onButton(slot0_1, slot7, function ()
			local slot3, slot0_2, slot1_2, slot2_2
			if not slot0_1.activityPool then
				return
			end

			if slot0_1.activityPool ~= slot0_1.showActivityPool then
				pg.TipsMgr.GetInstance():ShowTips(i18n("amercian_notice_5"))

				return
			end

			slot0_2 = slot0_1.activityPool:getleftItemCount()

			if slot0_2 == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("activity_pool_awards_empty"))

				return
			end

			slot1_2 = slot0_1.activityPool:getComsume()
			slot0_2 = (slot2_1[slot6_1] ~= "max" or math.min(slot0_2, math.max(math.floor(slot0_1.resCount / slot1_2.count), 1))) and math.min(slot0_2, slot2_1[slot6_1])

			if not slot0_1.activityPool:enoughResForUsage(slot0_2) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return
			end

			slot2_2 = function()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("amercian_notice_1", slot0_2 * slot1_2.count, slot0_2),
					onYes = function ()
						slot0_1:emit(LotteryMediator.ON_LAUNCH, slot0_1.activityVO.id, slot0_1.activityPool.id, slot0_2, slot2_1[slot6_1] == "max")
					end
				})
			end

			if slot0_1.playerVO:OilMax(1) or slot0_1.playerVO:GoldMax(1) then
				slot3 = pg.MsgboxMgr.GetInstance()

				slot3:ShowMsgBox({
					content = i18n("amercian_notice_6"),
					onYes = function ()
						slot2_2()
					end
				})
			else
				slot2_2()
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.descBtn, function ()
		local slot0, slot1
		if not slot0_1.showActivityPool then
			return
		end

		slot0, slot1 = slot0_1.showActivityPool:getItems()

		slot0_1:showBonus(slot0, slot1)
	end, SFX_PANEL)

	slot5 = slot0_1.bonusWindow

	onButton(slot0_1, slot5:Find("window/top/btnBack"), function ()
		setActive(slot0_1.bonusWindow, false)
	end)

	slot5 = slot0_1.bonusWindow

	onButton(slot0_1, slot5:Find("window/button"), function ()
		setActive(slot0_1.bonusWindow, false)
	end)

	slot6 = function()
		setActive(slot0_1.bonusWindow, false)
	end

	onButton(slot0_1, slot0_1.bonusWindow, slot6)

	slot0_1.bgs = {}
	slot0_1.attrTFs = {}

	for slot6 = 1, table.getCount(slot0_1.activityPools) do
		slot7 = slot0_1.attrs:Find("arr_" .. slot6)

		if not IsNil(slot7) then
			table.insert(slot0_1.attrTFs, slot7)
		end
	end

	slot0_1:updateResource()
	slot0_1:initPoolTFs()
	slot0_1:updateActivityPoolState()
	triggerToggle(slot0_1.activityPoolTFs[slot0_1.activityPool.id], true)
end

slot0_0.onActivityUpdated = function(slot0, slot1)
	slot0:setActivity(slot1)
	slot0:updateActivityPoolState()
	slot0:switchToPool(slot1.data1)
end

slot0_0.initPoolTFs = function(slot0_1)
	local slot6
	slot0_1.activityPoolTFs = {}

	for slot4, slot5_1 in pairs(slot0_1.activityPools) do
		slot6 = slot0_1.lotteryPoolContainer
		slot6 = slot6:GetChild(slot5_1.index - 1)
		slot0_1.activityPoolTFs[slot5_1.id] = slot6

		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				if not slot5_1.prevId or slot0_1.activityPools[slot5_1.prevId]:canOpenNext() then
					slot0_1:emit(LotteryMediator.ON_SWITCH, slot0_1.activityVO.id, slot5_1.id)
				else
					slot0_1:switchToPool(slot5_1.id)
				end
			end
		end)
	end
end

slot0_0.updateActivityPoolState = function(slot0)
	local slot6, slot7
	for slot4, slot5 in pairs(slot0.activityPools) do
		slot6 = slot0.activityPoolTFs[slot4]
		slot7 = not slot5.prevId or slot0.activityPools[slot5.prevId]:canOpenNext()

		setActive(slot6:Find("bg/unlock"), slot7)
		setActive(slot6:Find("bg/lock"), not slot7)
		setActive(slot6:Find("selected/unlock"), slot7)
		setActive(slot6:Find("selected/lock"), not slot7)

		if slot2_0 then
			setActive(slot6:Find("icon"), slot7)
			setActive(slot6:Find("icon_g"), not slot7)
		end

		setActive(slot6:Find("finish"), slot5:getleftItemCount() == 0)

		if slot0.attrTFs[slot5.index - 1] then
			triggerToggle(slot0.attrTFs[slot5.index - 1], slot7)
		end
	end
end

slot0_0.switchToPool = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot0.activityPools[slot1]
	slot3 = slot0.activityPoolTFs[slot1]

	slot0:updateMainItems(slot2)
	slot0:updateAwardsFetchedCount(slot2)

	if not slot0.bgs[slot1] then
		slot4 = (not slot2_0 or LoadSprite("lotterybg/cht_" .. slot2.index)) and LoadSprite("lotterybg/kr_re_" .. slot2.index)
		slot0.bgs[slot1] = slot4
	end

	slot0.bgTF.sprite = slot4
	slot5 = slot2:getComsume()
	slot6 = math.min(slot2:getleftItemCount(), 10)
	slot7 = math.min(slot2:getleftItemCount(), math.max(math.floor(slot0.resCount / slot5.count), 1))
	slot0.launchOneBtnTxt.text = slot5.count
	slot0.launchTenBtnTxt.text = slot5.count * slot6
	slot0.launchMaxBtnTxt.text = slot5.count * slot7
	slot0.showActivityPool = slot0.activityPools[slot2.id]
end

slot0_0.updateAwardsFetchedCount = function(slot0, slot1)
	local slot3
	if slot0.awardsCounttxt then
		slot2 = slot1:getFetchCount()
		slot3 = slot1:getItemCount()
		slot0.awardsCounttxt.text = setColorStr(slot3 - slot2, slot2 < slot3 and COLOR_GREEN or COLOR_RED) .. "/" .. slot3
	end
end

slot0_0.updateMainItems = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot9
	slot2 = slot1:getMainItems()
	slot3 = slot0_1.mainItenContainer.childCount

	for slot7 = slot3, #slot2 do
		cloneTplTo(slot0_1.mainItenTpl, slot0_1.mainItenContainer)
	end

	slot3 = slot0_1.mainItenContainer.childCount

	for slot7 = 1, slot3 do
		slot8 = slot0_1.mainItenContainer:GetChild(slot7 - 1)
		slot9 = slot7 <= #slot2

		setActive(slot8, slot9)

		if slot9 then
			local slot10_1
			slot10_1 = slot2[slot7]

			updateDrop(slot8, slot10_1)
			setActive(slot8:Find("mask"), slot10_1.surplus <= 0)
			setText(slot8:Find("icon_bg/surplus"), "X" .. (slot10_1.surplus or ""))
			onButton(slot0_1, slot8, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot10_1)
			end, SFX_PANEL)
		end
	end
end

slot0_0.showBonus = function(slot0_1, slot1, slot2)
	setActive(slot0_1.bonusWindow, true)

	slot0_1.awardMain = slot1
	slot0_1.awardNormal = slot2
	slot0_1.trDropTpl = slot0_1._tf:Find("Msgbox/window/items/scrollview/item")
	slot0_1.trDrops = slot0_1._tf:Find("Msgbox/window/items/scrollview/list/list_main")
	slot0_1.dropList = UIItemList.New(slot0_1.trDrops, slot0_1.trDropTpl)

	slot0_1.dropList:make(function (slot0, slot1, slot2)
		slot0_1:updateDrop(slot0, slot1, slot2, slot0_1.awardMain)
	end)
	slot0_1.dropList:align(#slot0_1.awardMain)

	slot0_1.trDropsN = slot0_1._tf:Find("Msgbox/window/items/scrollview/list/list_normal")
	slot0_1.dropListN = UIItemList.New(slot0_1.trDropsN, slot0_1.trDropTpl)

	slot0_1.dropListN:make(function (slot0, slot1, slot2)
		slot0_1:updateDrop(slot0, slot1, slot2, slot0_1.awardNormal)
	end)
	slot0_1.dropListN:align(#slot0_1.awardNormal)
end

slot0_0.updateDrop = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	if slot1 == UIItemList.EventUpdate then
		slot5 = slot4[slot2 + 1]

		updateDrop(slot3, slot5)
		setText(slot3:Find("count"), slot5.surplus .. "/" .. slot5.total)
		setActive(slot3:Find("mask"), slot5.surplus <= 0)
		setScrollText(findTF(slot3, "name_mask/name"), slot5.name or slot5:getConfig("name"))
	end
end

slot0_0.willExit = function(slot0)
	slot0.bgs = nil
end

return slot0_0
