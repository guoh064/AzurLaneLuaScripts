local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("FeastMakeTicketPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "FeastPuzzlePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.back = slot0._tf:Find("back")
	slot0.finishTr = slot0._tf:Find("finish")
	slot0.envelopesAnim = slot0.finishTr:Find("envelopes"):GetComponent(typeof(SpineAnimUI))
	slot0.sendBtn = slot0.finishTr:Find("send")
	slot0.titleTr = slot0.finishTr:Find("label1")
	slot0.failedTip = slot0._tf:Find("failed_tip")
	slot0.descTr = slot0._tf:Find("desc_panel")
	slot0.descTxt = slot0.descTr:Find("frame/Text"):GetComponent(typeof(Text))
	slot0.homeBtn = slot0._tf:Find("home")
	slot0.helpBtn = slot0._tf:Find("help")
	slot0.tipTopTr = slot0._tf:Find("tip")

	setText(slot0._tf:Find("tip/Text"), i18n("feast_label_make_ticket_tip"))
	setText(slot0._tf:Find("tip/label"), i18n("feast_label_make_ticket_click_tip"))
	setText(slot0._tf:Find("failed_tip/Text"), i18n("feast_label_make_ticket_failed_tip"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:bind(FeastScene.ON_MAKE_TICKET, function (slot0, slot1)
		slot0_1:OnMakeTicket(slot1)
	end)
end

slot0_0.OnMakeTicket = function(slot0_1, slot1)
	if slot0_1.feastShip and slot0_1.feastShip.id == slot1 then
		setActive(slot0_1.finishTr, true)
		setActive(slot0_1.tipTopTr, false)

		slot0_1.sendBtn.localScale = Vector3.zero
		slot0_1.titleTr.localScale = Vector3.zero

		slot0_1.envelopesAnim:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				LeanTween.scale(slot0_1.sendBtn, Vector3(1, 1, 1), 0.3)
				LeanTween.scale(slot0_1.titleTr, Vector3(1, 1, 1), 0.3)
				slot0_1.envelopesAnim:SetActionCallBack(nil)
				slot0_1.envelopesAnim:SetAction("action2", 0)
			end
		end)
		slot0_1.envelopesAnim:SetAction("action1", 0)
	end
end

slot0_0.Show = function(slot0_1, slot1_1)
	Input.multiTouchEnabled = false

	slot0_0.super.Show(slot0_1)
	slot0_1:CloseTip()
	setActive(slot0_1.tipTopTr, true)
	setActive(slot0_1.finishTr, false)

	slot0_1.feastShip = slot1_1

	seriesAsync({
		function (slot0)
			slot0_1:LoadPuzzleRes(slot1_1:GetPrefab(), slot0)
		end
	}, function ()
		slot0_1:InitPuzzle()
		slot0_1:RegisterEvent()
	end)
end

slot0_0.LoadPuzzleRes = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("FeastPuzzle/" .. slot1, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot2, slot4
		if slot0_1.exited then
			return
		end

		slot4 = slot0_1._tf
		slot0_1.puzzleGo = Object.Instantiate(slot0, slot4:Find("container"))
		slot2 = slot0_1.puzzleGo.transform
		slot0_1.rect = slot2:Find("nodes")
		slot0_1.items = {}

		eachChild(slot0_1.rect, function (slot0)
			local slot1
			slot1 = tonumber(slot0.name)

			table.insert(slot0_1.items, {
				level = slot1,
				tr = slot0,
				isCompletion = slot1 == 1
			})
		end)
		slot2_1()
	end), true, true)
end

slot1_0 = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, pg.UIMgr.GetInstance().overlayCameraComp)
end

slot0_0.InitPuzzle = function(slot0_1, slot1)
	local slot7
	slot0_1.dragging = false

	for slot5, slot6_1 in ipairs(slot0_1.items) do
		local slot8_1
		slot7 = slot6_1.tr
		slot7 = slot7:GetComponent(typeof(EventTriggerListener))
		slot8_1 = Vector3.zero

		slot7:AddBeginDragFunc(function (slot0, slot1)
			slot0_1.dragging = true
			slot8_1 = slot6_1.tr.localPosition

			slot6_1.tr:SetAsLastSibling()
		end)
		slot7:AddDragFunc(function (slot0, slot1)
			slot6_1.tr.localPosition = slot1_0(slot0_1.rect, slot1.position)
		end)
		slot7:AddDragEndFunc(function (slot0, slot1)
			local slot2
			slot0_1.dragging = false
			slot2 = slot0_1:FindMatcher(slot6_1)

			if slot2 then
				slot0_1:Merge(slot6_1, slot2, slot8_1)

				if slot0_1:CheckFinish() then
					slot0_1:OnPass()
				end
			else
				slot0_1:ShowTip()

				slot6_1.tr.localPosition = slot8_1
			end
		end)
		slot7:AddPointUpFunc(function (slot0, slot1)
			if slot0_1.dragging then
				return
			end

			slot0_1:ShowDesc(slot6_1)
		end)
	end
end

slot0_0.ShowTip = function(slot0_1)
	slot0_1:CloseTip()
	setActive(slot0_1.failedTip, true)

	slot0_1.timer = Timer.New(function ()
		slot0_1:CloseTip()
	end, 2, 1)

	slot0_1.timer:Start()
end

slot0_0.CloseTip = function(slot0)
	if slot0.timer then
		setActive(slot0.failedTip, false)
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.CheckFinish = function(slot0)
	return slot0.rect.childCount == 1
end

slot0_0.Merge = function(slot0, slot1, slot2, slot3)
	if slot2.level < slot1.level then
		slot1.tr.localPosition = slot3

		setParent(slot2.tr, slot1.tr:Find("slot"))

		slot2.tr.localPosition = Vector3.zero

		slot0:ClearEvent(slot2.tr)

		slot1.isCompletion = true
	else
		setParent(slot1.tr, slot2.tr:Find("slot"))

		slot1.tr.localPosition = Vector3.zero

		slot0:ClearEvent(slot1.tr)

		slot2.isCompletion = true
	end
end

slot2_0 = function(slot0, slot1)
	return getBounds(slot0.tr):Intersects(getBounds(slot1.tr))
end

slot3_0 = function(slot0, slot1)
	if slot0.level < slot1.level then
		return slot0.isCompletion
	else
		return slot1.isCompletion
	end
end

slot0_0.FindMatcher = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.items) do
		if (slot1.level + 1 == slot6.level or slot1.level - 1 == slot6.level) and slot3_0(slot1, slot6) and slot2_0(slot1, slot6) then
			return slot6
		end
	end

	return nil
end

slot0_0.OnPass = function(slot0)
	for slot4, slot5 in ipairs(slot0.items) do
		slot0:ClearEvent(slot5.tr)
	end

	setActive(slot0.rect, false)
	slot0:emit(FeastMediator.MAKE_TICKET, slot0.feastShip.tid)
end

slot0_0.RegisterEvent = function(slot0_1, slot1)
	onButton(slot0_1, slot0_1.back, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sendBtn, function ()
		slot0_1:Hide()
		slot0_1:emit(FeastScene.ON_SKIP_GIVE_GIFT, slot0_1.feastShip)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.feast_make_invitation_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
end

slot0_0.ShowDesc = function(slot0_1, slot1)
	local slot2
	slot0_1.isShowDesc = true
	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1.descTr)
	setActive(slot0_1.descTr, true)

	slot0_1.descNode = Object.Instantiate(slot1.tr.gameObject, slot0_1.descTr)
	slot0_1.descNode.transform.localPosition = Vector3(0, 100, 0)
	slot0_1.descTxt.text = i18n("feast_invitation_part" .. slot1.level)

	onButton(slot0_1, slot0_1.descTr, function ()
		slot0_1:HideDesc()
	end, SFX_PANEL)
end

slot0_0.HideDesc = function(slot0)
	if not slot0.isShowDesc then
		return
	end

	slot0.isShowDesc = false

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.descTr, slot0._tf)

	if slot0.descNode then
		Object.Destroy(slot0.descNode.gameObject)

		slot0.descNode = nil
	end

	setActive(slot0.descTr, false)
end

slot0_0.Clear = function(slot0)
	slot0.envelopesAnim:SetActionCallBack(nil)
	slot0:CloseTip()

	for slot4, slot5 in ipairs(slot0.items) do
		slot0:ClearEvent(slot5.tr)
	end

	slot0.items = {}

	if slot0.puzzleGo then
		Object.Destroy(slot0.puzzleGo)

		slot0.puzzleGo = nil
	end

	removeOnButton(slot0.back)

	if LeanTween.isTweening(slot0.sendBtn.gameObject) then
		LeanTween.cancel(slot0.sendBtn.gameObject)
	end

	if LeanTween.isTweening(slot0.titleTr.gameObject) then
		LeanTween.cancel(slot0.titleTr.gameObject)
	end

	slot0:HideDesc()
end

slot0_0.ClearEvent = function(slot0, slot1)
	slot2 = slot1:GetComponent(typeof(EventTriggerListener))

	slot2:AddBeginDragFunc(nil)
	slot2:AddDragFunc(nil)
	slot2:AddDragEndFunc(nil)
	slot2:AddPointUpFunc(nil)

	for slot7, slot8 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot8.raycastTarget = false
	end
end

slot0_0.Hide = function(slot0)
	Input.multiTouchEnabled = true

	slot0_0.super.Hide(slot0)
	slot0:Clear()
end

slot0_0.OnDestroy = function(slot0)
	slot0.exited = true

	slot0:Clear()

	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
