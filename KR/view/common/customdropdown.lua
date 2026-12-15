local slot0_0
slot0_0 = class("CustomDropdown", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IndexDropdownUI"
end

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)

	slot0.tag = slot4
	slot0.virtualBtn = slot5
	slot0.virtualBtnTitle = findTF(slot0.virtualBtn, "Image")
	slot0.virtualBtnDropdownSign = findTF(slot0.virtualBtn, "dropdown")
	slot0.setting = slot0.contextData.customPanels[slot0.tag]
	slot0.mode = slot0.setting.mode or CustomIndexLayer.Mode.OR
	slot0.options = slot0.setting.options
	slot0.names = slot0.setting.names

	slot0:UpdateVirtualBtn()
end

slot0_0.UpdateVirtualBtn = function(slot0)
	slot0.contextData.indexDatas[slot0.tag] = slot0.contextData.indexDatas[slot0.tag] or slot0.options[1]
	slot0.preIndex = table.indexof(slot0.options, slot0.contextData.indexDatas[slot0.tag])

	setText(slot0.virtualBtnTitle, i18n(slot0.names[slot0.preIndex]))
end

slot0_0.OnInit = function(slot0_1)
	local slot2, slot7, slot8, slot9
	slot0_1.btnTpl = slot0_1._tf:Find("resource/tpl")
	slot0_1.btnList = {}
	slot0_1.greySprite = slot0_1._tf:Find("resource/grey"):GetComponent(typeof(Image)).sprite
	slot0_1.yellowSprite = slot0_1._tf:Find("resource/yellow"):GetComponent(typeof(Image)).sprite
	slot0_1.mainBtn = tf(instantiate(slot0_1.btnTpl))
	slot0_1.mainTitle = slot0_1.mainBtn:Find("Image")

	setImageSprite(slot0_1.mainBtn, slot0_1.yellowSprite)
	setParent(slot0_1.mainBtn, slot0_1._tf)
	setActive(slot0_1.mainBtn, true)

	slot0_1.mainBtn:Find("dropdown").localEulerAngles = Vector3.New(0, 0, 0)

	onButton(slot0_1, slot0_1.mainBtn, function ()
		slot0_1:Hide()
	end)
	onButton(slot0_1, slot0_1._tf:Find("mask"), function ()
		slot0_1:Hide()
	end)

	slot0_1.attrs = slot0_1._tf:Find("Attrs")
	slot2 = GetComponent(slot0_1.attrs, typeof(GridLayoutGroup))

	if #slot0_1.options > 6 then
		slot2.constraintCount = 2
	else
		slot2.constraintCount = 1
	end

	for slot6_1 = 1, #slot0_1.options do
		slot7 = slot0_1.options[slot6_1]

		if slot6_1 ~= 1 then
			slot8 = tf(instantiate(slot0_1.btnTpl))
			slot9 = slot8:Find("Image")
			go(slot8).name = i18n(slot0_1.names[slot6_1])

			setActive(slot8, true)
			setActive(slot8:Find("dropdown"), false)
			setText(slot9, i18n(slot0_1.names[slot6_1]))
			setParent(slot8, slot0_1.attrs)
			onButton(slot0_1, slot8, function ()
				slot0_1:UpdateData(slot6_1)
				slot0_1:UpdateBtnState()
			end, SFX_UI_TAG)
			table.insert(slot0_1.btnList, slot8)
		end
	end

	slot0_1:SelectLast()
end

slot0_0.SelectLast = function(slot0)
	slot0:UpdateBtnState()
end

slot0_0.UpdateData = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.contextData.indexDatas[slot0.tag]
	slot3 = bit.band(slot2, slot0.options[slot1]) > 0

	if slot0.mode == CustomIndexLayer.Mode.AND then
		if slot3 then
			slot0.contextData.indexDatas[slot0.tag] = slot2 - slot0.options[slot1]
		else
			slot0.contextData.indexDatas[slot0.tag] = bit.bxor(slot2, slot0.options[slot1])
		end
	elseif slot0.mode == CustomIndexLayer.Mode.OR then
		if slot2 ~= slot0.options[1] and slot3 then
			slot0.contextData.indexDatas[slot0.tag] = slot2 - slot0.options[slot1]
		else
			slot0.contextData.indexDatas[slot0.tag] = slot0.options[slot1]
		end

		if slot0.contextData.indexDatas[slot0.tag] == 0 then
			slot0.contextData.indexDatas[slot0.tag] = slot0.options[1]
		end
	end
end

slot0_0.UpdateBtnState = function(slot0_1)
	local slot1, slot2, slot8
	slot1 = function(slot0)
		setText(slot0_1.mainTitle, i18n(slot0_1.names[slot0]))
		setText(slot0_1.virtualBtnTitle, i18n(slot0_1.names[slot0]))
	end

	if slot0_1.mode == CustomIndexLayer.Mode.AND then
		if slot0_1.contextData.indexDatas[slot0_1.tag] == slot0_1.options[1] then
			for slot5, slot6 in ipairs(slot0_1.btnList) do
				setImageSprite(slot6, slot0_1.greySprite)
			end
		else
			for slot5, slot6 in ipairs(slot0_1.btnList) do
				setImageSprite(slot6, bit.band(slot0_1.contextData.indexDatas[slot0_1.tag], slot0_1.options[slot5 + 1]) > 0 and slot0_1.yellowSprite or slot0_1.greySprite)
			end
		end

		slot1(1)
	elseif slot0_1.mode == CustomIndexLayer.Mode.OR then
		slot2 = false

		for slot6, slot7 in ipairs(slot0_1.btnList) do
			slot8 = slot0_1.options[slot6 + 1] == slot0_1.contextData.indexDatas[slot0_1.tag]

			setImageSprite(slot7, slot8 and slot0_1.yellowSprite or slot0_1.greySprite)

			if slot8 then
				slot2 = true

				slot1(slot6 + 1)
			end
		end

		if not slot2 then
			slot1(1)
		end
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0.attrs.localPosition = slot1
	slot0.mainBtn.anchoredPosition = slot0.attrs.anchoredPosition
	slot0.attrs.anchoredPosition = slot0.attrs.anchoredPosition + Vector2.New(0, -45)

	setActive(slot0._tf, true)
	setActive(slot0.virtualBtnDropdownSign, false)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	setActive(slot0.virtualBtnDropdownSign, true)
end

slot0_0.OnDestroy = function(slot0)
	slot0.btnList = nil
end

return slot0_0
