local slot0_0, slot1_0
slot0_0 = class("StackGameView", import("..BaseMiniGameView"))
slot0_0.MINIGAME_HUB_ID = 39
slot0_0.MINIGAME_ID = 47

slot0_0.getUIName = function(slot0)
	return "PileGameUI"
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("overview/back")
	slot0.scrollrect = slot0._tf:Find("overview/levels"):GetComponent(typeof(ScrollRect))
	slot0.levelUIlist = UIItemList.New(slot0._tf:Find("overview/levels/mask/content"), slot0._tf:Find("overview/levels/mask/content/1"))
	slot0.topArrBtn = slot0._tf:Find("overview/levels/top")
	slot0.bottomArrBtn = slot0._tf:Find("overview/levels/bottom")
end

slot1_0 = 7

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topArrBtn, function ()
		local slot0
		slot0 = slot0_1.scrollrect.normalizedPosition.y + 1 / (slot1_0 - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.scrollrect, 0, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bottomArrBtn, function ()
		local slot0
		slot0 = slot0_1.scrollrect.normalizedPosition.y - 1 / (slot1_0 - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.scrollrect, 0, slot0)
	end, SFX_PANEL)

	slot1 = slot0_1.levelUIlist

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateLevelTr(slot1 + 1, slot2)
		end
	end)

	slot1 = slot0_1.levelUIlist

	slot1:align(slot1_0)

	slot0_1.controller = PileGameController.New()
	slot1 = slot0_1.controller.view

	slot1:SetUI(slot0_1._go)

	slot2 = slot0_1.controller

	slot2:SetUp(slot0_1:PackData(), function (slot0, slot1)
		if slot1 < slot0 then
			slot0_1:StoreDataToServer({
				slot0
			})
		end

		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:SendSuccess(0)
		end
	end)
end

slot0_0.UpdateLevelTr = function(slot0_1, slot1, slot2)
	local slot4, slot6, slot7, slot8, slot10
	slot4 = getProxy(MiniGameProxy):GetHubByHubId(slot0_0.MINIGAME_HUB_ID)
	slot6 = slot2:Find("unopen")
	slot7 = slot2:Find("award")

	setActive(slot2:Find("clear"), slot1 <= slot4.usedtime)

	slot8 = slot1 > slot4.count + slot4.usedtime

	setActive(slot6, slot8)
	setActive(slot7, not slot8)

	if not slot8 then
		local slot11_1
		slot10 = pg.mini_game[slot0_0.MINIGAME_ID].simple_config_data.drop[slot1]
		slot11_1 = {
			type = slot10[1],
			id = slot10[2],
			count = slot10[3]
		}

		updateDrop(slot7, slot11_1)
		onButton(slot0_1, slot7, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot11_1)
		end, SFX_PANEL)
	end

	slot2:Find("Text"):GetComponent(typeof(Image)).sprite = LoadSprite("ui/minigameui/pile_atlas", "level" .. slot1)
end

slot0_0.PackData = function(slot0)
	local slot1
	slot1 = slot0:GetMGData():GetRuntimeData("elements")

	return {
		highestScore = slot1 and slot1[1] or 0,
		screen = Vector2(slot0._tf.rect.width, slot0._tf.rect.height)
	}
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
	slot0.levelUIlist:align(slot1_0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.controller:onBackPressed() then
		return
	end

	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	slot0.controller:Dispose()
end

return slot0_0
