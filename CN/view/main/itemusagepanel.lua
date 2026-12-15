local slot0_0
slot0_0 = class("ItemUsagePanel")
slot0_0.SINGLE = 1
slot0_0.BATCH = 2
slot0_0.INFO = 3
slot0_0.SEE = 4

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	pg.DelegateInfo.New(slot0_1)

	slot0_1._go = slot1

	setActive(slot0_1._go, false)

	slot0_1._parent = slot2
	slot0_1.backBtn = findTF(slot0_1._go, "window/top/btnBack")
	slot0_1.itemTF = findTF(slot0_1._go, "window/item")
	slot0_1.itemIntro = findTF(slot0_1.itemTF, "display_panel/desc/Text")
	slot0_1.itemName = findTF(slot0_1.itemTF, "display_panel/name_container/name/Text")
	slot0_1.resetBtn = findTF(slot0_1.itemTF, "reset_btn")
	slot0_1.useBtn = findTF(slot0_1._go, "window/actions/use_one_button")

	setActive(slot0_1.useBtn, false)

	slot0_1.batchUseBtn = findTF(slot0_1._go, "window/actions/batch_use_button")

	setActive(slot0_1.batchUseBtn, false)

	slot0_1.useOneBtn = findTF(slot0_1._go, "window/actions/use_button")

	setActive(slot0_1.useOneBtn, false)

	slot0_1.confirmBtn = findTF(slot0_1._go, "window/actions/confirm_button")

	setActive(slot0_1.confirmBtn, false)

	slot0_1.seeBtn = findTF(slot0_1._go, "window/actions/see_button")

	setActive(slot0_1.seeBtn, false)

	slot3 = slot0_1.batchUseBtn
	slot0_1.batchText = slot3:Find("text")

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Close()
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1._go, "bg"), function ()
		slot0_1:Close()
	end, SFX_PANEL)
end

slot0_0.Open = function(slot0, slot1)
	slot0.settings = slot1 or {}
	slot2 = slot0.settings.item

	slot0:Update(slot2)
	slot0:UpdateAction(slot2)
	setActive(slot0.resetBtn, true)
	setActive(slot0._go, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._go)
end

slot0_0.Close = function(slot0)
	slot0.settings = nil

	setActive(slot0._go, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._go, slot0._parent)
end

slot0_0.Update = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot2 = Drop.New({
		type = DROP_TYPE_WORLD_ITEM,
		id = slot1_1.id,
		count = slot1_1.count
	})
	slot4 = slot0_1.itemTF

	updateDrop(slot4:Find("left/IconTpl"), slot2)

	slot4 = slot0_1.itemTF

	UpdateOwnDisplay(slot4:Find("left/own"), slot2)

	slot5 = slot0_1.itemTF

	RegisterDetailButton(slot0_1, slot5:Find("left/detail"), slot2)
	setText(slot0_1.itemIntro, slot1_1:getConfig("display"))
	setText(slot0_1.itemName, slot1_1:getConfig("name"))
	onButton(slot0_1, slot0_1.resetBtn, function ()
		assert(slot0_1.settings.onResetInfo, "without reset info callback")
		slot0_1.settings.onResetInfo(Drop.New({
			count = 1,
			type = DROP_TYPE_WORLD_ITEM,
			id = slot1_1.id
		}))
	end, SFX_PANEL)
end

slot0_0.UpdateAction = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1.settings
	slot3 = slot0_1.settings.mode
	slot3 = slot3 or slot0_0.SINGLE

	setActive(slot0_1.useBtn, slot3 == slot0_0.SINGLE)
	setActive(slot0_1.batchUseBtn, slot3 == slot0_0.BATCH)
	setActive(slot0_1.useOneBtn, slot3 == slot0_0.BATCH)
	setActive(slot0_1.confirmBtn, slot3 == slot0_0.INFO)
	setActive(slot0_1.seeBtn, slot3 == slot0_0.SEE)

	if slot3 == slot0_0.SINGLE then
		onButton(slot0_1, slot0_1.useBtn, function ()
			if slot1_1.count == 0 then
				return
			end

			if slot2_1.onUse then
				slot2_1.onUse()
			end

			slot0_1:Close()
		end, SFX_PANEL)
	else
		if slot3 == slot0_0.BATCH then
			local slot4_1
			slot4_1 = math.min(slot1_1.count, 10)

			setText(slot0_1.batchText, slot4_1)
			onButton(slot0_1, slot0_1.batchUseBtn, function ()
				if slot1_1.count == 0 then
					return
				end

				if slot2_1.onUseBatch then
					slot2_1.onUseBatch(slot4_1)
				end

				slot0_1:Close()
			end, SFX_PANEL)
			onButton(slot0_1, slot0_1.useOneBtn, function ()
				if slot1_1.count == 0 then
					return
				end

				if slot2_1.onUseOne then
					slot2_1.onUseOne()
				end

				slot0_1:Close()
			end, SFX_PANEL)
			setActive(slot0_1.batchUseBtn, slot4_1 > 1)

			return
		end

		if slot3 == slot0_0.INFO then
			onButton(slot0_1, slot0_1.confirmBtn, function ()
				slot0_1:Close()
			end, SFX_PANEL)
		elseif slot3 == slot0_0.SEE then
			onButton(slot0_1, slot0_1.seeBtn, function ()
				if slot1_1.count == 0 then
					return
				end

				if slot2_1.onUse then
					slot2_1.onUse()
				end

				slot0_1:Close()
			end, SFX_PANEL)
		end
	end
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Close()
end

return slot0_0
