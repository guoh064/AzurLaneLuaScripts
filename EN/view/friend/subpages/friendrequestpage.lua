slot0 = class("FriendRequestPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "FriendRequestUI"
end

slot0.OnLoaded = function(slot0)
	slot0.requestPanel = slot0._tf:Find("request_panel")
	slot0.requestTopTF = slot0._tf:Find("request_view_top")
	slot0.refuseAllBtn = slot0.requestTopTF:Find("refuse_all_btn")
	slot0.informPanel = slot0._tf:Find("inform_panel")
	slot0.toggleTpl = slot0.informPanel:Find("frame/window/main/Toggle")
	slot0.buttonTpl = slot0.informPanel:Find("frame/window/main/button")
	slot0.toggleContainer = slot0.informPanel:Find("frame/window/main/toggles")
	slot0.confirmBtn = slot0.informPanel:Find("frame/window/buttons/confirm_btn")
	slot0.cancelBtn = slot0.informPanel:Find("frame/window/buttons/cancel_btn")
	slot0.backBtn = slot0.informPanel:Find("frame/window/top/btnBack")
	slot0.nameTF = slot0.informPanel:Find("frame/window/name"):GetComponent(typeof(Text))

	setActive(slot0.informPanel, false)
end

slot0.OnInit = function(slot0_1)
	slot0_1.refuseMsgBox = FriendRefusePage.New(slot0_1._tf, slot0_1.event)

	onButton(slot0_1, slot0_1.refuseAllBtn, function ()
		slot0_1:emit(FriendMediator.REFUSE_ALL_REQUEST)
	end, SFX_PANEL)
	slot0_1:InitInform()
end

slot0.UpdateData = function(slot0, slot1)
	slot0.requestVOs = slot1.requestVOs or {}

	if not slot0.isInit then
		slot0.isInit = true

		slot0:isInitRequestPage()
	else
		slot0:sortRequest()
	end
end

slot0.isInitRequestPage = function(slot0_1)
	slot0_1.requestItems = {}
	slot0_1.requestRect = slot0_1.requestPanel:Find("mask/view"):GetComponent("LScrollRect")

	slot0_1.requestRect.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.requestRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1:sortRequest()
end

slot0.sortRequest = function(slot0)
	slot0.requestRect:SetTotalCount(#slot0.requestVOs, -1)
end

slot0.onInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = FriendRequestCard.New(slot1)

	onButton(slot0_1, slot2_1.acceptBtn, function ()
		if slot2_1.friendVO then
			slot0_1:emit(FriendMediator.ACCEPT_REQUEST, slot2_1.friendVO.id)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.refuseBtn, function ()
		local slot0
		if slot2_1.friendVO then
			slot0 = slot0_1.refuseMsgBox

			slot0:ExecuteAction("Show", i18n("refuse_friend"), i18n("refuse_and_add_into_bl"), function (slot0)
				slot0_1:emit(FriendMediator.REFUSE_REQUEST, slot2_1.friendVO, slot0)
			end)
		end
	end)
	onButton(slot0_1, slot2_1.resumeBtn, function ()
		slot0_1:emit(FriendMediator.OPEN_RESUME, slot2_1.friendVO.id)
	end, SFX_PANEL)

	slot0_1.requestItems[slot1] = slot2_1
end

slot0.onUpdateItem = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.requestItems[slot2]

	if not slot3_1 then
		slot0_1:onInitItem(slot2)

		slot3_1 = slot0_1.requestItems[slot2]
	end

	slot4_1 = slot0_1.requestVOs[slot1 + 1]

	slot3_1:update(slot4_1.player, slot4_1.timestamp, slot4_1.content)
	onButton(slot0_1, slot3_1.reportBtn, function ()
		if slot3_1.friendVO then
			slot0_1:openInfromPanel(slot3_1.friendVO, slot4_1.content)
		end
	end)
end

slot0.openInfromPanel = function(slot0, slot1, slot2)
	setActive(slot0.informPanel, true)
	slot0:UpdateInform(slot1, slot2)
end

slot0.closeInfromPanel = function(slot0)
	setActive(slot0.informPanel, false)
end

slot0.InitInform = function(slot0_1)
	local slot7, slot8
	for slot5, slot6_1 in ipairs(require("ShareCfg.informCfg")) do
		slot7 = cloneTplTo(slot0_1.toggleTpl, slot0_1.toggleContainer)
		slot8 = slot7:Find("Label")
		slot8:GetComponent("Text").text = slot6_1.content

		onToggle(slot0_1, slot7, function (slot0)
			if slot0 then
				slot0_1.informInfo = slot6_1.content
			end
		end)
	end

	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:closeInfromPanel()
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeInfromPanel()
	end)
end

slot0.UpdateInform = function(slot0_1, slot1_1, slot2_1)
	slot0_1.nameTF.text = i18n("inform_player", slot1_1.name)

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not slot0_1.informInfo then
			pg.TipsMgr.GetInstance():ShowTips(i18n("inform_select_type"))

			return
		end

		slot0_1:emit(FriendMediator.INFORM, slot1_1.id, slot0_1.informInfo, slot2_1)
	end)
end

slot0.OnDestroy = function(slot0)
	slot1 = pairs
	slot2 = slot0.requestItems or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:dispose()
	end

	slot0.refuseMsgBox:Destroy()
end

return slot0
