slot0 = class("MetaExpView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "MetaExpUI"
end

slot0.OnInit = function(slot0)
	slot0:initUITip()
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
	slot0:updateIconList()
end

slot0.OnDestroy = function(slot0)
	if slot0.closeCB then
		slot0.closeCB()
	end
end

slot0.setData = function(slot0, slot1, slot2)
	slot0.expInfoList = slot1
	slot0.closeCB = slot2
end

slot0.initUITip = function(slot0)
	setText(slot0._tf:Find("Panel/Title/Text"), i18n("battle_end_subtitle2"))
end

slot0.initData = function(slot0)
	slot0.metaProxy = getProxy(MetaCharacterProxy)
end

slot0.initUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.iconTpl = slot0._tf:Find("IconTpl")
	slot0.panelTF = slot0._tf:Find("Panel")
	slot0.iconContainer = slot0.panelTF:Find("ScrollView/Content")
	slot0.gridLayoutGroupSC = GetComponent(slot0.iconContainer, typeof(GridLayoutGroup))
	slot0.iconUIItemList = UIItemList.New(slot0.iconContainer, slot0.iconTpl)
end

slot0.addListener = function(slot0)
end

slot0.updateIconList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:sortDataList(slot0_1.expInfoList or slot0_1.metaProxy:getMetaTacticsInfoOnEnd())
	slot0_1.gridLayoutGroupSC.constraintCount = #slot1_1 > 4 and 2 or 1

	slot0_1.iconUIItemList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot12, slot13, slot14, slot15, slot16, slot18
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot17_2
			slot4 = slot2:Find("AddExpText")
			slot5 = slot2:Find("LevelMaxText")
			slot6 = slot2:Find("ExpMaxText")
			slot7 = slot2:Find("Slider")
			slot8 = slot2:Find("Light")
			slot9 = slot1_1[slot1]
			slot12 = slot9.isUpLevel
			slot13 = slot9.isMaxLevel
			slot14 = slot9.isExpMax
			slot15 = slot9.progressOld
			slot16 = slot9.progressNew
			slot17_2 = getProxy(BayProxy):getShipById(slot9.shipID)
			slot18 = slot17_2:getPainting()

			setImageSprite(slot2:Find("Icon"), LoadSprite("SquareIcon/" .. slot18, slot18))
			setText(slot4, "EXP + " .. slot9.addDayExp)
			setActive(slot8, slot12 and slot13)

			if slot12 and slot13 then
				setActive(slot4, false)
				setActive(slot5, true)
				setActive(slot6, false)
			elseif slot14 then
				setActive(slot4, false)
				setActive(slot5, false)
				setActive(slot6, true)
			else
				setActive(slot4, true)
				setActive(slot5, false)
				setActive(slot6, false)
			end

			setSlider(slot7, 0, 1, slot16)
			onButton(slot0_1, slot2, function ()
				LoadContextCommand.LoadLayerOnTopContext(Context.New({
					viewComponent = MetaSkillDetailBoxLayer,
					mediator = MetaSkillDetailBoxMediator,
					data = {
						metaShipID = slot17_2.id,
						expInfoList = slot0_1.lastMetaExpInfoList
					},
					onRemoved = function ()
						slot0_1:updateIconList()
					end
				}))
			end, SFX_PANEL)
		end
	end)
	slot0_1.iconUIItemList:align(#slot1_1)
end

slot0.openPanel = function(slot0_1)
	local slot2
	if slot0_1.isAni == true then
		return
	end

	slot0_1.isAni = true

	Canvas.ForceUpdateCanvases()

	slot2 = LeanTween.value(go(slot0_1.panelTF), 0, slot0_1.panelTF.sizeDelta.x, 0.5)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.panelTF, {
			x = -slot0
		})
	end))

	slot2:setOnComplete(System.Action(function ()
		slot0_1.isAni = false
	end))
end

slot0.closePanel = function(slot0_1)
	local slot2
	if slot0_1.isAni == true then
		return
	end

	slot0_1.isAni = true
	slot2 = LeanTween.value(go(slot0_1.panelTF), -slot0_1.panelTF.sizeDelta.x, 0, 0.5)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.panelTF, {
			x = slot0
		})
	end))

	slot2:setOnComplete(System.Action(function ()
		slot0_1.isAni = false

		slot0_1:Destroy()
	end))
end

slot0.sortDataList = function(slot0, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot6, slot7
		slot6 = (slot0.isUpLevel and slot0.isMaxLevel and 9999 or 0) + slot0.progressNew
		slot7 = (slot1.isUpLevel and slot1.isMaxLevel and 9999 or 0) + slot1.progressNew

		if slot6 > slot7 then
			return true
		elseif slot6 == slot7 then
			return slot0.shipID < slot1.shipID
		elseif slot6 < slot7 then
			return false
		end
	end)

	return slot1
end

return slot0
