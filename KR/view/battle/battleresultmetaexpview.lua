local slot0, slot1_0
slot0 = class("BattleResultMetaExpView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "BattleResultMetaExpUI"
end

slot0.OnInit = function(slot0)
	slot0:initUITip()
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
	slot0:updateIconList()
end

slot0.OnDestroy = function(slot0)
	slot0.closeCB()
	slot0:cleanManagedTween(true)
end

slot0.setData = function(slot0, slot1, slot2)
	slot0.lastMetaExpInfoList = slot1
	slot0.closeCB = slot2
end

slot0.initUITip = function(slot0)
	setText(slot0._tf:Find("Notch/Panel/Title/Text"), i18n("battle_end_subtitle2"))
end

slot0.initData = function(slot0)
	slot0.metaProxy = getProxy(MetaCharacterProxy)
end

slot0.initUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.iconTpl = slot0._tf:Find("IconTpl")
	slot0.panelTF = slot0._tf:Find("Notch/Panel")
	slot0.iconContainer = slot0.panelTF:Find("ScrollView/Content")
	slot0.gridLayoutGroupSC = GetComponent(slot0.iconContainer, typeof(GridLayoutGroup))
	slot0.closeBtn = slot0.panelTF:Find("Button")
	slot0.iconUIItemList = UIItemList.New(slot0.iconContainer, slot0.iconTpl)
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closePanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closePanel()
	end, SFX_PANEL)
end

slot0.updateIconList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:sortDataList(slot0_1.lastMetaExpInfoList or slot0_1.metaProxy:getLastMetaSkillExpInfoList())
	slot0_1.gridLayoutGroupSC.constraintCount = #slot1_1 > 4 and 2 or 1

	slot0_1.iconUIItemList:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot6, slot7, slot8, slot9, slot12, slot13, slot14, slot15, slot17
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot16_2
			slot3 = slot2:Find("Light")
			slot5 = slot2:Find("AddExpText")
			slot6 = slot2:Find("LevelMaxText")
			slot7 = slot2:Find("ExpMaxText")
			slot8 = slot2:Find("Slider")
			slot9 = slot1_1[slot1]
			slot12 = slot9.isUpLevel
			slot13 = slot9.isMaxLevel
			slot14 = slot9.isExpMax
			slot15 = slot9.progress
			slot16_2 = getProxy(BayProxy):getShipById(slot9.shipID)
			slot17 = slot16_2:getPainting()

			setImageSprite(slot2:Find("Icon"), LoadSprite("SquareIcon/" .. slot17, slot17))
			setText(slot5, "EXP + " .. slot9.addDayExp)
			setActive(slot3, slot12 and slot13)

			if slot12 and slot13 then
				setActive(slot5, false)
				setActive(slot6, true)
				setActive(slot7, false)
			elseif slot14 then
				setActive(slot5, false)
				setActive(slot6, false)
				setActive(slot7, true)
			else
				setActive(slot5, true)
				setActive(slot6, false)
				setActive(slot7, false)
			end

			setSlider(slot8, 0, 1, slot15)
			onButton(slot0_1, slot2, function ()
				LoadContextCommand.LoadLayerOnTopContext(Context.New({
					viewComponent = MetaSkillDetailBoxLayer,
					mediator = MetaSkillDetailBoxMediator,
					data = {
						metaShipID = slot16_2.id,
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

slot1_0 = 0.3

slot0.openPanel = function(slot0_1)
	local slot1, slot2, slot5
	slot0_1:cleanManagedTween(true)
	Canvas.ForceUpdateCanvases()

	slot1 = 400
	slot2 = slot0_1.panelTF.sizeDelta.x
	slot5 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.panelTF), System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.panelTF, {
			x = slot0
		})
	end), 400, 0, slot1_0)

	slot5:setOnComplete(System.Action(function ()
		setAnchoredPosition(slot0_1.panelTF, {
			x = 0
		})
	end))
end

slot0.closePanel = function(slot0_1)
	local slot1, slot2, slot5
	slot0_1:cleanManagedTween(true)

	slot1 = 400
	slot2 = slot0_1.panelTF.sizeDelta.x
	slot5 = slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.panelTF), System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.panelTF, {
			x = slot0
		})
	end), 0, 400, slot1_0)

	slot5:setOnComplete(System.Action(function ()
		setAnchoredPosition(slot0_1.panelTF, {
			x = 0
		})
		slot0_1:Destroy()
	end))
end

slot0.sortDataList = function(slot0, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot6, slot7
		slot6 = (slot0.isUpLevel and slot0.isMaxLevel and 9999 or 0) + slot0.progress
		slot7 = (slot1.isUpLevel and slot1.isMaxLevel and 9999 or 0) + slot1.progress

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
