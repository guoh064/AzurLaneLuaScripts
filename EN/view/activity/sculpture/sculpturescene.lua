local slot0_0, slot1_0, slot2_0
slot0_0 = class("SculptureScene", import("view.base.BaseUI"))
slot0_0.OPEN_GRATITUDE_PAGE = "SculptureScene:OPEN_GRATITUDE_PAGE"
slot1_0 = 5
slot2_0 = 6

slot0_0.getUIName = function(slot0)
	return "SculptureUI"
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.GetBaseActivity = function(slot0)
	return getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)
end

slot0_0.OnUpdateActivity = function(slot0, slot1, slot2, slot3)
	slot0:SetActivity(slot3)

	for slot7, slot8 in ipairs(slot0.cards) do
		if slot8.id == slot2 then
			slot8:Flush(slot3)

			break
		end
	end

	if slot1 == SculptureActivity.STATE_FINSIH then
		if slot0.gratitudePage and slot0.gratitudePage:GetLoaded() then
			slot0.gratitudePage:Flush(slot3)
		end

		slot0:UpdateAward()
	elseif slot1 == SculptureActivity.STATE_UNLOCK then
		slot0:EnterDrawLinePage(slot2)
		slot0:UpdateRes()
	elseif slot1 == SculptureActivity.STATE_DRAW then
		slot0:EnterPuzzlePage(slot2)
	elseif slot1 == SculptureActivity.STATE_JOINT then
		slot0:EnterPresentedPage(slot2)
	end
end

slot0_0.init = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.backBtn = slot1:Find("back")
	slot1 = slot0_1._tf
	slot0_1.helpBtn = slot1:Find("help")
	slot1 = slot0_1._tf
	slot0_1.awardBtn = slot1:Find("award")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("award/Text")
	slot0_1.awardTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.ore = slot1:Find("ore")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("ore/icon")
	slot0_1.oreIcon = slot1:GetComponent(typeof(Image))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("ore/Text")
	slot0_1.oreTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.feather = slot1:Find("feather")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("feather/icon")
	slot0_1.featherIcon = slot1:GetComponent(typeof(Image))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("feather/Text")
	slot0_1.featherTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.tpl = slot1:Find("frame/content/tpl")

	setActive(slot0_1.tpl, false)

	slot0_1.tpls = {}
	slot0_1.drawLinePage = SculptureDrawLinePage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.puzzlePage = SculpturePuzzlePage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.presentedPage = SculpturePresentedPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.gratitudePage = SculptureGratitudePage.New(slot0_1._tf, slot0_1.event, slot0_1.contextDat)
	slot0_1.awardInfoPage = SculptureAwardInfoPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextDat)
	slot0_1.resMsgBoxPage = SculptureResMsgBoxPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.contextData.msgBoxPage = SculptureMsgBoxPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.contextData.tipPage = SculptureTipPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.contextData.miniMsgBox = SculptureMiniMsgBoxPage.New(slot0_1._tf, slot0_1.event)
	Input.multiTouchEnabled = false

	slot0_1:bind(slot0_0.OPEN_GRATITUDE_PAGE, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.gratitudePage

		slot2:ExecuteAction("Show", slot1, slot0_1.activity, function ()
			if slot0_1.presentedPage and slot0_1.presentedPage:GetLoaded() then
				slot0_1.presentedPage:Hide()
			end
		end)
	end)
end

slot0_0.didEnter = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:UpdateResIcon()
			slot0_1:UpdateRes()
			slot0_1:UpdateAward()
			slot0_1:InitMainView(slot0)
		end,
		function (slot0)
			slot0_1:RegisterEvent(slot0)
		end
	})
end

slot0_0.UpdateResIcon = function(slot0)
	slot0.oreIcon.sprite = LoadSprite("props/" .. pg.activity_workbench_item[slot1_0].icon)
	slot0.featherIcon.sprite = LoadSprite("props/" .. pg.activity_workbench_item[slot2_0].icon)
	rtf(slot0.oreIcon.gameObject).sizeDelta = Vector2(80, 80)
	rtf(slot0.featherIcon.gameObject).sizeDelta = Vector2(80, 80)
end

slot0_0.InitMainView = function(slot0_1, slot1)
	local slot2, slot6
	slot0_1.cards = {}
	slot2 = {}
	slot6 = "config_data"

	for slot6, slot7_1 in ipairs(slot0_1.activity:getConfig(slot6)) do
		table.insert(slot2, function (slot0)
			local slot1, slot2
			slot1 = #slot0_1.tpls > 0
			slot2 = slot1 and table.remove(slot0_1.tpls, 1)
			slot2 = slot2 or Object.Instantiate(slot0_1.tpl, slot0_1.tpl.parent).transform

			setActive(slot2, true)
			table.insert(slot0_1.cards, slot0_1:CreateNewCard(slot2, slot7_1))

			if not slot1 then
				onNextTick(slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0_0.UpdateRes = function(slot0)
	local slot1
	slot1 = slot0:GetBaseActivity()
	slot0.oreTxt.text = slot1:getVitemNumber(slot1_0)
	slot0.featherTxt.text = slot1:getVitemNumber(slot2_0)
end

slot0_0.UpdateAward = function(slot0)
	slot1, slot2 = slot0.activity:GetAwardProgress()
	slot0.awardTxt.text = slot1 .. "/" .. slot2
end

slot0_0.CreateNewCard = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = SculptureCard.New(slot1)

	slot3_1:Update(slot2_1, slot0_1.activity)
	onButton(slot0_1, slot3_1.continueBtn, function ()
		local slot0
		slot0 = slot0_1.activity:GetSculptureState(slot2_1)

		if slot0 == SculptureActivity.STATE_UNLOCK then
			slot0_1:EnterDrawLinePage(slot2_1)
		elseif slot0 == SculptureActivity.STATE_DRAW then
			slot0_1:EnterPuzzlePage(slot2_1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.lockBtn, function ()
		local slot0, slot1, slot2
		slot0, slot1 = slot0_1.activity:_GetComsume(slot2_1)
		slot2 = slot0_1.activity:GetResorceName(slot2_1)

		slot0_1.contextData.msgBoxPage:ExecuteAction("Show", {
			nextBtn = true,
			content = slot0_1.activity:getDataConfig(slot2_1, "describe"),
			consume = slot1,
			consumeId = slot0,
			onYes = function ()
				slot0_1:emit(SculptureMediator.ON_UNLOCK_SCULPTURE, slot2_1)
			end,
			iconName = slot0_1.activity:GetResorceName(slot2_1),
			title = slot2 .. "_title"
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.finishBtn, function ()
		local slot0
		slot0 = slot0_1.activity:GetResorceName(slot2_1)

		slot0_1.contextData.msgBoxPage:ExecuteAction("Show", {
			content = slot0_1.activity:getDataConfig(slot2_1, "describe"),
			title = slot0 .. "_title"
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.tr, function ()
		if slot0_1.activity:GetSculptureState(slot2_1) == SculptureActivity.STATE_FINSIH then
			triggerButton(slot3_1.finishBtn)
		else
			triggerButton(slot3_1.continueBtn)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.presentedBtn, function ()
		slot0_1:EnterPresentedPage(slot2_1)
	end, SFX_PANEL)

	return slot3_1
end

slot0_0.RegisterEvent = function(slot0_1, slot1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1.awardInfoPage:ExecuteAction("Show", slot0_1.activity)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.gift_act_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ore, function ()
		slot0_1.resMsgBoxPage:ExecuteAction("Show", slot1_0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.feather, function ()
		slot0_1.resMsgBoxPage:ExecuteAction("Show", slot2_0)
	end, SFX_PANEL)
end

slot0_0.EnterDrawLinePage = function(slot0, slot1)
	slot0.drawLinePage:ExecuteAction("Show", slot1, slot0.activity)
end

slot0_0.EnterPresentedPage = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.presentedPage

	slot2:ExecuteAction("Show", slot1, slot0_1.activity, function ()
		if slot0_1.puzzlePage and slot0_1.puzzlePage:GetLoaded() then
			slot0_1.puzzlePage:Hide()
		end
	end)
end

slot0_0.EnterPuzzlePage = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.puzzlePage

	slot2:ExecuteAction("Show", slot1, slot0_1.activity, function ()
		if slot0_1.drawLinePage and slot0_1.drawLinePage:GetLoaded() then
			slot0_1.drawLinePage:Hide()
		end
	end)
end

slot0_0.onBackPressed = function(slot0)
	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil

	if slot0.contextData.msgBoxPage then
		slot0.contextData.msgBoxPage:Destroy()

		slot0.contextData.msgBoxPage = nil
	end

	if slot0.drawLinePage then
		slot0.drawLinePage:Destroy()

		slot0.drawLinePage = nil
	end

	if slot0.contextData.tipPage then
		slot0.contextData.tipPage:Destroy()

		slot0.contextData.tipPage = nil
	end

	if slot0.puzzlePage then
		slot0.puzzlePage:Destroy()

		slot0.puzzlePage = nil
	end

	if slot0.contextData.miniMsgBox then
		slot0.contextData.miniMsgBox:Destroy()

		slot0.contextData.miniMsgBox = nil
	end

	if slot0.awardInfoPage then
		slot0.awardInfoPage:Destroy()

		slot0.awardInfoPage = nil
	end

	if slot0.resMsgBoxPage then
		slot0.resMsgBoxPage:Destroy()

		slot0.resMsgBoxPage = nil
	end

	Input.multiTouchEnabled = true
end

return slot0_0
