slot0 = class("FriendBlackListPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "FriendBlackListUI"
end

slot0.OnLoaded = function(slot0)
	slot0.blackListPanel = slot0._tf:Find("blacklist_panel")
	slot0.blacklistTopTF = slot0._tf:Find("blacklist_view_top")
end

slot0.OnInit = function(slot0)
end

slot0.UpdateData = function(slot0, slot1)
	slot0.blackVOs = slot1.blackVOs

	if not slot0.isInit then
		slot0.isInit = true

		slot0:initBlackList()

		if not slot0.blackVOs then
			slot0:emit(FriendMediator.GET_BLACK_LIST)
		else
			slot0:sortBlackList()
		end
	else
		slot0.blackVOs = slot0.blackVOs or {}

		slot0:sortBlackList()
	end
end

slot0.initBlackList = function(slot0_1)
	local slot1
	slot0_1.blackItems = {}
	slot1 = slot0_1.blackListPanel
	slot1 = slot1:Find("mask/view")
	slot0_1.blackRect = slot1:GetComponent("LScrollRect")

	slot0_1.blackRect.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.blackRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end
end

slot0.onInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = FriendBlackListCard.New(slot1)

	onButton(slot0_1, slot2_1.btn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("firend_relieve_blacklist_tip", slot2_1.friendVO.name),
			onYes = function ()
				slot0_1:emit(FriendMediator.RELIEVE_BLACKLIST, slot2_1.friendVO.id)
			end
		})
	end)

	slot0_1.blackItems[slot1] = slot2_1
end

slot0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.blackItems[slot2]

	if not slot3 then
		slot0:onInitItem(slot2)

		slot3 = slot0.blackItems[slot2]
	end

	slot3:update(slot0.blackVOs[slot1 + 1])
end

slot0.sortBlackList = function(slot0)
	table.sort(slot0.blackVOs, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0.blackRect:SetTotalCount(#slot0.blackVOs, -1)
end

slot0.OnDestroy = function(slot0)
	slot1 = pairs
	slot2 = slot0.blackItems or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:dispose()
	end
end

return slot0
