local slot0_0
slot0_0 = class("IslandMsgBox", import("view.base.BaseSubView"))
slot0_0.TYPE_COMMON = 1
slot0_0.TYPE_ITEM = 2
slot0_0.TYPE_SHIP_OWN_STATUS = 3
slot0_0.TYPE_COMMON_ITEM = 4
slot0_0.TYPE_ITEM_INFO = 5
slot0_0.TYPE_MATERIAL_INFO = 6
slot0_0.TYPE_REMIND = 7
slot0_0.TYPE_SHIP_SKILL = 8
slot0_0.TYPE_SHIP_STATUS_MSG = 9
slot0_0.TYPE_AGORA_PLACED_LIST = 10
slot0_0.TYPE_AGORA_UPGRADE = 11
slot0_0.TYPE_WHITOUT_BTN = 12
slot0_0.TYPE_SAVE_THEME = 13
slot0_0.TYPE_THEME = 14
slot0_0.TYPE_SEASON_TIP = 15
slot0_0.TYPE_SEASON_RESET = 16
slot0_0.TYPE_SYSTEM_THEME = 17
slot0_0.TYPE_ORDER_TENDENCY = 18
slot0_0.TYPE_SEND_DRESS = 19
slot0_0.TYPE_AOGRA_SAVE_CD = 20
slot0_0.TYPE_CHAT_SETTINGS = 21
slot0_0.TYPE_DRAW_AWARD_COUNT = 22
slot0_0.TYPE_DRAW_AWARD_LIST = 23
slot0_0.TYPE_DRAW_AWARD_ALL = 24
slot0_0.TYPE_TICKET_EXPIRED = 25
slot0_0.TYPE_DRESS_WEAR_CONFIRE = 26
slot0_0.TYPE_COMMON_DROP_DESCRIBE = 27
slot0_0.TYPE_ISLAND_POST_EVENT = 28
slot0_0.TYPE_TRADE_CONFRIM = 29
slot0_0.TYPE_COMMON_AUTO_CONFIRM = 30

slot0_0.getUIName = function(slot0)
	return "IslandMsgboxUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.stack = {}
	slot0.cacheCnt = 3
	slot0.tempWindows = {}
	slot0.residentWindows = {}
	slot0.PAGES = {
		[slot0_0.TYPE_COMMON] = IslandCommonMsgboxEXWindow,
		[slot0_0.TYPE_ITEM] = IslandItemMsgboxWindow,
		[slot0_0.TYPE_SHIP_OWN_STATUS] = IslandMsgBoxForStatusWindow,
		[slot0_0.TYPE_ITEM_INFO] = IslandMsgBoxSingleItemWindow,
		[slot0_0.TYPE_MATERIAL_INFO] = IslandMsgBoxSingleMaterialWindow,
		[slot0_0.TYPE_REMIND] = IslandRemindMsgboxWindow,
		[slot0_0.TYPE_SHIP_SKILL] = IslandShipSkillMsgboxWindow,
		[slot0_0.TYPE_SHIP_STATUS_MSG] = IslandShipStatusMsgboxWindow,
		[slot0_0.TYPE_AGORA_PLACED_LIST] = IslandAgoraPlacedListMsgboxWindow,
		[slot0_0.TYPE_AGORA_UPGRADE] = IslandAgoraUpgradeMsgboxWindow,
		[slot0_0.TYPE_WHITOUT_BTN] = IslandwithoutBtnMsgboxWindow,
		[slot0_0.TYPE_SAVE_THEME] = IslandSaveThemeMsgboxWindow,
		[slot0_0.TYPE_THEME] = IslandThemeMsgboxWindow,
		[slot0_0.TYPE_SEASON_TIP] = IslandSeasonTipMsgBoxWindow,
		[slot0_0.TYPE_SEASON_RESET] = IslandSeasonResetMsgBoxWindow,
		[slot0_0.TYPE_SYSTEM_THEME] = IslandSystemThemeMsgboxWindow,
		[slot0_0.TYPE_ORDER_TENDENCY] = IslandOrderTendencyPage,
		[slot0_0.TYPE_SEND_DRESS] = IslandSendDressUpMsgboxWindow,
		[slot0_0.TYPE_AOGRA_SAVE_CD] = IslandAgoraSaveCdMsgboxWindow,
		[slot0_0.TYPE_CHAT_SETTINGS] = IslandChatSettingsMsgboxWindow,
		[slot0_0.TYPE_DRAW_AWARD_COUNT] = IslandDrawAwardCountWindow,
		[slot0_0.TYPE_DRAW_AWARD_LIST] = IslandDrawAwardListWindow,
		[slot0_0.TYPE_DRAW_AWARD_ALL] = IslandDrawAwardAllWindow,
		[slot0_0.TYPE_TICKET_EXPIRED] = IslandTicketExpiredMsgBoxWindow,
		[slot0_0.TYPE_DRESS_WEAR_CONFIRE] = IslandDressWearMsgboxWindow,
		[slot0_0.TYPE_COMMON_DROP_DESCRIBE] = IslandMsgBoxSingleDropWindow,
		[slot0_0.TYPE_ISLAND_POST_EVENT] = IslandPostEventWindow,
		[slot0_0.TYPE_TRADE_CONFRIM] = IslandTradeConfirmWindow,
		[slot0_0.TYPE_COMMON_AUTO_CONFIRM] = IslandMsgBoxAutoCollectionWindow
	}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:HideWindow()
	end, SFX_PANEL)
end

slot0_0.CheckType = function(slot0, slot1)
	local slot2
	slot2 = slot1.type or slot0_0.TYPE_COMMON

	if slot2 == slot0_0.TYPE_COMMON_ITEM then
		slot2 = IslandItem.New({
			id = slot1.itemId
		}):CanConvert() and slot0_0.TYPE_MATERIAL_INFO or slot0_0.TYPE_ITEM_INFO
	end

	return slot2
end

slot0_0.Show = function(slot0, slot1, slot2)
	local slot4
	slot0_0.super.Show(slot0)

	slot0.callback = slot2
	slot4 = slot0:CreateWindow(slot0:CheckType(slot1))

	slot4:ExecuteAction("Show", slot1)
	table.insert(slot0.stack, slot4)
end

slot0_0.CreateWindow = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1 == slot0_0.TYPE_COMMON and slot0.residentWindows
	slot2 = slot2 or slot0.tempWindows
	slot3 = slot0:FindOrCreateWindow(slot1, slot2)

	table.insert(slot2, 1, {
		type = slot1,
		window = slot3
	})
	slot0:CheckPoolCnt(slot2)

	return slot3
end

slot0_0.FindOrCreateWindow = function(slot0, slot1, slot2)
	local slot3
	slot3 = 0

	for slot7, slot8 in ipairs(slot2) do
		if slot8.type == slot1 then
			slot3 = slot7

			break
		end
	end

	slot4 = nil

	if slot3 > 0 then
		slot4 = table.remove(slot2, slot3).window
	else
		slot5 = slot0.PAGES[slot1]

		assert(slot5, slot1)

		slot4 = slot5.New(slot0, slot0.rtPages)
	end

	return slot4
end

slot0_0.CheckPoolCnt = function(slot0, slot1)
	local slot3
	if slot0.cacheCnt < #slot1 then
		slot3 = table.remove(slot1, #slot1).window

		if slot3 and slot3:GetLoaded() then
			slot3:Destroy()
		end
	end
end

slot0_0.HideWindow = function(slot0, slot1)
	local slot2, slot3
	slot2 = false

	if slot1 then
		slot2 = table.indexof(slot0.stack, slot1)
	end

	slot2 = slot2 or #slot0.stack

	if slot2 > 0 and slot2 <= #slot0.stack then
		slot1 = table.remove(slot0.stack, slot2)
	end

	if slot1 then
		if slot1.onHide then
			slot1.onHide()
		end

		setActive(slot1._tf, false)
	end

	if #slot0.stack == 0 then
		slot0:Hide()

		slot3 = slot0.callback
		slot0.callback = nil

		if slot3 then
			slot3()
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in ipairs(slot0.residentWindows) do
		slot5.window:Destroy()
	end

	for slot4, slot5 in ipairs(slot0.tempWindows) do
		slot5.window:Destroy()
	end

	slot0.residentWindows = nil
	slot0.tempWindows = nil
end

return slot0_0
