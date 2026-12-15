local slot0, slot1_0
slot0 = class("CommanderBuildPoolPanel", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "CommanderBuildPoolUI"
end

slot1_0 = 10

slot0.OnLoaded = function(slot0)
	slot0.buildPoolList = UIItemList.New(slot0._tf:Find("frame/bg/content/list"), slot0._tf:Find("frame/bg/content/list/1"))
	slot1 = slot0._tf:Find("frame/bg/content/queue/list1/pos")
	slot0.posListTop = UIItemList.New(slot0._tf:Find("frame/bg/content/queue/list1"), slot1)
	slot0.posListBottom = UIItemList.New(slot0._tf:Find("frame/bg/content/queue/list2"), slot1)
	slot0.autoBtn = slot0._tf:Find("frame/bg/auto_btn")
	slot0.startBtn = slot0._tf:Find("frame/bg/start_btn")
	slot2 = slot0._tf:Find("statistics/Text")
	slot0.selectedTxt = slot2:GetComponent(typeof(Text))
	slot0.sprites = {
		slot0._tf:Find("frame/bg/content/list/1/icon/iconImg"):GetComponent(typeof(Image)).sprite,
		slot0._tf:Find("frame/bg/content/list/2/icon/iconImg"):GetComponent(typeof(Image)).sprite,
		slot0._tf:Find("frame/bg/content/list/3/icon/iconImg"):GetComponent(typeof(Image)).sprite
	}

	setText(slot0._tf:Find("frame/bg/content/Text"), i18n("commander_use_box_tip"))
	setText(slot0._tf:Find("frame/bg/content/queue/title/Text"), i18n("commander_use_box_queue"))
end

slot0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/bg/close_btn"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.autoBtn, function ()
		if slot1_0 <= #slot0_1.selected then
			return
		end

		slot0_1:AutoSelect()
		slot0_1:UpdatePos()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		if #slot0_1.selected == 0 then
			return
		end

		slot0_1.contextData.msgBox:ExecuteAction("Show", {
			content = i18n("commander_select_box_tip", #slot0_1.selected),
			onYes = function ()
				slot0_1:emit(CommanderCatMediator.BATCH_BUILD, slot0_1.selected)
				slot0_1:Hide()
			end
		})
	end, SFX_PANEL)
end

slot0.AutoSelect = function(slot0_1)
	local slot1, slot2, slot3, slot8
	slot1 = slot0_1.pools

	slot2 = function()
		local slot0
		slot0 = nil

		for slot4, slot5 in pairs(slot0_1.counts) do
			if slot5 > 0 then
				slot0 = slot4
			end
		end

		return slot0
	end

	slot3 = slot1_0 - #slot0_1.selected

	for slot7 = 1, slot3 do
		slot8 = slot2()

		if slot8 then
			slot0_1:ReduceCount(slot8, -1)
		end
	end
end

slot0.Show = function(slot0_1, slot1, slot2)
	local slot3_1
	slot1_0 = slot2
	slot0_1.selected = {}
	slot0_1.pools = slot1
	slot3_1 = slot0_1.pools
	slot0_1.counts = {}

	for slot7, slot8 in ipairs(slot0_1.pools) do
		slot0_1.counts[slot8.id] = slot8:getItemCount()
	end

	slot0_1.boxesTxt = {}

	table.sort(slot3_1, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0_1.buildPoolList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			pressPersistTrigger(slot2:Find("icon"), 0.5, function (slot0)
				if #slot0_1.selected < slot1_0 and slot0_1.counts[slot3_2.id] > 0 then
					slot0_1:ReduceCount(slot3_2.id, -1)
				else
					slot0()
				end
			end, nil, true, true, 0.15, SFX_PANEL)
			setText(slot2:Find("name"), slot3_2:getName())

			slot0_1.boxesTxt[slot3_2.id] = slot2:Find("Text")

			slot0_1:ReduceCount(slot3_2.id, 0)
		end
	end)
	slot0_1.buildPoolList:align(#slot3_1)
	slot0_1:UpdatePos()
	setActive(slot0_1._tf, true)

	slot0_1.isShow = true
end

slot0.ReduceCount = function(slot0, slot1, slot2, slot3)
	assert(slot2 == 1 or slot2 == 0 or slot2 == -1)

	slot5 = slot0.counts[slot1] + slot2
	slot0.counts[slot1] = slot5

	setText(slot0.boxesTxt[slot1], slot5)

	if slot2 < 0 then
		table.insert(slot0.selected, slot1)
		slot0:UpdatePos()
	elseif slot2 > 0 then
		table.remove(slot0.selected, slot3)
		slot0:UpdatePos()
	end
end

slot0.poolId2Sprite = function(slot0, slot1)
	return slot0.sprites[slot1]
end

slot0.UpdatePos = function(slot0_1)
	local slot1_1
	slot1_1 = function(slot0_2, slot1)
		local slot3, slot2_2
		slot2_2 = slot0_1.selected[slot0_2]
		slot3 = slot1:Find("icon")

		if slot2_2 then
			slot3:GetComponent(typeof(Image)).sprite = slot0_1:poolId2Sprite(slot2_2)

			onButton(slot0_1, slot3, function ()
				slot0_1:ReduceCount(slot2_2, 1, slot0_2)
			end, SFX_PANEL)
		else
			setText(slot1:Find("empty/Text"), slot0_2)
		end

		setActive(slot1:Find("empty"), not slot2_2)
		setActive(slot3, slot2_2)
	end

	slot0_1.posListTop:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot1_1(slot1 + 1, slot2)
		end
	end)
	slot0_1.posListTop:align(math.min(5, slot1_0))
	slot0_1.posListBottom:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot1_1(slot1 + 6, slot2)
		end
	end)
	slot0_1.posListBottom:align(math.max(0, math.min(5, slot1_0 - 5)))

	slot0_1.selectedTxt.text = #slot0_1.selected .. "/" .. slot1_0
end

slot0.Hide = function(slot0)
	setActive(slot0._tf, false)

	slot0.isShow = false
end

slot0.OnDestroy = function(slot0)
end

return slot0
