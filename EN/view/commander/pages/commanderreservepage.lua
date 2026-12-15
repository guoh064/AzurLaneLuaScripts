local slot0_0
slot0_0 = class("CommanderReservePage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderReserveUI"
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.bg1 = slot0_1._tf:Find("frame/bg1")

	setActive(slot0_1.bg1, true)

	slot0_1.minusBtn = slot0_1.bg1:Find("count/min")
	slot0_1.addBtn = slot0_1.bg1:Find("count/add")
	slot0_1.countTxt = slot0_1.bg1:Find("count/Text"):GetComponent(typeof(Text))
	slot0_1.consumeTxt = slot0_1.bg1:Find("price/Text"):GetComponent(typeof(Text))
	slot0_1.totalTxt = slot0_1.bg1:Find("price_all/Text"):GetComponent(typeof(Text))
	slot0_1.firstTip = slot0_1.bg1:Find("firstTip")
	slot0_1.confirmBtn = slot0_1.bg1:Find("Button")
	slot0_1.maxBtn = slot0_1.bg1:Find("max")
	slot0_1.bg2 = slot0_1._tf:Find("frame/bg2")
	slot0_1.box1 = slot0_1.bg2:Find("boxes/1"):GetComponent(typeof(Image))
	slot0_1.box2 = slot0_1.bg2:Find("boxes/2"):GetComponent(typeof(Image))
	slot0_1.box3 = slot0_1.bg2:Find("boxes/3"):GetComponent(typeof(Image))
	slot0_1.box4 = slot0_1.bg2:Find("boxes/4"):GetComponent(typeof(Image))
	slot0_1.skipBtn = slot0_1.bg2:Find("Button")
	slot0_1.animtion = slot0_1.bg2:GetComponent(typeof(Animation))
	slot0_1.aniEvt = slot0_1.bg2:GetComponent(typeof(DftAniEvent))
	slot0_1.boxes = slot0_1.bg2:Find("boxes")
	slot0_1.closeBg = slot0_1._tf:Find("bg")
	slot0_1.boxTF = slot0_1.bg2:Find("box")
	slot0_1.boxMove = slot0_1.bg2:Find("boxMove")
	slot0_1.tweenList = {}

	setActive(slot0_1.bg2, false)

	slot0_1.skip = false
	slot0_1.block = false

	onButton(slot0_1, slot0_1.closeBg, function ()
		if slot0_1.block then
			return
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	pressPersistTrigger(slot0_1.minusBtn, 0.5, function (slot0)
		if slot0_1.currCnt == 1 then
			slot0()

			return
		end

		slot0_1.currCnt = slot0_1.currCnt - 1

		slot0_1:updateValue()
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.addBtn, 0.5, function (slot0)
		if slot0_1.currCnt > CommanderConst.MAX_GETBOX_CNT - slot0_1.count - 1 then
			slot0()

			return
		end

		slot0_1.currCnt = slot0_1.currCnt + 1

		slot0_1:updateValue()
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0_1, slot0_1.skipBtn, function ()
		slot0_1.skip = true

		slot0_1.animtion:Stop()
		slot0_1:endAnim()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		local slot1, slot2, slot3
		slot1 = getProxy(PlayerProxy):getRawData():getResById(1)
		slot2 = 0
		slot3 = 0

		for slot8 = slot0_1.count, slot0_1.count + CommanderConst.MAX_GETBOX_CNT - slot0_1.count - 1 do
			if slot1 < slot3 + CommanderConst.getBoxComsume(slot8) then
				break
			else
				slot2 = slot2 + 1
			end
		end

		slot0_1.currCnt = math.max(1, slot2)

		slot0_1:updateValue()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.currCnt > 0 then
			slot0_1.skip = false

			slot0_1:OnConfirm(slot0_1.total, slot0_1.currCnt)
		end
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("frame/bg1/tip"), i18n("commander_build_rate_tip"))
	setText(slot0_1._tf:Find("frame/bg1/label"), i18n("commander_get_box_tip"))
	setText(slot0_1._tf:Find("frame/bg1/label1"), i18n("commander_total_gold"))
	setText(slot0_1._tf:Find("frame/bg1/Text"), i18n("commander_get_box_tip_1"))
end

slot0_0.OnConfirm = function(slot0_1, slot1, slot2_1)
	local slot3, slot6
	slot3 = getProxy(PlayerProxy):getRawData()

	if slot3.gold < slot1 then
		slot6 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

		slot0_1:GoShoppingMsgBox(slot6, ChargeScene.TYPE_ITEM, {
			{
				59001,
				slot1 - slot3.gold,
				slot1
			}
		})

		return
	end

	slot0_1.contextData.msgBox:ExecuteAction("Show", {
		content = i18n(slot1 <= 0 and "commander_get_1" or "commander_get", slot1, slot2_1),
		onYes = function ()
			slot0_1:emit(CommanderCatMediator.RESERVE_BOX, slot2_1)
		end
	})
end

slot0_0.GoShoppingMsgBox = function(slot0, slot1, slot2_1, slot3_1)
	local slot4
	if slot3_1 then
		slot4 = ""

		for slot8, slot9 in ipairs(slot3_1) do
			slot4 = slot4 .. i18n(slot9[1] == 59001 and "text_noRes_info_tip" or "text_noRes_info_tip2", Item.getConfigData(slot9[1]).name, slot9[2])

			if slot8 < #slot3_1 then
				slot4 = slot4 .. i18n("text_noRes_info_tip_link")
			end
		end

		if slot4 ~= "" then
			slot1 = slot1 .. "\n" .. i18n("text_noRes_tip", slot4)
		end
	end

	slot4 = pg.MsgboxMgr.GetInstance()

	slot4:ShowMsgBox({
		parent = rtf(pg.UIMgr.GetInstance().OverlayToast),
		content = slot1,
		onYes = function ()
			gotoChargeScene(slot2_1, slot3_1)
		end
	})
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1:bind(CommanderCatScene.MSG_RESERVE_BOX, function (slot0, slot1)
		slot0_1:OnReserveDone(slot1)
	end)
end

slot0_0.OnReserveDone = function(slot0_1, slot1_1)
	slot0_1.block = true

	seriesAsync({
		function (slot0)
			slot0_1:PlayAnim(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:Update()
			slot0_1:emit(BaseUI.ON_AWARD, {
				items = slot1_1
			})
			slot0()
		end
	}, function ()
		slot0_1.block = false
	end)
end

slot0_0.updateValue = function(slot0)
	local slot1
	slot0.countTxt.text = slot0.currCnt
	slot1 = slot0.count + slot0.currCnt - 1
	slot0.consumeTxt.text = CommanderConst.getBoxComsume(slot1)
	slot0.total = 0

	for slot6 = slot0.count, slot1 do
		slot0.total = slot0.total + CommanderConst.getBoxComsume(slot6)
	end

	slot0.totalTxt.text = getProxy(PlayerProxy):getRawData().gold < slot0.total and "<color=" .. COLOR_RED .. ">" .. slot0.total .. "</color>" or slot0.total
end

slot0_0.Update = function(slot0)
	slot0.count = getProxy(CommanderProxy):getBoxUseCnt()
	slot0.currCnt = 1
	slot0.total = 0

	slot0:updateValue()
	setActive(slot0.firstTip, slot0.count <= 0)
	slot0:Show()
end

slot0_0.endAnim = function(slot0)
	setActive(slot0.bg1, true)
	setActive(slot0.bg2, false)

	for slot4 = 0, slot0.boxMove.childCount - 1 do
		Destroy(slot0.boxMove:GetChild(slot4))
	end

	for slot4, slot5 in ipairs(slot0.tweenList) do
		if slot5 then
			LeanTween.cancel(slot5)
		end
	end

	slot0.tweenList = {}
	slot0.skip = false

	if slot0.callback then
		slot0.callback()

		slot0.callback = nil
	end
end

slot0_0.PlayAnim = function(slot0_1, slot1_1, slot2)
	local slot5
	assert(slot2)

	slot0_1.callback = slot2

	setActive(slot0_1.bg1, false)
	setActive(slot0_1.bg2, true)
	setActive(slot0_1.boxes, true)

	if slot0_1.skip then
		slot0_1:endAnim()
	else
		local slot3_1, slot4_1
		slot3_1 = slot0_1.animtion

		slot3_1:Play("reserve")

		slot3_1 = 0
		slot4_1 = 0
		slot5 = slot0_1.aniEvt

		slot5:SetTriggerEvent(function (slot0)
			for slot4, slot5_2 in ipairs(slot1_1) do
				slot3_1 = slot3_1 + slot4
			end

			for slot4, slot5_2 in ipairs(slot1_1) do
				for slot9 = 1, slot5_2.count do
					table.insert(slot0_1.tweenList, LeanTween.delayedCall(0.2 + 1 * slot4_1 + 1 * (slot9 - 1), System.Action(function ()
						slot0_1:playBoxMove(slot5_2)
					end)).uniqueId)
				end

				slot4_1 = slot4_1 + slot5_2.count
			end

			table.insert(slot0_1.tweenList, LeanTween.delayedCall(0.2 + 1 * (slot4_1 - 1), System.Action(function ()
				setActive(slot0_1.boxes, false)
			end)).uniqueId)
			table.insert(slot0_1.tweenList, LeanTween.delayedCall(0.2 + 1 * (slot4_1 - 1) + 2, System.Action(function ()
				slot0_1:endAnim()
			end)).uniqueId)
		end)
	end
end

slot0_0.Show = function(slot0)
	setActive(slot0._tf, true)
	setActive(slot0.bg1, true)
	setActive(slot0.bg2, false)

	slot0.skip = false

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.playBoxMove = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = cloneTplTo(slot0.boxTF, slot0.boxMove)

	if slot1.id == 20011 then
		slot2_1:GetComponent(typeof(Image)).sprite = slot0.box1.sprite
	elseif slot1.id == 20012 then
		slot2_1:GetComponent(typeof(Image)).sprite = slot0.box2.sprite
	elseif slot1.id == 20013 then
		slot2_1:GetComponent(typeof(Image)).sprite = slot0.box3.sprite
	end

	slot3 = slot2_1:GetComponent(typeof(DftAniEvent))

	slot3:SetEndEvent(function ()
		Destroy(go(slot2_1))
	end)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
