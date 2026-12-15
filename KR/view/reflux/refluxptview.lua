slot0 = class("RefluxPTView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "RefluxPTUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
end

slot0.OnDestroy = function(slot0)
end

slot0.OnBackPress = function(slot0)
	slot0:Hide()
end

slot0.initData = function(slot0)
	slot0.refluxProxy = getProxy(RefluxProxy)
end

slot0.initUI = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1.nextBtn = slot0_1._tf:Find("NextBtn")
	slot0_1.countText = slot0_1._tf:Find("PTCount")
	slot1 = slot0_1.countText:GetComponent(typeof(Text))
	slot1.material = Object.Instantiate(slot1.material)
	slot0_1.faceSpriteList = {}
	slot2 = slot0_1._tf:Find("Face")

	for slot6 = 0, slot2.childCount - 1 do
		table.insert(slot0_1.faceSpriteList, getImageSprite(slot2:GetChild(slot6)))
	end

	slot3 = slot0_1._tf
	slot0_1.scrollViewTF = slot3:Find("ScrollRect")
	slot0_1.viewportTF = slot0_1.scrollViewTF
	slot3 = slot0_1._tf
	slot0_1.tpl = slot3:Find("StepTpl")
	slot3 = slot0_1._tf
	slot0_1.tplContainerTF = slot3:Find("ScrollRect/Container")
	slot0_1.stepUIIList = UIItemList.New(slot0_1.tplContainerTF, slot0_1.tpl)
	slot3 = slot0_1.stepUIIList

	slot3:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTpl(slot2, slot1 + 1)
		end
	end)
end

slot0.updateData = function(slot0)
end

slot0.updateUI = function(slot0)
	slot0:updateTplList()
	slot0:ScrollPt(slot0.refluxProxy.ptStage - 1)
	setText(slot0.countText, slot0.refluxProxy.ptNum)
end

slot0.updateOutline = function(slot0)
	slot1 = slot0.countText:GetComponent(typeof(Text))
	slot1.material = Object.Instantiate(slot1.material)
end

slot0.updateTpl = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot14, slot15, slot16, slot17, slot19, slot21, slot22, slot23
	slot3 = slot1:Find("item")
	slot5 = slot3:Find("text_unlock")
	slot6 = slot3:Find("text_pt")
	slot7 = slot1:Find("checked")
	slot8 = slot1:Find("face")
	slot9 = slot1:Find("progress")
	slot10 = slot9:Find("text")
	slot11 = slot9:Find("Fill Area")
	slot12 = slot1:Find("achieve")
	slot14 = slot0_1.refluxProxy.ptNum
	slot15 = pg.return_pt_template[slot2_1].pt_require
	slot16 = slot0_1.refluxProxy.ptStage + 1
	slot17 = slot0_1.refluxProxy.ptStage

	updateDrop(slot3:Find("award"), slot0_1:getAwardForShow(slot2_1), {
		Q = true
	})
	setText(slot5, i18n("reflux_word_2"))
	setText(slot6, slot15 .. "PT")
	setActive(slot7, slot2_1 < slot16)

	slot19 = slot2_1 < slot16 and Color.gray
	slot19 = slot19 or Color.white

	for slot24, slot25 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot25.color = slot19
	end

	setImageColor(slot3, slot19)

	slot21, slot22 = slot0_1:getPTMinAndMax(slot2_1)
	slot9.sizeDelta = Vector2(125, 20)

	setSlider(slot9, slot21, slot22, slot14)
	setActive(slot11, slot21 < slot14)
	setText(slot10, slot15 .. "PT")

	slot23 = slot2_1 == slot16 and slot15 <= slot14

	setActive(slot12, slot23)

	if slot23 then
		onButton(slot0_1, slot1, function ()
			slot0_1:onStepClick(slot2_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end

	setImageSprite(slot8, slot0_1.faceSpriteList[(slot2_1 - 1) % 10 + 1])
end

slot0.updateTplList = function(slot0)
	slot0.stepUIIList:align(#pg.return_pt_template.all)
end

slot0.updateAfterServer = function(slot0)
	local slot1, slot2, slot3
	slot1 = #pg.return_pt_template.all
	slot2 = slot0.refluxProxy.ptStage + 1
	slot3 = slot2 - 1

	if slot2 <= slot1 and slot2 >= 1 then
		slot0:updateTpl(slot0.tplContainerTF:GetChild(slot2 - 1), slot2)
	end

	if slot3 <= slot1 and slot3 >= 1 then
		slot0:updateTpl(slot0.tplContainerTF:GetChild(slot3 - 1), slot3)
	end

	slot0:ScrollPt(slot0.refluxProxy.ptStage - 1)
end

slot0.ScrollPt = function(slot0, slot1, slot2, slot3)
	slot4 = slot0.tplContainerTF:GetComponent(typeof(HorizontalLayoutGroup))
	slot5 = slot0.tpl:GetComponent(typeof(LayoutElement))
	slot0.scrollViewTF:GetComponent(typeof(ScrollRect)).horizontalNormalizedPosition = math.clamp(math.max(slot1 * (slot5.preferredWidth + slot4.spacing) - slot0.viewportTF.rect.width * 0.5 + slot5.preferredWidth, 0) / (slot0.tplContainerTF.childCount * slot5.preferredWidth + (slot0.tplContainerTF.childCount - 1) * slot4.spacing - slot0.viewportTF.rect.width), 0, 1)
end

slot0.onStepClick = function(slot0, slot1)
	local slot2, slot7
	slot2 = function()
		pg.m02:sendNotification(GAME.REFLUX_GET_PT_AWARD)
	end

	slot3 = slot0:getAwardForShow(slot1)
	slot3[1] = slot3.type
	slot3[2] = slot3.id
	slot3[3] = slot3.count
	slot5, slot6 = Task.StaticJudgeOverflow(false, false, false, true, true, {
		slot3
	})

	if slot5 then
		slot7 = pg.MsgboxMgr.GetInstance()

		slot7:ShowMsgBox({
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("award_max_warning"),
			items = slot6,
			onYes = slot2
		})
	else
		slot2()
	end
end

slot0.getAwardForShow = function(slot0, slot1)
	local slot2, slot4
	slot2 = pg.return_pt_template[slot1]
	slot4 = slot0.refluxProxy.returnLV
	slot5 = nil

	for slot9, slot10 in ipairs(slot2.level) do
		slot12 = slot10[2]

		if slot10[1] <= slot4 and slot4 <= slot12 then
			slot5 = slot9
		end
	end

	slot7 = slot2.award_display[slot5]

	return {
		type = slot7[1],
		id = slot7[2],
		count = slot7[3]
	}
end

slot0.getPTMinAndMax = function(slot0, slot1)
	local slot6
	slot2, slot3 = nil
	slot6 = pg.return_pt_template[slot1 - 1]

	return (not slot6 or slot6.pt_require) and 0, pg.return_pt_template[slot1].pt_require
end

slot0.isAnyPTCanGetAward = function()
	local slot1, slot2
	slot1 = getProxy(RefluxProxy)
	slot2 = slot1.ptStage + 1

	if #pg.return_pt_template.all >= slot2 then
		return pg.return_pt_template[slot2].pt_require <= slot1.ptNum
	else
		return false
	end
end

return slot0
