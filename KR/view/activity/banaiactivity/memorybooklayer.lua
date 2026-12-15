local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("MemoryBookLayer", import("...base.BaseUI"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot0_0.PAGE_ONE = 1
slot0_0.PAGE_TWO = 2
slot4_0 = 12
slot5_0 = {
	{
		-503,
		83
	},
	{
		-371.4,
		72.6
	},
	{
		-464,
		-211
	},
	{
		-234.3,
		-176
	},
	{
		-74.5,
		30.1
	},
	{
		80,
		121.5
	},
	{
		80,
		25.4
	},
	{
		80,
		-89
	},
	{
		291,
		25.4
	},
	{
		483,
		-33
	},
	{
		334,
		-246
	},
	{
		483,
		-217.5
	},
	{
		-478.4,
		84.5
	},
	{
		-290,
		44.5
	},
	{
		-137,
		12.5
	},
	{
		100.5,
		92.5
	},
	{
		-364.3,
		-179.6
	},
	{
		-137,
		-176.9
	},
	{
		78,
		-176.9
	},
	{
		247,
		-242
	},
	{
		383,
		33
	},
	{
		548,
		69
	},
	{
		456,
		-184
	},
	{
		573,
		-106
	}
}

slot6_0 = function(slot0_1)
	local slot1
	slot1 = {
		Get = function (slot0)
			local slot1
			slot1 = nil

			if #slot0.list == 0 then
				slot1 = GameObject("Image")

				slot1:AddComponent(typeof(Image))
			else
				slot1 = table.remove(slot0.list, #slot0.list)
			end

			setActive(slot1, true)

			return slot1
		end,
		Return = function (slot0, slot1)
			slot0:Clear(slot1)
			setParent(slot1, slot0.root)
			table.insert(slot0.list, slot1)
		end,
		Clear = function (slot0, slot1)
			slot1:GetComponent(typeof(Image)).sprite = nil

			setActive(slot1, false)
		end,
		Dispose = function (slot0)
			_.each(slot0.list, function (slot0)
				Destroy(slot0)
			end)

			slot0.list = nil
		end
	}

	(function (slot0)
		slot0.root = slot0_1
		slot0.list = {}
	end)(slot1)

	return slot1
end

slot0_0.getUIName = function(slot0)
	return "MemoryBookUI"
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1
	slot0.targetItems = slot0.activity:getConfig("config_data")
	slot0.fetchItems = slot0.activity.data1_list
	slot0.unlockItems = slot0.activity.data2_list
	slot0.awardVO = slot0.activity:getConfig("config_client")[1]
end

slot0_0.getMemoryState = function(slot0, slot1)
	local slot2
	slot2 = table.contains(slot0.fetchItems, slot1)

	return table.contains(slot0.unlockItems, slot1) and slot3_0 or slot2 and slot2_0 or slot1_0
end

slot0_0.updateMemorys = function(slot0)
	local slot6, slot7, slot8, slot9, slot10, slot11
	slot0.memorys = {}

	for slot4, slot5 in ipairs(slot0.targetItems) do
		slot6 = slot0:getMemoryState(slot5)
		slot7 = slot4 % slot4_0
		slot8 = table.insert
		slot9 = slot0.memorys
		slot10 = {
			id = slot5
		}
		slot11 = slot7 == 0 and slot4_0
		slot10.index = slot11 or slot7
		slot10.pos = slot5_0[slot4]
		slot10.state = slot6

		slot8(slot9, slot10)
	end

	slot0:updateMemoryBook(slot0.contextData.page or 1, true)
end

slot0_0.init = function(slot0)
	local slot1
	slot0.backBtn = slot0._tf:Find("back_btn")
	slot0.page1 = slot0._tf:Find("page1")
	slot0.page2 = slot0._tf:Find("page2")
	slot1 = slot0._tf:Find("get")

	setActive(slot1, false)

	slot0.getSprite = slot1:GetComponent(typeof(Image)).sprite
	slot0.slider = slot0._tf:Find("slider"):GetComponent(typeof(Slider))
	slot0.totalTxt = slot0._tf:Find("progress"):GetComponent(typeof(Text))
	slot0.currValueTxt = slot0._tf:Find("progress/value"):GetComponent(typeof(Text))
	slot0.awardIcon = slot0._tf:Find("award_bg/icon")
	slot0.awardLabel = slot0._tf:Find("award_bg/label")
	slot0.awardLabelGot = slot0._tf:Find("award_bg/label_got")
	slot0.helpBtn = slot0._tf:Find("help")
	slot0.pool = slot6_0(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:addRingDragListenter()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.memorybook_notice.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.page1:Find("switch"), function ()
		slot0_1:updateMemoryBook(slot0_0.PAGE_TWO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.page2:Find("switch"), function ()
		slot0_1:updateMemoryBook(slot0_0.PAGE_ONE)
	end, SFX_PANEL)

	slot0_1.sprites = {}
	slot0_1.gameObjects = {}

	slot0_1:updateMemorys()
	slot0_1:updateProgress()
end

slot0_0.getStartAndEndIndex = function(slot0, slot1)
	local slot2
	slot2 = (slot1 - 1) * slot4_0 + 1

	return slot2, slot2 + slot4_0 - 1
end

slot0_0.updateMemoryBook = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8, slot7_1
	for slot6, slot7_1 in ipairs(slot0.gameObjects) do
		slot0.pool:Return(slot7_1)
	end

	slot0.gameObjects = {}
	slot3 = slot0["page" .. slot1]
	slot4, slot5 = slot0:getStartAndEndIndex(slot1)

	for slot9 = slot4, slot5 do
		slot0:updateMemoryItem(slot1, slot0.memorys[slot9])
	end

	slot6 = false

	if slot1 == slot0_0.PAGE_ONE then
		slot6 = slot0:updatePageTip(slot0_0.PAGE_TWO)
	elseif slot1 == slot0_0.PAGE_TWO then
		slot6 = slot0:updatePageTip(slot0_0.PAGE_ONE)
	end

	setActive(slot3:Find("switch/tip"), slot6)

	slot0.page = slot1
	slot0.contextData.page = slot1

	if slot2 then
		if slot1 == slot0_0.PAGE_TWO then
			slot7_1 = slot0.page2:Find("switch")
			slot0.page2.localPosition = Vector3.New(0, 0)
			slot0.page1.localPosition = Vector3.New(-1280, 0)

			setActive(slot7_1, true)
		else
			slot7_1 = slot0.page1:Find("switch")
			slot0.page2.localPosition = Vector3.New(1280, 0)
			slot0.page1.localPosition = Vector3.New(0, 0)

			setActive(slot7_1, true)
		end
	else
		local slot7_1_1
		if slot1 == slot0_0.PAGE_TWO then
			slot7_1 = slot0.page2
			slot7_1 = slot7_1:Find("switch")

			setActive(slot7_1, false)

			slot0.page2.localPosition = Vector3.New(1280, 0)
			slot0.page1.localPosition = Vector3.New(0, 0)

			LeanTween.moveX(slot0.page2, 0, 0.5)

			slot8 = LeanTween.moveX(slot0.page1, -1280, 0.5)

			slot8:setOnComplete(System.Action(function ()
				setActive(slot7_1, true)
			end))

			return
		end

		slot7_1_1 = slot0.page1
		slot7_1_1 = slot7_1_1:Find("switch")

		setActive(slot7_1_1, false)

		slot0.page2.localPosition = Vector3.New(0, 0)
		slot0.page1.localPosition = Vector3.New(-1280, 0)

		LeanTween.moveX(slot0.page2, 1280, 0.5)

		slot8 = LeanTween.moveX(slot0.page1, 0, 0.5)

		slot8:setOnComplete(System.Action(function ()
			setActive(slot7_1_1, true)
		end))
	end
end

slot0_0.addRingDragListenter = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot1 = GetOrAddComponent(slot0_1._tf, "EventTriggerListener")
	slot2_1 = 0
	slot3_1 = nil

	slot1:AddBeginDragFunc(function ()
		slot2_1 = 0
		slot3_1 = nil
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		local slot2
		slot2 = slot1.position

		if not slot3_1 then
			slot3_1 = slot2
		end

		slot2_1 = slot2.x - slot3_1.x
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		if slot2_1 < -50 then
			if slot0_1.page == slot0_0.PAGE_ONE then
				slot0_1:updateMemoryBook(slot0_0.PAGE_TWO)
			end
		elseif slot2_1 > 50 and slot0_1.page == slot0_0.PAGE_TWO then
			slot0_1:updateMemoryBook(slot0_0.PAGE_ONE)
		end
	end)
end

slot0_0.updatePageTip = function(slot0, slot1)
	local slot2, slot3
	slot2, slot3 = slot0:getStartAndEndIndex(slot1)

	return _.any(_.slice(slot0.memorys, slot2, slot4_0), function (slot0)
		return slot0.state == slot2_0
	end)
end

slot0_0.updateMemoryItem = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot2_1.state
	slot4_1 = slot0_1["page" .. slot1_1]

	slot5 = function()
		local slot0
		slot0 = slot0_1.pool:Get()

		setImageSprite(slot0, slot3_1 == slot2_0 and slot0_1.getSprite or slot0_1:GetMemorySprite(slot1_1, slot2_1.index), true)

		slot0:GetComponent(typeof(Image)).raycastTarget = slot3_1 == slot2_0

		setParent(slot0, slot4_1:Find("container"))

		tf(slot0).localPosition = Vector3(slot2_1.pos[1], slot2_1.pos[2], 0)

		table.insert(slot0_1.gameObjects, slot0)

		return slot0
	end

	if slot3_1 == slot1_0 then
		-- Nothing
	elseif slot3_1 == slot2_0 then
		onButton(slot0_1, slot5(), function ()
			slot0_1:emit(MemoryBookMediator.ON_UNLOCK, slot2_1.id, slot0_1.activity.id)
		end, SFX_PANEL)
	elseif slot3_1 == slot3_0 then
		slot5()
	end
end

slot0_0.GetMemorySprite = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1 .. "_" .. slot2

	if slot0.sprites[slot3] then
		return slot0.sprites[slot3]
	else
		slot4 = GetSpriteFromAtlas("puzzla/bg_2", slot3)
		slot0.sprites[slot3] = slot4

		return slot4
	end
end

slot0_0.updateProgress = function(slot0)
	slot1 = #slot0.targetItems
	slot2 = #slot0.unlockItems
	slot0.slider.value = slot2 / slot1
	slot0.totalTxt.text = slot1
	slot0.currValueTxt.text = slot2

	slot0:updateAward(slot2 == slot1)
end

slot0_0.updateAward = function(slot0_1, slot1_1)
	local slot2, slot3, slot4
	if not slot0_1.isInitAward then
		slot0_1.isInitAward = true
		slot3 = slot0_1.awardVO[2]

		if slot0_1.awardVO[1] == DROP_TYPE_FURNITURE then
			slot4 = Furniture.New({
				id = slot3
			})

			GetSpriteFromAtlasAsync("furniture/" .. slot4:getConfig("picture"), "", function (slot0)
				if slot0_1.exited then
					return
				end

				setImageSprite(slot0_1.awardIcon, slot0, true)
			end)
		else
			assert(false, "this award type is not deal")
		end
	end

	slot2 = slot0_1.activity.data1 == 1

	setGray(slot0_1.awardIcon, not slot1_1, false)
	setActive(slot0_1.awardLabel, slot1_1 and not slot2)
	setActive(slot0_1.awardLabelGot, slot2)

	if LeanTween.isTweening(go(slot0_1.awardLabel)) then
		LeanTween.cancel(go(slot0_1.awardLabel))
	end

	if slot1_1 and not slot2 then
		blinkAni(slot0_1.awardLabel, 0.8, nil, 0.5)
	end

	removeOnButton(slot0_1.awardIcon)

	if not slot2 then
		onButton(slot0_1, slot0_1.awardIcon, function ()
			if not slot1_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("memorybook_get_award_tip"))
			else
				slot0_1:emit(MemoryBookMediator.EVENT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.activity.id
				})
			end
		end, SFX_PANEL)
	end
end

slot0_0.willExit = function(slot0)
	slot0.pool:Dispose()

	slot0.sprites = nil
	slot0.getSprite = nil
end

return slot0_0
