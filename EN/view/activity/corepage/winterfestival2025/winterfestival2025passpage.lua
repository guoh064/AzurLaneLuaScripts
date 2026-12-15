slot0 = class("WinterFestival2025PassPage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.items = slot0.bg:Find("items")
	slot0.item = slot0.items:Find("item")
	slot0.btn = slot0.bg:Find("btn")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
	slot0.red = slot0.btn:Find("red")
end

slot0.OnFirstFlush = function(slot0_1)
	slot0_1.config_client = slot0_1.activity:getConfig("config_client")[1]
	slot0_1.taskProxy = getProxy(TaskProxy)

	setActive(slot0_1.item, false)
	onButton(slot0_1, slot0_1.btn, function ()
		slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
			mediator = WinterFestival2025Mediator,
			viewComponent = WinterFestival2025Scene
		}))
	end, SOUND_BACK)
	setText(slot0_1.bg:Find("btn/Text"), i18n("winter_battlepass_proceed"))

	if slot0_1.coreActivityUI.contextData.openPass then
		triggerButton(slot0_1.btn)
	end

	SetActive(slot0_1.red, #slot0_1.activity:GetHei5UnreceiveAward() > 0)
end

slot0.OnUpdateFlush = function(slot0_1)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot4_2
			slot3 = slot2:Find("item")
			slot4_2 = Drop.Create({
				slot0_1.config_client[slot1 + 1][1],
				slot0_1.config_client[slot1 + 1][2],
				slot0_1.config_client[slot1 + 1][3]
			})

			updateDrop(slot3:Find("mask"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.itemList:align(#slot0_1.config_client)
end

return slot0
