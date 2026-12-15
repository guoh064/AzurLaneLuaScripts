slot0 = class("AttireFramePanel", import("...base.BaseSubView"))

slot0.Card = function(slot0_1)
	local slot1, slot3_1
	slot1 = {
		isEmpty = function (slot0)
			return not slot0.attireFrame or slot0.attireFrame.id == -1
		end
	}

	slot3_1 = function(slot0, slot1, slot2)
		local slot3
		slot0.state = slot1:getState()

		_.each(slot0.tags, function (slot0)
			setActive(slot0, false)
		end)
		setActive(slot0.mask, slot0.state == AttireFrame.STATE_LOCK)

		slot3 = slot2:getAttireByType(slot1:getType())

		setActive(slot0.tags[1], slot0.state == AttireFrame.STATE_UNLOCK and slot3 == slot1.id)
		setActive(slot0.tags[2], slot0.state == AttireFrame.STATE_UNLOCK and slot1:isNew())
	end

	slot1.Update = function(slot0, slot1, slot2, slot3)
		local slot4
		slot0:UpdateSelected(false)

		slot0.attireFrame = slot1
		slot4 = slot0:isEmpty()

		if not slot4 then
			slot3_1(slot0, slot1, slot2)
		end

		setActive(slot0.infoTF, not slot4)
		setActive(slot0.emptyTF, slot4)
		setActive(slot0.print5, not slot3)
		setActive(slot0.print6, not slot3)
	end

	slot1.LoadPrefab = function(slot0_2, slot1_2, slot2_2)
		local slot6, slot3_2, slot5_2
		slot3_2 = slot1_2:getType()
		slot5_2 = slot1_2:getPrefabName()
		slot6 = PoolMgr.GetInstance()

		slot6:GetPrefab(slot1_2:getIcon(), slot5_2, true, function (slot0)
			local slot1, slot2
			if not slot0_2.icon then
				slot1 = nil

				if slot3_2 == AttireConst.TYPE_ICON_FRAME then
					slot1 = IconFrame.GetIcon(slot5_2)
				elseif slot3_2 == AttireConst.TYPE_CHAT_FRAME then
					slot1 = ChatFrame.GetIcon(slot5_2)
				end

				PoolMgr.GetInstance():ReturnPrefab(slot1, slot5_2, slot0)
			else
				slot0.name = slot5_2

				setParent(slot0, slot0_2.icon, false)

				slot2 = slot1_2:getState() == AttireFrame.STATE_LOCK

				slot2_2(slot0)
			end
		end)
	end

	slot1.ReturnIconFrame = function(slot0, slot1_2)
		eachChild(slot0.icon, function (slot0)
			local slot1, slot2
			slot1 = slot0.gameObject.name
			slot2 = nil

			if slot1_2 == AttireConst.TYPE_ICON_FRAME then
				slot2 = IconFrame.GetIcon(slot1)
			elseif slot1_2 == AttireConst.TYPE_CHAT_FRAME then
				slot2 = ChatFrame.GetIcon(slot1)
			end

			assert(slot2)
			PoolMgr.GetInstance():ReturnPrefab(slot2, slot1, slot0.gameObject)
		end)
	end

	slot1.UpdateSelected = function(slot0, slot1)
		setActive(slot0.mark, slot1)
	end

	slot1.Dispose = function(slot0)
	end

	(function (slot0)
		local slot1
		slot0._go = slot0_1
		slot0._tf = tf(slot0_1)
		slot0.mark = slot0._tf:Find("info/mark")
		slot0.print5 = slot0._tf:Find("prints/line5")
		slot0.print6 = slot0._tf:Find("prints/line6")
		slot0.emptyTF = slot0._tf:Find("empty")
		slot1 = slot0._tf
		slot0.infoTF = slot1:Find("info")
		slot0.tags = {
			slot0._tf:Find("info/tags/e"),
			slot0._tf:Find("info/tags/new")
		}
		slot0.icon = slot0._tf:Find("info/icon")
		slot0.mask = slot0._tf:Find("info/mask")
	end)(slot1)

	return slot1
end

slot0.getUIName = function(slot0)
	assert(false)
end

slot0.GetData = function(slot0)
	assert(false)
end

slot0.OnInit = function(slot0_1)
	slot0_1.listPanel = slot0_1._tf:Find("list_panel")
	slot0_1.scolrect = slot0_1.listPanel:Find("scrollrect"):GetComponent("LScrollRect")

	slot0_1.scolrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scolrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.scolrect.onReturnItem = function(slot0, slot1)
		slot0_1:OnReturnItem(slot0, slot1)
	end

	slot0_1.cards = {}
	slot0_1.descPanel = AttireDescPanel.New(slot0_1._tf:Find("desc_panel"))
	slot0_1.totalCount = slot0_1._tf:Find("total_count/Text"):GetComponent(typeof(Text))
end

slot0.OnInitItem = function(slot0, slot1)
	assert(false)
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot5 = slot0.scolrect.content:GetComponent(typeof(GridLayoutGroup))

	slot3:Update(slot0.displayVOs[slot1 + 1], slot0.playerVO, slot1 < slot5.constraintCount, slot1, slot5.constraintCount)
end

slot0.OnReturnItem = function(slot0, slot1, slot2)
end

slot0.Update = function(slot0, slot1, slot2)
	slot0.playerVO = slot2
	slot0.rawAttireVOs = slot1
	slot0.displayVOs, slot0.totalCount.text = slot0:GetDisplayVOs()

	slot0:Filter()
end

slot0.GetDisplayVOs = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = 0

	for slot6, slot7 in pairs(slot0:GetData()) do
		table.insert(slot1, slot7)

		if slot7:getState() == AttireFrame.STATE_UNLOCK and slot7.id > 0 then
			slot2 = slot2 + 1
		end
	end

	return slot1, slot2
end

slot0.Filter = function(slot0)
	local slot3, slot4, slot5, slot1_1
	if #slot0.displayVOs == 0 then
		return
	end

	slot1_1 = slot0.playerVO:getAttireByType(slot0.displayVOs[1]:getType())

	table.sort(slot0.displayVOs, function (slot0, slot1)
		local slot3, slot4, slot5
		slot3 = slot1_1 == slot1.id and 1 or 0

		if (slot1_1 == slot0.id and 1 or 0) == 1 then
			return true
		elseif slot3 == 1 then
			return false
		end

		slot4 = slot0:getState()
		slot5 = slot1:getState()

		if slot4 == slot5 then
			return slot0.id < slot1.id
		else
			return slot5 < slot4
		end
	end)

	slot3 = slot0.scolrect.content:GetComponent(typeof(GridLayoutGroup)).constraintCount
	slot4 = slot3 - #slot0.displayVOs % slot3

	if slot4 == slot3 then
		slot4 = 0
	end

	slot5 = slot3 * slot0:GetColumn()

	if slot5 > #slot0.displayVOs then
		slot4 = slot5 - #slot0.displayVOs
	end

	for slot9 = 1, slot4 do
		table.insert(slot0.displayVOs, {
			id = -1
		})
	end

	slot0.scolrect:SetTotalCount(#slot0.displayVOs, 0)
end

slot0.UpdateDesc = function(slot0_1, slot1_1)
	local slot2
	if slot1_1:isEmpty() then
		return
	end

	if not slot0_1.descPanel then
		slot0_1.descPanel = AttireDescPanel.New(slot0_1.descPanelTF)
	end

	slot2 = slot0_1.descPanel

	slot2:Update(slot1_1.attireFrame, slot0_1.playerVO)
	onButton(slot0_1, slot0_1.descPanel.applyBtn, function ()
		slot0_1:emit(AttireMediator.ON_APPLY, slot1_1.attireFrame:getType(), slot1_1.attireFrame.id)
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
	slot0.descPanel:Dispose()
end

return slot0
