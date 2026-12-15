local slot0_0
slot0_0 = class("CustomIndexLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CustomIndexUI"
end

slot0_0.Mode = {
	OR = 2,
	AND = 1,
	NUM = 3
}

slot0_0.init = function(slot0)
	slot0.panel = slot0._tf:Find("index_panel")
	slot0.layout = slot0.panel:Find("layout")
	slot0.contianer = slot0.layout:Find("container")

	eachChild(slot0.contianer, function (slot0)
		setActive(slot0, false)
	end)

	slot0.panelTemplate = slot0.layout:Find("container/Template")
	slot0.displayList = {}
	slot0.typeList = {}
	slot0.btnConfirm = slot0.panel:Find("layout/btns/ok")
	slot0.btnCancel = slot0.panel:Find("layout/btns/cancel")

	setText(slot0.btnConfirm:Find("Image"), i18n("text_confirm"))
	setText(slot0.btnCancel:Find("Image"), i18n("text_cancel"))

	slot0.greySprite = slot0.panel:Find("resource/grey"):GetComponent(typeof(Image)).sprite
	slot0.blueSprite = slot0.panel:Find("resource/blue"):GetComponent(typeof(Image)).sprite
	slot0.yellowSprite = slot0.panel:Find("resource/yellow"):GetComponent(typeof(Image)).sprite
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		if slot0_1.contextData.callback then
			slot0_1.contextData.callback(slot0_1.contextData.indexDatas)

			slot0_1.contextData.callback = nil
		end

		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnCancel, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.panel:Find("btn"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	slot0_1:DoEnterAnimation()
	setText(slot0_1.panel:Find("layout/tip"), slot0_1.contextData.tip or "")
	slot0_1:InitGroup()
	slot0_1:BlurPanel()
end

slot0_0.DoEnterAnimation = function(slot0)
	slot0.panel.localScale = Vector3.zero

	LeanTween.scale(slot0.panel, Vector3(1, 1, 1), 0.2)
end

slot0_0.BlurPanel = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.InitGroup = function(slot0)
	slot0.onInit = true
	slot0.contextData.indexDatas = slot0.contextData.indexDatas or {}
	slot0.dropdownDic = {}
	slot0.updateList = {}
	slot0.simpleDropdownDic = {}

	for slot4, slot5 in pairs(slot0.contextData.groupList) do
		if slot5.dropdown then
			slot0:InitDropdown(slot5)
		else
			slot0:InitCustoms(slot5)
		end
	end

	for slot4, slot5 in ipairs(slot0.updateList) do
		slot5()
	end

	if slot0.contextData.customPanels.minHeight then
		GetOrAddComponent(slot0.layout, typeof(LayoutElement)).minHeight = slot0.contextData.customPanels.minHeight
	end

	if slot0.contextData.customPanels.layoutPos then
		setLocalPosition(slot0.layout, slot0.contextData.customPanels.layoutPos)
	end

	slot0.onInit = false
end

slot0_0.InitDropdown = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1.tags
	slot3 = tf(Instantiate(slot0_1.panelTemplate))

	setParent(slot3, slot0_1.contianer, false)
	setActive(slot3, true)

	slot4 = slot0_0.Clone2Full(slot3:Find("bg"), #slot2)
	go(slot3).name = slot1.titleTxt

	setText(slot3:Find("title/Image"), i18n(slot1.titleTxt))
	setText(slot3:Find("title/Image/Image_en"), i18n(slot1.titleENTxt))

	slot3:Find("bg"):GetComponent(typeof(ScrollRect)).enabled = false

	for slot9, slot10 in ipairs(slot2) do
		local slot11_1, slot12_1
		slot11_1 = slot4[slot9]

		setActive(slot11_1:Find("dropdown"), true)

		slot12_1 = CustomDropdown.New(slot0_1.panel, slot0_1.event, slot0_1.contextData, slot10, slot11_1)

		onButton(slot0_1, slot11_1, function ()
			local slot0
			slot0 = slot0_1.panel:InverseTransformPoint(slot11_1.position)

			if not slot12_1:GetLoaded() then
				slot12_1:Load()
			end

			slot12_1:ActionInvoke("Show", slot0)
		end)

		slot0_1.dropdownDic[slot10] = slot12_1
	end
end

slot0_0.InitCustoms = function(slot0_1, slot1)
	local slot4, slot12, slot2_1, slot3_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot2_1 = slot1.tags[1]
	slot3_1 = slot0_1.contextData.customPanels[slot2_1]
	slot4 = tf(Instantiate(slot0_1.panelTemplate))

	setParent(slot4, slot0_1.contianer, false)
	setActive(slot4, true)

	go(slot4).name = slot1.titleTxt

	setText(slot4:Find("title/Image"), i18n(slot1.titleTxt))
	setText(slot4:Find("title/Image/Image_en"), i18n(slot1.titleENTxt))

	slot4:Find("bg"):GetComponent(typeof(ScrollRect)).enabled = false
	slot6_1 = slot3_1.options
	slot7_1 = slot3_1.mode
	slot7_1 = slot7_1 or slot0_0.Mode.OR
	slot8_1 = 0
	slot9_1 = slot3_1.blueSeleted and slot0_1.blueSprite or slot0_1.yellowSprite

	for slot13, slot14 in ipairs(slot6_1) do
		local slot15_1
		slot15_1 = bit.bor(slot14, slot8_1)
		slot8_1 = slot15_1
	end

	slot0_1.contextData.indexDatas[slot2_1] = slot0_1.contextData.indexDatas[slot2_1] or slot6_1[1]
	slot10_1 = nil
	slot11_1 = slot0_0.Clone2Full(slot4:Find("bg"), #slot6_1)

	for slot15_1, slot16 in ipairs(slot11_1) do
		local slot17_1
		slot17_1 = slot6_1[slot15_1]

		setText(findTF(slot16, "Image"), i18n(slot3_1.names[slot15_1]))
		slot0_1:UpdateBtnStyle(slot16, slot0_1.greySprite)
		onButton(slot0_1, slot16, function ()
			switch(slot7_1, {
				[slot0_0.Mode.AND] = function ()
					if slot15_1 == 1 or slot0_1.contextData.indexDatas[slot2_1] == slot6_1[1] then
						slot0_1.contextData.indexDatas[slot2_1] = slot17_1
					else
						slot0_1.contextData.indexDatas[slot2_1] = bit.bxor(slot0_1.contextData.indexDatas[slot2_1], slot17_1)
					end

					if slot0_1.contextData.indexDatas[slot2_1] == 0 or slot0_1.contextData.indexDatas[slot2_1] == slot8_1 then
						slot0_1.contextData.indexDatas[slot2_1] = slot6_1[1]
					end
				end,
				[slot0_0.Mode.OR] = function ()
					if slot3_1.isSort then
						slot0_1.contextData.indexDatas[slot2_1] = slot17_1
					else
						slot0_1.contextData.indexDatas[slot2_1] = slot17_1 == slot0_1.contextData.indexDatas[slot2_1] and slot6_1[1] or slot17_1
					end
				end,
				[slot0_0.Mode.NUM] = function ()
					local slot0, slot1
					slot0 = slot0_1.contextData.indexDatas[slot2_1]
					slot1 = 0

					while slot0 > 0 do
						slot1 = slot1 + 1
						slot0 = bit.band(slot0, slot0 - 1)
					end

					if slot1 < slot3_1.num or bit.band(slot0_1.contextData.indexDatas[slot2_1], slot17_1) > 0 then
						slot0_1.contextData.indexDatas[slot2_1] = bit.bxor(slot0_1.contextData.indexDatas[slot2_1], slot17_1)
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_share_exceedlimit"))
					end
				end
			})
			slot10_1()
		end, SFX_UI_TAG)
	end

	slot10_1 = function()
		switch(slot7_1, {
			[slot0_0.Mode.AND] = function ()
				local slot5, slot6, slot7, slot8, slot9, slot10
				if slot0_1.contextData.indexDatas[slot2_1] == slot6_1[1] then
					for slot3, slot4 in ipairs(slot11_1) do
						slot5 = slot6_1[slot3] == slot6_1[1]
						slot6 = findTF(slot4, "Image")
						slot7 = slot0_1
						slot8 = slot7
						slot7 = slot7.UpdateBtnStyle
						slot9 = slot4
						slot10 = slot5 and slot9_1

						slot7(slot8, slot9, slot10 or slot0_1.greySprite)
					end
				else
					for slot3, slot4 in ipairs(slot11_1) do
						slot5 = slot6_1[slot3] ~= slot6_1[1] and bit.band(slot0_1.contextData.indexDatas[slot2_1], slot6_1[slot3]) > 0
						slot6 = findTF(slot4, "Image")
						slot7 = slot0_1
						slot8 = slot7
						slot7 = slot7.UpdateBtnStyle
						slot9 = slot4
						slot10 = slot5 and slot9_1

						slot7(slot8, slot9, slot10 or slot0_1.greySprite)
					end
				end
			end,
			[slot0_0.Mode.OR] = function ()
				local slot5, slot6, slot7, slot8, slot9, slot10
				for slot3, slot4 in ipairs(slot11_1) do
					slot5 = slot6_1[slot3] == slot0_1.contextData.indexDatas[slot2_1]
					slot6 = findTF(slot4, "Image")
					slot7 = slot0_1
					slot8 = slot7
					slot7 = slot7.UpdateBtnStyle
					slot9 = slot4
					slot10 = slot5 and slot9_1

					slot7(slot8, slot9, slot10 or slot0_1.greySprite)
				end
			end,
			[slot0_0.Mode.NUM] = function ()
				local slot5, slot6, slot7, slot8, slot9, slot10
				for slot3, slot4 in ipairs(slot11_1) do
					slot5 = bit.band(slot0_1.contextData.indexDatas[slot2_1], slot6_1[slot3]) > 0
					slot6 = findTF(slot4, "Image")
					slot7 = slot0_1
					slot8 = slot7
					slot7 = slot7.UpdateBtnStyle
					slot9 = slot4
					slot10 = slot5 and slot9_1

					slot7(slot8, slot9, slot10 or slot0_1.greySprite)
				end
			end
		})
		slot0_1:OnDatasChange(slot2_1)

		if slot0_1.simpleDropdownDic[slot2_1] then
			for slot3, slot4 in pairs(slot0_1.simpleDropdownDic[slot2_1]) do
				slot4:UpdateVirtualBtn()
			end
		end
	end

	table.insert(slot0_1.updateList, slot10_1)

	if slot1.simpleDropdown then
		assert(slot7_1 == slot0_0.Mode.OR, "simpleDropdown目前只支持OR模式")

		slot12 = slot4:Find("bg"):GetChild(0)

		for slot16, slot17 in ipairs(slot1.simpleDropdown) do
			local slot19_1, slot20_1
			slot19_1 = cloneTplTo(slot12, slot4:Find("bg"))
			slot19_1.name = slot17 .. "_simple"
			slot20_1 = SimpleDropdown.New(slot0_1.panel, slot0_1.event, slot0_1.contextData, slot2_1, slot19_1, slot0_1.contextData.customPanels[slot17], slot10_1, slot0_1.greySprite, slot0_1.yellowSprite)

			setActive(slot19_1:Find("dropdown"), true)
			onButton(slot0_1, slot19_1, function ()
				local slot0
				slot0 = slot0_1.panel:InverseTransformPoint(slot19_1.position)

				if not slot20_1:GetLoaded() then
					slot20_1:Load()
				end

				slot20_1:ActionInvoke("Show", slot0)
			end)

			slot0_1.simpleDropdownDic[slot2_1] = slot0_1.simpleDropdownDic[slot2_1] or {}
			slot0_1.simpleDropdownDic[slot2_1][slot17] = slot20_1
		end
	end
end

slot0_0.UpdateBtnStyle = function(slot0, slot1, slot2)
	setImageSprite(slot1, slot2)
end

slot0_0.OnDatasChange = function(slot0, slot1)
	local slot2, slot8, slot9, slot10
	slot2 = slot0.contextData.dropdownLimit
	slot2 = slot2 or {}

	for slot6, slot7 in pairs(slot0.dropdownDic) do
		if slot2[slot6] ~= nil then
			slot8 = slot2[slot6].include
			slot9 = slot2[slot6].exclude

			if slot9[slot1] ~= nil or slot8[slot1] ~= nil then
				slot10 = slot0.contextData.indexDatas[slot1]
				slot11 = false

				if slot9[slot1] ~= nil and slot10 == slot9[slot1] then
					slot11 = false
				elseif slot8[slot1] ~= nil then
					slot11 = bit.band(slot10, slot8[slot1]) > 0
				end

				setActive(slot0.dropdownDic[slot6].virtualBtn, slot11)

				if not slot0.onInit then
					slot0.contextData.indexDatas[slot6] = slot0.contextData.customPanels[slot6].options[1]
				end

				slot0.dropdownDic[slot6]:UpdateVirtualBtn()
				slot0.dropdownDic[slot6]:ActionInvoke("SelectLast")
			end
		end
	end
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.panel))

	for slot4, slot5 in pairs(slot0.dropdownDic) do
		slot5:Destroy()
	end

	for slot4, slot5 in pairs(slot0.simpleDropdownDic) do
		for slot9, slot10 in pairs(slot5) do
			slot10:Destroy()
		end
	end

	slot0.updateList = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.Clone2Full = function(slot0, slot1)
	local slot2, slot4
	slot2 = {}
	slot3 = slot0:GetChild(0)
	slot4 = slot0.childCount

	for slot8 = 0, slot4 - 1 do
		table.insert(slot2, slot0:GetChild(slot8))
	end

	for slot8 = slot4, slot1 - 1 do
		slot9 = cloneTplTo(slot3, slot0)
		slot9.name = slot8

		table.insert(slot2, tf(slot9))
	end

	slot4 = slot0.childCount

	for slot8 = 0, slot4 - 1 do
		setActive(slot0:GetChild(slot8), slot8 < slot1)
	end

	for slot8 = slot4, slot1 + 1, -1 do
		table.remove(slot2)
	end

	return slot2
end

return slot0_0
