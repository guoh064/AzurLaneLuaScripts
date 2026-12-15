local slot0_0
slot0_0 = class("ActivityRemasterScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ActivityRemasterUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.scrollRect = slot0_1._tf:Find("list"):GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	setText(slot0_1._tf:Find("adapt/top/title/Text"), i18n("act_remaster_title"))
	changeToScrollText(slot0_1._tf:Find("prints/tip/Text"), i18n("act_remaster_tip_1"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("adapt/top/closeBtn"), function ()
		slot0_1:emit(BaseUI.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("adapt/top/homeBtn"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)

	slot0_1.cards = {}
	slot0_1.activityRemasterDataList = getProxy(ActivityRemasterProxy):GetRemasterActList()

	slot0_1:InitList()
	slot0_1:UpdateActTime()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ActivityRemasterCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11
		if slot2_1.remasterData:IsFinish() then
			return
		end

		slot0 = slot2_1.remasterData:GetName()
		slot1, slot2 = getProxy(ActivityRemasterProxy):InActTime()

		if not slot1 or not slot2 then
			return
		end

		slot3 = pg.activity_re_timer[slot2]

		if not slot3 or not slot3.timer or not slot3.timer[3] then
			return
		end

		slot4 = slot3.timer[3]
		slot5 = slot4[1][1]
		slot6 = slot4[1][2]
		slot7 = slot4[1][3]
		slot8 = pg.TimeMgr.GetInstance():GetServerTime()
		slot11 = setColorStr(i18n("act_remaster_open_tip", slot0, slot5 .. "/" .. slot6 .. "/" .. slot7), pg.TimeMgr.GetInstance():Table2ServerTime({
			year = slot5,
			month = slot6,
			day = slot7,
			hour = slot4[2][1],
			min = slot4[2][2],
			sec = slot4[2][3]
		}) - slot8 < 172800 and COLOR_RED or "#393a3c")
		slot0_1.infoDisplayPage = slot0_1.infoDisplayPage or ActivityRemasterInfoDisplayPage.New(slot0_1._tf, slot0_1.event)

		slot0_1.infoDisplayPage:ExecuteAction("Show", slot2_1.remasterData.id, slot11, function ()
			slot0_1:emit(ActivityRemasterMediator.ACTIVE_ACT, slot2_1.remasterData.id)
		end)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	if not slot0.cards[slot2] then
		slot0:OnInitItem(slot2)
	end

	slot0.cards[slot2]:Update(slot0.displays[slot1 + 1])
end

slot0_0.UpdateActTime = function(slot0)
	slot1, slot2 = getProxy(ActivityRemasterProxy):InActTime()
	slot3 = ""

	if slot2 then
		slot4 = pg.activity_re_timer[slot2]
		slot3 = i18n("act_remaster_tip_2", slot4.timer[2][1][2] .. "/" .. slot4.timer[2][1][3] .. "-" .. (slot4.timer[3][1][2] .. "/" .. slot4.timer[3][1][3]))
	end

	setText(slot0._tf:Find("prints/time/Text"), slot3)
end

slot0_0.InitList = function(slot0)
	local slot1, slot2
	slot0.displays = {}
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in pairs(slot0.activityRemasterDataList) do
		if slot7:IsSpecial() then
			table.insert(slot1, slot7)
		else
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in ipairs(slot2) do
		table.insert(slot0.displays, slot7)
	end

	table.sort(slot0.displays, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:IsFinish() and 1 or 0
		slot3 = slot1:IsFinish() and 1 or 0

		if slot2 == slot3 then
			return slot1.id < slot0.id
		else
			return slot2 < slot3
		end
	end)

	if _.all(slot2, function (slot0)
		return slot0:IsFinish()
	end) then
		for slot6, slot7 in ipairs(slot1) do
			table.insert(slot0.displays, 1, slot7)
		end
	end

	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0_0.willExit = function(slot0)
	if slot0.infoDisplayPage and slot0.infoDisplayPage:GetLoaded() then
		slot0.infoDisplayPage:Destroy()
	end

	slot0.infoDisplayPage = nil

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

slot0_0.onBackPressed = function(slot0)
	if slot0.infoDisplayPage and slot0.infoDisplayPage:GetLoaded() and slot0.infoDisplayPage:isShowing() then
		slot0.infoDisplayPage:onBackPressed()

		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

return slot0_0
