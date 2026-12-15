local slot0_0, slot1_0
slot0_0 = class("ShipBreakResultLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ShipBreakResultUI"
end

slot0_0.init = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.attrPanel = slot0._tf:Find("right_panel/top/attrs")
	slot0.rarePanel = slot0._tf:Find("right_panel/top/rare")
	slot0.paintContain = slot0._tf:Find("paint")
	slot0.qCharaContain = slot0._tf:Find("right_panel/top/q_chara")
	slot0._chat = slot0.paintContain:Find("chat")

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0._shake = slot0._tf:Find("shake_panel")
	slot0._bg = slot0._shake:Find("bg")
	slot0._paintingShadowTF = slot0._tf:Find("shadow")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)

	if slot0_1.contextData.newShip and slot0_1.contextData.oldShip then
		slot0_1:updateStatistics()
	end
end

slot1_0 = {
	"durability",
	"cannon",
	"torpedo",
	"antiaircraft",
	"air"
}

slot0_0.updateStatistics = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot18, slot20, slot21, slot23, slot25, slot26, slot15_1, slot19_1
	slot1 = slot0_1.contextData.newShip
	slot2 = slot0_1.contextData.oldShip
	slot3 = intProperties(slot1:getShipProperties())
	slot4 = intProperties(slot2:getShipProperties())
	slot5 = slot0_1.attrPanel

	for slot9, slot10 in ipairs(slot1_0) do
		slot11 = slot5:GetChild(slot9 - 1)

		setText(slot11:Find("name"), AttributeType.Type2Name(slot10))
		setText(slot11:Find("value"), slot4[slot10])
		setText(slot11:Find("value1"), slot3[slot10])

		slot12 = slot11:Find("addition")
		slot13 = slot3[slot10] - slot4[slot10]

		if slot13 == 0 then
			setActive(slot12, false)
		else
			setText(slot12, "+" .. slot13)
		end
	end

	slot6 = slot5:GetChild(5)
	slot7 = slot2:getBattleTotalExpend()
	slot8 = slot1:getBattleTotalExpend()

	setText(slot6:Find("name"), AttributeType.Type2Name(AttributeType.Expend))
	setText(slot6:Find("value"), slot7)
	setText(slot6:Find("value1"), slot8)

	slot9 = slot6:Find("addition")
	slot10 = math.abs(slot8 - slot7)

	if slot10 == 0 then
		setActive(slot9, false)
	else
		setText(slot9, "+" .. slot10)
	end

	slot11 = slot1:getStar()
	slot12 = slot2:getStar()
	slot13 = slot0_1.rarePanel:Find("stars_from")
	slot14 = slot0_1.rarePanel:Find("stars_to")

	for slot18 = 1, slot12 do
		setActive(slot13:GetChild(slot18 - 1), true)
	end

	for slot18 = 1, slot11 do
		setActive(slot14:GetChild(slot18 - 1), true)
	end

	slot0_1._loader:GetPaintingPrefab({
		slot0_1.paintContain,
		slot1:getPainting(),
		"chuanwu"
	}, true, nil)
	slot0_1._loader:GetPaintingPrefab({
		slot0_1._paintingShadowTF,
		slot1:getPainting(),
		"chuanwu"
	}, true, function ()
		local slot0, slot2, slot3
		slot0 = findTF(slot0_1._paintingShadowTF, "fitter"):GetChild(0)
		slot0:GetComponent("Image").color = Color.New(0, 0, 0)
		slot2 = findTF(slot0, "layers")

		if not IsNil(slot2) then
			for slot7, slot8 in ipairs(slot2:GetComponentsInChildren(typeof(Image)):ToTable()) do
				slot8.color = Color.New(0, 0, 0)
			end
		end

		slot3 = findTF(slot0, "face")

		if not IsNil(slot3) then
			slot3:GetComponent("Image").color = Color.New(0, 0, 0)
		end
	end)

	slot15_1 = slot1:getPrefab()

	pg.UIMgr.GetInstance():LoadingOn()

	slot16 = SpineAnimChar.New()

	slot16:SetPaint(slot15_1)
	slot16:Load(true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.shipPrefab = slot15_1
		slot0_1.shipModel = slot0

		slot0:SetLocalScale(Vector3(1, 1, 1))
		slot0:SetParent(slot0_1.qCharaContain)
		slot0:SetAction("stand", 0)
	end)
	LoadSpriteAsync("newshipbg/bg_" .. slot1:rarity2bgPrintForGet(), "", function (slot0)
		setImageSprite(slot0_1._tf, slot0, false)
	end)

	slot18, slot19_1, slot20 = ShipWordHelper.GetWordAndCV(slot1:getSkinId(), ShipWordHelper.WORD_TYPE_UPGRADE, nil, nil, slot1:getCVIntimacy())

	setWidgetText(slot0_1._chat, slot20)

	slot21 = slot0_1._chat:Find("Text"):GetComponent(typeof(Text))
	slot21.alignment = CHAT_POP_STR_LEN < #slot21.text and TextAnchor.MiddleLeft or TextAnchor.MiddleCenter
	slot0_1._chat.transform.localScale = Vector3(0, 0, 1)
	slot0_1.delayTId = LeanTween.delayedCall(0.6, System.Action(function ()
		SetActive(slot0_1._chat, true)
		LeanTween.scale(rtf(slot0_1._chat), Vector3.New(1, 1, 1), 0.3):setEase(LeanTweenType.easeOutBack)
		slot0_1:voice(slot19_1)
	end)).id
	slot23 = slot1
	slot25 = slot23:isMetaShip()

	LoadSpriteAsync("newshipbg/bg_" .. slot23:rarity2bgPrintForGet(), "", function (slot0)
		setImageSprite(slot0_1._bg, slot0)
	end)

	if slot23:isBluePrintShip() then
		if slot0_1.metaBg then
			setActive(slot0_1.metaBg, false)
		end

		if not slot0_1.requestDesign or slot0_1.designName ~= "raritydesign" .. slot23:getRarity() then
			if slot0_1.requestDesign then
				slot0_1._loader:CancelRequest(slot0_1.requestDesign)

				slot0_1.requestDesign = nil
			end

			slot0_1.designName = "raritydesign" .. slot23:getRarity()
			slot26 = slot0_1._loader
			slot0_1.requestDesign = slot26:GetPrefab("ui/" .. slot0_1.designName, "", true, function (slot0)
				slot0_1.designBg = slot0

				slot0.transform:SetParent(slot0_1._shake, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetSiblingIndex(1)
				setActive(slot0, true)
			end)
		elseif slot0_1.designBg then
			setActive(slot0_1.designBg, true)
		end
	elseif slot25 then
		if slot0_1.designBg then
			setActive(slot0_1.designBg, false)
		end

		if not slot0_1.requestMeta or slot0_1.metaName ~= "raritymeta" .. slot23:getRarity() then
			if slot0_1.requestMeta then
				slot0_1._loader:CancelRequest(slot0_1.requestMeta)

				slot0_1.requestMeta = nil
			end

			slot0_1.metaName = "raritymeta" .. slot23:getRarity()
			slot26 = slot0_1._loader
			slot0_1.requestMeta = slot26:GetPrefab("ui/" .. slot0_1.metaName, "", true, function (slot0)
				slot0_1.metaBg = slot0

				slot0.transform:SetParent(slot0_1._shake, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetSiblingIndex(1)
				setActive(slot0, true)
			end)
		elseif slot0_1.metaBg then
			setActive(slot0_1.metaBg, true)
		end
	else
		if slot0_1.designBg then
			setActive(slot0_1.designBg, false)
		end

		if slot0_1.metaBg then
			setActive(slot0_1.metaBg, false)
		end
	end

	slot0_1._loader:GetPrefab("ui/tupo_" .. slot23:getRarity(), "", true, function (slot0)
		slot0.transform:SetParent(slot0_1._tf, false)

		slot0.transform.localPosition = Vector3(1, 1, 1)
		slot0.transform.localScale = Vector3(1, 1, 1)

		slot0.transform:SetSiblingIndex(4)
		setActive(slot0, true)
	end)

	slot26 = slot0_1._loader

	slot26:GetPrefab("ui/" .. (slot23:isMetaShip() and "tupo_meta" or "tupo"), "", true, function (slot0)
		slot0.transform:SetParent(slot0_1._tf, false)

		slot0.transform.localPosition = Vector3(1, 1, 1)
		slot0.transform.localScale = Vector3(1, 1, 1)

		slot0.transform:SetAsLastSibling()
		setActive(slot0, true)
	end)
end

slot0_0.voice = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:stopVoice()
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1)

	slot0._currentVoice = slot1
end

slot0_0.stopVoice = function(slot0)
	if slot0._currentVoice then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0._currentVoice)
	end

	slot0._currentVoice = nil
end

slot0_0.recycleSpineChar = function(slot0)
	if slot0.shipPrefab and slot0.shipModel then
		slot0.shipModel:Dispose()

		slot0.shipPrefab = nil
		slot0.shipModel = nil
	end
end

slot0_0.willExit = function(slot0)
	if slot0.delayTId then
		LeanTween.cancel(slot0.delayTId)
	end

	slot0:recycleSpineChar()
	slot0:stopVoice()

	if slot0.loadedCVBankName then
		pg.CriMgr.UnloadCVBank(slot0.loadedCVBankName)

		slot0.loadedCVBankName = nil
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
