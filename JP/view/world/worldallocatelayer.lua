local slot0_0
slot0_0 = class("WorldAllocateLayer", import("..base.BaseUI"))
slot0_0.TeamNum = {
	"FIRST",
	"SECOND",
	"THIRD",
	"FOURTH",
	"FIFTH",
	"SIXTH"
}

slot0_0.getUIName = function(slot0)
	return "WorldAllocateUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1._selectedShipList = {}
	slot0_1._shipTFList = {}
	slot0_1._shipVOList = {}
	slot1 = slot0_1._tf
	slot0_1.cancelBtn = slot1:Find("actions/cancel_button")
	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("actions/compose_button")
	slot1 = slot0_1._tf
	slot0_1.itemTF = slot1:Find("item")
	slot1 = slot0_1._tf
	slot0_1.nameTF = slot1:Find("item/name_container/name")
	slot1 = slot0_1._tf
	slot0_1.descTF = slot1:Find("item/desc")
	slot1 = slot0_1._tf
	slot0_1.fleetInfo = slot1:Find("fleet_info")
	slot2 = slot0_1.fleetInfo

	setText(slot2:Find("top/Text"), i18n("world_ship_repair"))

	slot0_1.shipTpl = slot0_1:getTpl("fleet_info/shiptpl")
	slot0_1.emptyTpl = slot0_1:getTpl("fleet_info/emptytpl")
	slot1 = slot0_1._tf
	slot0_1.shipsContainer = slot1:Find("fleet_info/contain")
	slot1 = slot0_1._tf
	slot0_1.descLabel = slot1:Find("fleet_info/top/Text")
	slot2 = slot0_1.fleetInfo

	setText(slot2:Find("tip/Text"), i18n("world_battle_damage"))

	slot1 = slot0_1._tf
	slot0_1.countLabel = slot1:Find("count")
	slot1 = slot0_1._tf
	slot0_1.quotaTxt = slot1:Find("count/value")
	slot1 = slot0_1._tf
	slot0_1.btnFleet = slot1:Find("fleets/selected")
	slot1 = slot0_1._tf
	slot0_1.fleetToggleMask = slot1:Find("fleets/list_mask")
	slot1 = slot0_1.fleetToggleMask
	slot0_1.fleetToggleList = slot1:Find("list")

	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2, slot3
		if slot0_1.itemVO.count == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

			return
		end

		slot0 = function()
			local slot0
			slot0 = {}
			slot0_1._preSelectedList = {}

			for slot4, slot5 in ipairs(slot0_1._selectedShipList) do
				slot0[#slot0 + 1] = slot5.id
				slot0_1._preSelectedList[slot5.id] = true
			end

			slot0_1.confirmCallback(slot0_1.itemVO.configId, slot0)
		end

		if #slot0_1._selectedShipList > 0 then
			slot1 = false
			slot2 = slot0_1.itemVO:getWorldItemType()

			if slot2 == WorldItem.UsageBuff then
				slot3 = slot0_1.itemVO
				slot3 = slot3:getItemBuffID()
				slot1 = _.any(slot0_1._selectedShipList, function (slot0)
					return slot0:IsBuffMax()
				end)
			elseif slot2 == WorldItem.UsageHPRegenerate or slot2 == WorldItem.UsageHPRegenerateValue then
				slot1 = _.any(slot0_1._selectedShipList, function (slot0)
					return slot0:IsHpFull()
				end)
			end

			if slot1 then
				slot3 = pg.MsgboxMgr.GetInstance()

				slot3:ShowMsgBox({
					content = i18n("world_ship_healthy"),
					onYes = slot0
				})
			else
				slot0()
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.fleetToggleMask, function ()
		slot0_1:showOrHideToggleMask(false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnFleet, function ()
		slot0_1:showOrHideToggleMask(true)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("item/reset_btn"), function ()
		assert(slot0_1.contextData.onResetInfo, "without reset info callback")
		slot0_1.contextData.onResetInfo(Drop.New({
			count = 1,
			type = DROP_TYPE_WORLD_ITEM,
			id = slot0_1.itemVO.id
		}))
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:updateToggleList(slot0.fleetList, slot0.contextData.fleetIndex or 1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.showOrHideToggleMask = function(slot0, slot1)
	setActive(slot0.fleetToggleMask, slot1)
	slot0:tweenTabArrow(not slot1)
end

slot0_0.setFleets = function(slot0, slot1, slot2)
	slot0.fleetList = slot1
end

slot0_0.setConfirmCallback = function(slot0, slot1)
	slot0.confirmCallback = slot1
end

slot0_0.setItem = function(slot0, slot1)
	slot0.itemVO = slot1

	updateDrop(slot0.itemTF, Drop.New({
		type = DROP_TYPE_WORLD_ITEM,
		id = slot1.id,
		count = slot1.count
	}))
	setText(slot0.nameTF, slot1:getConfig("name"))
	setText(slot0.descTF, slot1:getConfig("display"))

	slot0.quota = slot0.itemVO:getItemQuota()

	slot0:updateQuota()
end

slot0_0.updateQuota = function(slot0)
	setText(slot0.quotaTxt, #slot0._selectedShipList .. "/" .. slot0.quota)
	setActive(slot0.countLabel, true)
end

slot0_0.flush = function(slot0, slot1)
	local slot2
	if slot1.id ~= slot0.itemVO.id then
		return
	end

	slot0:setItem(slot0.itemVO)

	slot2 = slot0.itemVO:getWorldItemType()

	if slot2 == WorldItem.UsageBuff then
		slot0:OnUpdateShipBuff()
	elseif slot2 == WorldItem.UsageHPRegenerate or slot2 == WorldItem.UsageHPRegenerateValue then
		slot0:OnUpdateShipHP()
	end
end

slot0_0.updateToggleList = function(slot0_1, slot1_1, slot2)
	local slot3, slot8
	setActive(slot0_1.fleetToggleList, true)

	slot3 = nil

	for slot7_1 = 1, slot0_1.fleetToggleList.childCount do
		slot8 = slot0_1.fleetToggleList:GetChild(slot0_1.fleetToggleList.childCount - slot7_1)

		setActive(slot8, slot1_1[slot7_1])

		if slot1_1[slot7_1] then
			setActive(slot8:Find("lock"), false)
			setText(slot8:Find("on/mask/text"), i18n("world_fleetName" .. slot7_1))
			setText(slot8:Find("on/mask/en"), slot0_0.TeamNum[slot7_1] .. " FLEET")
			setText(slot8:Find("on/mask/number"), slot7_1)
			setText(slot8:Find("off/mask/text"), i18n("world_fleetName" .. slot7_1))
			setText(slot8:Find("off/mask/en"), slot0_0.TeamNum[slot7_1] .. " FLEET")
			setText(slot8:Find("off/mask/number"), slot7_1)
			onToggle(slot0_1, slot8, function (slot0)
				if slot0 then
					slot0_1:showOrHideToggleMask(false)
					slot0_1:setFleet(slot1_1[slot7_1].id)
					slot0_1:updateQuota()
				end
			end, SFX_UI_TAG)

			if slot1_1[slot7_1].id == slot2 then
				slot3 = slot8
			end
		end
	end

	if slot3 then
		triggerToggle(slot3, true)
	end
end

slot0_0.updateFleetButton = function(slot0, slot1)
	setText(slot0.btnFleet:Find("fleet/CnFleet"), i18n("world_fleetName" .. slot1))
	setText(slot0.btnFleet:Find("fleet/enFleet"), slot0_0.TeamNum[slot1] .. " FLEET")
	setText(slot0.btnFleet:Find("fleet/num"), slot1)
end

slot0_0.tweenTabArrow = function(slot0, slot1)
	local slot2
	slot2 = slot0.btnFleet:Find("arr")

	setActive(slot2, slot1)

	if slot1 then
		LeanTween.moveLocalY(go(slot2), slot2.localPosition.y + 8, 0.8):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(-1)
	else
		LeanTween.cancel(go(slot2))

		slot3 = slot2.localPosition
		slot3.y = 80
		slot2.localPosition = slot3
	end
end

slot0_0.setFleet = function(slot0, slot1)
	local slot2, slot4, slot6, slot8, slot11, slot13
	slot0:updateFleetButton(slot1)

	slot2 = slot0.itemVO:getWorldItemType()

	for slot6, slot7 in pairs(slot0._shipTFList) do
		slot8 = slot7:Find("buff/bg/levelup(Clone)")

		if not IsNil(slot8) then
			PoolMgr.GetInstance():ReturnUI("levelup", slot8)
		end
	end

	removeAllChildren(slot0.shipsContainer)

	slot0.currentFleetIndex = slot1
	slot0._selectedShipList = {}
	slot0._shipTFList = {}
	slot3 = slot0.fleetList[slot0.currentFleetIndex]
	slot4 = slot3:GetShips(true)
	slot5 = underscore.map(slot4, function (slot0)
		return WorldConst.FetchShipVO(slot0.id)
	end)
	slot6 = slot0.quota

	for slot10 = 1, 6 do
		slot11 = slot4[slot10]
		slot12 = slot5[slot10]

		if slot4[slot10] then
			slot13 = cloneTplTo(slot0.shipTpl, slot0.shipsContainer)
			slot0._shipTFList[slot11.id] = slot13
			slot0._shipVOList[slot12.id] = slot12

			updateShip(slot13, slot12, {
				initStar = true
			})

			slot14 = false

			if slot2 == WorldItem.UsageBuff then
				slot14 = slot0:initBuff(slot13, slot11)
			elseif slot2 == WorldItem.UsageHPRegenerate or slot2 == WorldItem.UsageHPRegenerateValue then
				slot14 = slot0:initHP(slot13, slot11)
			end

			if slot6 > 0 and slot14 then
				triggerButton(slot13)

				slot6 = slot6 - 1
			end
		else
			slot13 = cloneTplTo(slot0.emptyTpl, slot0.shipsContainer)
		end
	end

	slot8 = slot0.fleetInfo

	setActive(slot8:Find("tip"), underscore.any(slot4, function (slot0)
		return slot0:IsBroken()
	end))
end

slot0_0.OnUpdateShipHP = function(slot0)
	local slot1, slot2, slot8, slot9, slot11, slot12, slot13
	slot1 = slot0.fleetList[slot0.currentFleetIndex]
	slot2 = slot0.itemVO:getItemBuffID()

	for slot6, slot7 in pairs(slot0._shipTFList) do
		if slot0._preSelectedList[slot6] then
			local slot10_1
			slot8 = slot1:GetShip(slot6)
			slot9 = slot7:Find("hp")
			slot10_1 = slot9:Find("progress_bg/bar")

			setImageColor(slot10_1, slot8:IsHpSafe() and Color.New(0.615686274509804, 0.9176470588235294, 0.23529411764705882) or Color.New(0.615686274509804, 0.9176470588235294, 0.23529411764705882))

			slot11 = slot10_1:GetComponent(typeof(Image)).fillAmount
			slot12 = slot8.hpRant / 10000

			if slot11 < slot12 then
				slot13 = LeanTween.value(go(slot10_1), slot11, slot12, slot12 - slot11)

				slot13:setOnUpdate(System.Action_float(function (slot0)
					slot10_1:GetComponent(typeof(Image)).fillAmount = slot0
				end))
			end

			setActive(slot9:Find("broken"), slot8:IsBroken())

			if slot8:IsHpFull() then
				triggerButton(slot7)
			else
				slot0:updateSelectShipHP(slot7, true, slot8)
			end
		end
	end

	slot0._preSelectedList = nil
end

slot0_0.OnUpdateShipBuff = function(slot0_1)
	local slot1, slot2, slot9, slot10, slot11, slot12, slot13
	slot1 = slot0_1.fleetList[slot0_1.currentFleetIndex]
	slot2 = slot0_1.itemVO:getItemBuffID()

	for slot6, slot7_1 in pairs(slot0_1._shipTFList) do
		if slot0_1._preSelectedList[slot6] then
			slot9 = slot1:GetShip(slot6)
			slot10 = slot9:GetBuff(slot2):GetFloor()
			slot11 = slot9:IsBuffMax(slot2)

			setText(slot7_1:Find("buff/value"), slot11 and "Lv.MAX" or "Lv." .. slot10)

			if slot11 then
				triggerButton(slot7_1)
			else
				slot0_1:updateSelectShipBuff(slot7_1, true)
			end

			slot12 = slot7_1:Find("buff/bg/levelup(Clone)")

			if IsNil(slot12) then
				slot13 = PoolMgr.GetInstance()

				slot13:GetUI("levelup", true, function (slot0)
					if IsNil(slot0_1._tf) then
						PoolMgr.GetInstance():ReturnUI("levelup", slot0)
					else
						setParent(slot0, slot7_1:Find("buff/bg"))
						setActive(slot0, false)
						setActive(slot0, true)
					end
				end)
			else
				setActive(slot12, false)
				setActive(slot12, true)
			end
		end
	end

	slot0_1._preSelectedList = nil
end

slot0_0.updateSelectShipHP = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	setActive(slot1:Find("selected"), slot2)

	slot4 = slot1:Find("hp/progress_bg/bar_preview")

	setActive(slot4, slot2)

	slot5 = slot1:Find("hp/hp_text")

	setActive(slot5, slot2)

	if slot2 then
		slot6 = WPool:Get(WorldMapShip)
		slot6.id = slot3.id
		slot6.hpRant = slot3.hpRant
		slot6.buffs = slot3.buffs
		slot7 = slot0.itemVO:getWorldItemType()

		if slot7 == WorldItem.UsageHPRegenerate then
			slot6:Regenerate(slot0.itemVO:getItemRegenerate())
		elseif slot7 == WorldItem.UsageHPRegenerateValue then
			slot6:RegenerateValue(slot0.itemVO:getItemRegenerate())
		else
			assert(false, "world item type error:" .. slot0.itemVO.id)
		end

		setImageColor(slot4, slot6:IsHpSafe() and Color.New(0.615686274509804, 0.9176470588235294, 0.23529411764705882, 0.6) or Color.New(0.9254901960784314, 0, 0, 0.6))

		slot4:GetComponent(typeof(Image)).fillAmount = slot6.hpRant / 10000

		setText(slot5, math.floor(slot3.hpRant / 100) .. "%" .. setColorStr("->" .. math.floor(slot6.hpRant / 100) .. "%", COLOR_GREEN))
		WPool:Return(slot6)
	end
end

slot0_0.updateSelectShipBuff = function(slot0, slot1, slot2)
	setActive(slot1:Find("selected"), slot2)
end

slot0_0.initHP = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5
	slot3 = slot1_1:Find("buff")
	slot4 = slot1_1:Find("hp")

	setActive(slot4, true)
	setActive(slot3, false)
	slot0_1:updateSelectShipHP(slot1_1, false)

	slot5 = slot4:Find("progress_bg/bar")

	setImageColor(slot5, slot2_1:IsHpSafe() and Color.New(0.615686274509804, 0.9176470588235294, 0.23529411764705882) or Color.New(0.9254901960784314, 0, 0))

	slot5:GetComponent(typeof(Image)).fillAmount = slot2_1.hpRant / 10000

	setActive(slot4:Find("broken"), slot2_1:IsBroken())
	onButton(slot0_1, slot1_1, function ()
		if table.contains(slot0_1._selectedShipList, slot2_1) then
			if #slot0_1._selectedShipList <= 0 then
				return
			end

			slot0_1:updateSelectShipHP(slot1_1, false)

			for slot4, slot5 in ipairs(slot0_1._selectedShipList) do
				if slot5 == slot2_1 then
					table.remove(slot0_1._selectedShipList, slot4)

					break
				end
			end
		else
			while slot0_1.quota <= #slot0_1._selectedShipList do
				slot0_1:updateSelectShipHP(slot0_1._shipTFList[slot0_1._selectedShipList[1].id], false)
				table.remove(slot0_1._selectedShipList, 1)
			end

			slot0_1:updateSelectShipHP(slot1_1, true, slot2_1)
			table.insert(slot0_1._selectedShipList, slot2_1)
		end

		slot0_1:updateQuota()
	end)

	return not slot2_1:IsHpFull()
end

slot0_0.initBuff = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12
	slot4 = slot1_1:Find("buff")
	slot5 = slot4:Find("icon")
	slot6 = slot4:Find("value")

	setActive(slot1_1:Find("hp"), false)
	setActive(slot4, true)
	slot0_1:updateSelectShipBuff(slot1_1, false)

	slot7 = slot0_1.itemVO:getItemBuffID()
	slot9 = WorldBuff.GetTemplate(slot7).buff_attr[1]

	GetImageSpriteFromAtlasAsync("attricon", slot9, slot5)

	slot10 = slot2_1:GetBuff(slot7):GetFloor()
	slot11 = slot2_1:IsBuffMax(slot7)
	slot12 = slot0_1._shipVOList[slot2_1.id]:getBaseProperties()[slot9] > 0

	setText(slot6, not slot12 and "Lv.-" or slot11 and "Lv.MAX" or "Lv." .. slot10)
	onButton(slot0_1, slot1_1, function ()
		if table.contains(slot0_1._selectedShipList, slot2_1) then
			if #slot0_1._selectedShipList <= 0 then
				return
			end

			for slot4, slot5 in ipairs(slot0_1._selectedShipList) do
				if slot5 == slot2_1 then
					table.remove(slot0_1._selectedShipList, slot4)

					break
				end
			end

			slot0_1:updateSelectShipBuff(slot1_1, false)
		else
			if slot0_1.quota <= #slot0_1._selectedShipList then
				return
			end

			slot0_1:updateSelectShipBuff(slot1_1, true)
			table.insert(slot0_1._selectedShipList, slot2_1)
		end

		slot0_1:updateQuota()
	end)

	return slot12 and not slot11
end

slot0_0.willExit = function(slot0)
	setParent(slot0.shipTpl, slot0.fleetInfo, false)
	setParent(slot0.emptyTpl, slot0.fleetInfo, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
