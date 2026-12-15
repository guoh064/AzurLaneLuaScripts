local slot0_0
slot0_0 = class("AnniversaryEightLoginJpPage", import("view.activity.CorePage.templatePage.CoreLoginSignTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items/items")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
	slot0.signBtn = slot0.bg:Find("signBtn")
	slot0.signRedTip = slot0.bg:Find("signBtn/tip")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_1.enterFlag = true

	setActive(slot0_1.item, false)

	slot0_1.playedAnimationList = {}

	for slot4 = 1, slot0_1.activity.data1 do
		table.insert(slot0_1.playedAnimationList, slot4 - 1)
	end

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot2:Find("item")
			slot4 = slot0_1.config.front_drops[slot1 + 1]
			slot5_2 = {
				type = slot4[1],
				id = slot4[2],
				count = slot4[3]
			}

			updateDrop(slot3, slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setActive(slot2:Find("got"), slot1 < slot0_1.nday)
			setActive(slot2:Find("getEffect"), slot0_1.activity.data1 == slot1 and slot0_1.activity:readyToAchieve())

			if table.contains(slot0_1.playedAnimationList, slot1) and slot1 == slot0_1.nday - 1 then
				GetComponent(slot2, typeof(Animation)):Play("anim_AnniversaryEightLoginJPPage_tpl_get")
			end
		end
	end)
	onButton(slot0_1, slot0_1.signBtn, function ()
		if slot0_1.activity:readyToAchieve() == false then
			return
		end

		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_CONFIRM)
end

slot0_0.ShowOrHide = function(slot0_1, slot1)
	slot0_0.super.ShowOrHide(slot0_1, slot1)

	if slot1 == true then
		setActive(slot0_1.items, false)

		slot0_1.showTimer = Timer.New(function ()
			slot0_1.enterFlag = false

			setActive(slot0_1.items, true)
			slot0_1:StopTimer()
		end, 0.396, 1)

		slot0_1.showTimer:Start()
	else
		slot0_1.enterFlag = true
	end
end

slot0_0.StopTimer = function(slot0)
	if slot0.showTimer then
		slot0.showTimer:Stop()

		slot0.showTimer = nil
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0.nday = slot0.activity.data1

	for slot4 = 1, slot0.activity.data1 do
		table.insert(slot0.playedAnimationList, slot4 - 1)
	end

	slot0.itemList:align(slot0.Day, slot0.enterFlag and 0.1 or 0)
	setText(slot0.bg:Find("items/Root/image_05/Text"), slot0.nday .. "/" .. slot0.Day)

	slot1 = slot0.activity:readyToAchieve()

	setActive(slot0.signRedTip, slot1)
	setGray(slot0.signBtn, not slot1)
end

slot0_0.OnDestroy = function(slot0)
	slot0:StopTimer()
	slot0.itemList:Dispose()
	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
