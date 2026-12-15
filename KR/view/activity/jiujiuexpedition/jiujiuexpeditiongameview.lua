local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("JiuJiuExpeditionGameView", import("...base.BaseUI"))
slot1_0 = 50
slot2_0 = 153
slot3_0 = 175
slot4_0 = 16

slot0_0.getUIName = function(slot0)
	return "JiuJiuExpeditionGameView"
end

slot0_0.init = function(slot0)
	slot0.isTweening = 0
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isTweening > 0 then
		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot6, slot7
	slot0_1.activityId = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_EXPEDITION).id

	if not slot0_1.activityId then
		slot0_1:closeView()

		return
	end

	slot1 = pg.activity_template[slot0_1.activityId].config_data
	slot0_1.stgDatas = slot1
	slot0_1.stgAmount = #slot1
	slot0_1.uiAtlasName = slot0_1:getUIName()
	slot2 = findTF(slot0_1._tf, "ad")

	slot6 = function()
		if slot0_1.isTweening > 0 then
			return
		end

		slot0_1:closeView()
	end

	onButton(slot0_1, findTF(slot2, "back"), slot6, SFX_CONFIRM)

	slot0_1.tplStgTag = findTF(slot2, "posStgTag/tplStgTag")
	slot0_1.bookUnLock = findTF(slot2, "leftUI/bookUnLock")

	setActive(slot0_1.bookUnLock, false)

	slot0_1.amountText = findTF(slot2, "rightUI/amount/text")

	setText(slot0_1.amountText, "")

	slot0_1.stgText = findTF(slot2, "upUI/labelStg")
	slot0_1.posCharactor = findTF(slot2, "map/posChar")
	slot0_1.charactor = findTF(slot2, "map/posChar/charactor")
	slot0_1.tplBaoxiang = findTF(slot2, "map/posChar/tplBaoxiang")

	setActive(slot0_1.tplBaoxiang, false)

	slot0_1.baoxiangList = {}
	slot0_1.poolBaoxiangList = {}
	slot0_1.stgProgress = findTF(slot2, "upUI/labelStgProgress")

	setText(slot0_1.stgProgress, "0%")

	slot0_1.posStgTag = findTF(slot2, "posStgTag")
	slot0_1.stgTags = {}

	for slot6 = 1, slot0_1.stgAmount do
		local slot8_1
		slot7 = tf(instantiate(slot0_1.tplStgTag))

		setImageSprite(findTF(slot7, "open/desc"), GetSpriteFromAtlas("ui/" .. slot0_1.uiAtlasName .. "_atlas", "stg" .. slot6), true)
		setParent(slot7, slot0_1.posStgTag)
		setActive(slot7, true)
		table.insert(slot0_1.stgTags, slot7)

		slot8_1 = slot6

		onButton(slot0_1, slot7, function ()
			if slot0_1.level < slot8_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("jiujiu_expedition_stg_tip"))
			else
				slot0_1:changeSelectTag(slot8_1)
			end
		end, SFX_CONFIRM)
	end

	slot0_1.mapCloseBg = findTF(slot2, "map/closeBg")
	slot0_1.mapOpenBg = findTF(slot2, "map/openBg/bg")
	slot0_1.mapClearBg = findTF(slot2, "map/openBg/clear")
	slot0_1.enterBossUI = findTF(slot0_1._tf, "pop/enterBossUI")
	slot0_1.posMask = findTF(slot2, "map/openBg/posMask")
	slot0_1.tplBgMask = findTF(slot2, "map/openBg/posMask/tplMask")
	slot0_1.poolMasks = {}
	slot0_1.posBottom = findTF(slot2, "map/posBottom")
	slot0_1.tplBottomGrid = findTF(slot2, "map/posBottom/tplBottomGrid")
	slot0_1.poolBottomGrids = {}
	slot0_1.posUp = findTF(slot2, "map/posUp")
	slot0_1.tplUpGrid = findTF(slot2, "map/posUp/tplUpGrid")
	slot0_1.poolUpGrids = {}
	slot0_1.mapDic = {}

	onButton(slot0_1, findTF(slot0_1.enterBossUI, "sure"), function ()
		slot0_1:enterBattle()
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1.enterBossUI, "cancel"), function ()
		slot0_1:hideEnterBossUI()
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot2, "help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_jiujiu_expedition_game.tip
		})
	end, SFX_CONFIRM)
	pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
		cmd = 0,
		activity_id = slot0_1.activityId
	})
	pg.BgmMgr.GetInstance():ContinuePlay()
end

slot0_0.activityUpdate = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy):getActivityById(slot0.activityId)
	slot2 = slot1.data1 == 0 and slot0.stgAmount + 1
	slot0.level = slot2 or slot1.data1
	slot0.complete = slot1.data1 == 0
	slot0.charPos = slot1.data2
	slot0.tickets = slot1.data3
	slot0.gridTypes = slot1.data1_list

	if PLATFORM_CODE == PLATFORM_JP then
		slot2, slot3, slot4, slot5 = JiuJiuExpeditionCollectionMediator.GetCollectionData()

		if slot0.getRewardIndex ~= slot4 then
			slot0.getRewardIndex = slot4

			if slot5 < slot4 then
				slot0:showBookUnLock()
			else
				setActive(slot0.bookUnLock, false)
			end
		end
	end

	slot0.completeBossId = slot1.data4
	slot0.inMessage = false

	if #slot0.gridTypes == 0 then
		slot0.curSelectLevel = slot0.stgAmount
		slot0.chequerConfig = pg.activity_event_chequer[slot0.stgDatas[slot0.curSelectLevel]]
		slot0.chequerMap = Clone(slot0.chequerConfig.chequer_map)

		for slot5 = 1, slot0.chequerMap[1] * slot0.chequerMap[2] do
			table.insert(slot0.gridTypes, ActivityConst.EXPEDITION_TYPE_GOT)
		end
	end

	slot0:changeSelectTag(slot0.level <= slot0.stgAmount and slot0.level or slot0.stgAmount)
end

slot0_0.showBookUnLock = function(slot0_1)
	setImageAlpha(slot0_1.bookUnLock, 1)
	setActive(slot0_1.bookUnLock, true)

	if LeanTween.isTweening(go(slot0_1.bookUnLock)) then
		LeanTween.cancel(go(slot0_1.bookUnLock))
	end

	LeanTween.delayedCall(go(slot0_1.bookUnLock), 3, System.Action(function ()
		LeanTween.alpha(rtf(slot0_1.bookUnLock), 0, 2)
	end))
end

slot0_0.showBaoxiang = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	slot0_1.isTweening = slot0_1.isTweening + 1

	LeanTween.delayedCall(go(slot4_1), 0.5, System.Action(function ()
		local slot0, slot1
		slot0 = slot0_1
		slot0, slot1 = slot0:getPosition(slot1_1, slot2_1)
		slot4_1.localPosition = Vector3(slot0, slot1 + 50, -1)

		setActive(slot4_1, true)
		setActive(findTF(slot4_1, "baoxiang_guan"), true)
		LeanTween.moveLocal(go(slot4_1), Vector3(slot0, slot1, -1), 0.2)

		slot0_1.isTweening = slot0_1.isTweening - 1

		onButton(slot0_1, slot4_1, function ()
			if not slot0_1.isMoveChar and not slot0_1.isOpenBaoxiang then
				slot0_1.isOpenBaoxiang = true

				slot0_1:openBaoxiang(slot4_1, slot3_1)
			end
		end)
	end))
end

slot0_0.openBaoxiang = function(slot0_1, slot1_1, slot2_1)
	setActive(findTF(slot1_1, "baoxiang_guan"), false)
	setActive(findTF(slot1_1, "baoxiang_kai"), true)

	slot0_1.isTweening = slot0_1.isTweening + 1

	LeanTween.delayedCall(go(slot1_1), 1, System.Action(function ()
		slot0_1.isTweening = slot0_1.isTweening - 1

		slot0_1:getGridReward(slot2_1)

		for slot3 = #slot0_1.baoxiangList, 1, -1 do
			if slot0_1.baoxiangList[slot3].tf == slot1_1 then
				table.remove(slot0_1.baoxiangList, slot3)
			end
		end

		slot0_1:returnBaoxiang(slot1_1)

		slot0_1.isOpenBaoxiang = false
	end))
end

slot0_0.changeSelectTag = function(slot0, slot1)
	slot0.curSelectLevel = slot1

	slot0:selectTagChange(slot1 ~= slot0.curSelectLevel)
end

slot0_0.selectTagChange = function(slot0, slot1)
	if slot0.level < slot0.curSelectLevel then
		slot0:changeSelectTag(slot0.level)

		return
	end

	slot0:clear(slot1)
	slot0:updateConfig()
	slot0:updateTag()
	slot0:updateMap()
	slot0:updateGridDatas()
	slot0:updateCharactor()
	slot0:updateUI()
end

slot0_0.updateCharactor = function(slot0_1)
	local slot1, slot2, slot3
	if not slot0_1.complete and slot0_1.curSelectLevel == slot0_1.level and slot0_1.charPos > 0 then
		if slot0_1.charPos ~= slot0_1.curCharPos then
			slot0_1.curCharPos = slot0_1.charPos
			slot1 = slot0_1:getMapByIndex(slot0_1.charPos)

			if slot1 then
				slot0_1.isMoveChar = true
				slot2, slot3 = slot0_1:getPosition(slot1.v, slot1.h)

				slot0_1:moveChar(slot2, slot3, function ()
					slot0_1.isMoveChar = false

					slot0_1:checkExpeditionMap()
				end)
			end
		else
			slot0_1:checkExpeditionMap()
		end
	else
		slot0_1.curCharPos = nil

		slot0_1:hideChar()
	end
end

slot0_0.checkExpeditionMap = function(slot0)
	if slot0.expeditionMap then
		if bit.band(slot0.expeditionMap.type, ActivityConst.EXPEDITION_TYPE_BAOXIANG) ~= 0 then
			-- Nothing
		elseif bit.band(slot0.expeditionMap.type, ActivityConst.EXPEDITION_TYPE_OPEN) ~= 0 then
			slot0:getGridReward(slot0.expeditionMap.mapIndex)
		elseif bit.band(slot0.expeditionMap.type, ActivityConst.EXPEDITION_TYPE_BOSS) ~= 0 then
			if slot0.expeditionMap.mapIndex == slot0.charPos or slot0.expeditionMap.mapIndex == slot0.completeBossId then
				slot0:onClickGrid(slot0.expeditionMap)
			end
		else
			slot0:onClickGrid(slot0.expeditionMap)
		end
	end
end

slot0_0.updateUI = function(slot0)
	local slot2
	setText(slot0.amountText, "x" .. slot0.tickets)
	setText(slot0.stgText, i18n("jiujiu_expedition_game_stg_desc", slot0.curSelectLevel or 1))

	if slot0.curSelectLevel < slot0.level then
		setText(slot0.stgProgress, "100%")
	else
		slot2 = 0

		for slot6 = 1, #slot0.gridTypes do
			if bit.band(slot0.gridTypes[slot6], ActivityConst.EXPEDITION_TYPE_GOT) ~= 0 then
				slot2 = slot2 + 1
			end
		end

		setText(slot0.stgProgress, math.floor(slot2 / slot0.totalNums * 100) .. "%")
	end
end

slot0_0.updateGridDatas = function(slot0)
	local slot5, slot7, slot8, slot9
	if slot0.curSelectLevel == slot0.level then
		for slot4 = 1, #slot0.gridTypes do
			slot5 = slot0:getMapActivityType(slot0.gridTypes[slot4])

			if slot5 == ActivityConst.EXPEDITION_TYPE_OPEN then
				slot0.expeditionMap = slot0:getMapByPosNum(slot4)
			elseif slot5 == ActivityConst.EXPEDITION_TYPE_BOSS and (slot0.completeBossId == slot4 or slot0.charPos == slot4) then
				slot0.expeditionMap = slot0:getMapByPosNum(slot4)
			end
		end
	end

	for slot4 = 1, #slot0.mapDic do
		slot5 = slot0.mapDic[slot4]

		if slot0.curSelectLevel < slot0.level then
			slot0:setMapGridType(slot5, ActivityConst.EXPEDITION_TYPE_GOT)
		else
			slot7 = slot0.gridTypes[slot5.mapIndex]
			slot8 = slot0:getMapActivityType(slot7)
			slot9 = bit.rshift(slot7, 4)

			if (slot0.charPos <= 0 or not slot0.charPos) and slot0.tickets > 0 then
				slot0:setMapGridType(slot5, slot4_0)
			elseif slot8 == ActivityConst.EXPEDITION_TYPE_LOCK and slot0:getGridSideOpen(slot5) and slot0.tickets > 0 then
				slot0:setMapGridType(slot5, slot4_0)
			else
				slot0:setMapGridType(slot5, slot8, slot9)
			end
		end
	end
end

slot0_0.getMapActivityType = function(slot0, slot1)
	if bit.band(slot1, ActivityConst.EXPEDITION_TYPE_GOT) == ActivityConst.EXPEDITION_TYPE_GOT then
		return ActivityConst.EXPEDITION_TYPE_GOT
	elseif bit.band(slot1, ActivityConst.EXPEDITION_TYPE_BOSS) == ActivityConst.EXPEDITION_TYPE_BOSS then
		return ActivityConst.EXPEDITION_TYPE_BOSS
	elseif bit.band(slot1, ActivityConst.EXPEDITION_TYPE_BAOXIANG) == ActivityConst.EXPEDITION_TYPE_BAOXIANG then
		return ActivityConst.EXPEDITION_TYPE_BAOXIANG
	elseif bit.band(slot1, ActivityConst.EXPEDITION_TYPE_OPEN) == ActivityConst.EXPEDITION_TYPE_OPEN then
		return ActivityConst.EXPEDITION_TYPE_OPEN
	end

	return ActivityConst.EXPEDITION_TYPE_LOCK
end

slot0_0.updateConfig = function(slot0)
	local slot1
	slot0.chequerConfig = pg.activity_event_chequer[slot0.stgDatas[slot0.curSelectLevel]]
	slot0.chequerMap = Clone(slot0.chequerConfig.chequer_map)
	slot1 = Clone(slot0.chequerConfig.empty_grid)
	slot0.emptyPosNums = {}

	for slot5 = 1, #slot1 do
		table.insert(slot0.emptyPosNums, slot0:getPosNum(slot1[slot5][1], slot1[slot5][2]))
	end

	slot0.totalNums = slot0.chequerMap[1] * slot0.chequerMap[2] - #slot0.emptyPosNums
end

slot0_0.getGridSideOpen = function(slot0, slot1)
	local slot2, slot3, slot6
	slot2 = slot1.posNum
	slot3 = nil
	slot3 = (slot1.h % 2 ~= 1 or {
		slot2 - 1,
		slot2 + 1,
		slot2 - slot0.chequerMap[2],
		slot2 + slot0.chequerMap[2],
		slot2 + slot0.chequerMap[2] - 1,
		slot2 + slot0.chequerMap[2] + 1
	}) and {
		slot2 - 1,
		slot2 + 1,
		slot2 - slot0.chequerMap[2],
		slot2 + slot0.chequerMap[2],
		slot2 - slot0.chequerMap[2] - 1,
		slot2 - slot0.chequerMap[2] + 1
	}
	slot4 = slot1.v
	slot5 = slot1.h

	for slot9 = #slot3, 1, -1 do
		slot10 = slot3[slot9]
		slot12 = (slot10 - 1) % slot0.chequerMap[2] + 1

		if math.abs(math.ceil(slot10 / slot0.chequerMap[2]) - slot4) > 1 or math.abs(slot12 - slot5) > 1 then
			table.remove(slot3, slot9)
		end
	end

	slot6 = nil

	for slot10 = 1, #slot3 do
		slot6 = slot0:getMapByPosNum(slot3[slot10])

		if slot6 and slot0:getMapIndexType(slot6.mapIndex) == ActivityConst.EXPEDITION_TYPE_GOT then
			return true
		end
	end

	return false
end

slot0_0.getMapByPosNum = function(slot0, slot1)
	if slot1 <= 0 then
		return nil
	end

	if slot1 > slot0.chequerMap[2] * slot0.chequerMap[1] then
		return nil
	end

	for slot5 = 1, #slot0.mapDic do
		if slot0.mapDic[slot5].posNum == slot1 then
			return slot0.mapDic[slot5]
		end
	end

	return nil
end

slot0_0.getMapByIndex = function(slot0, slot1)
	for slot5 = 1, #slot0.mapDic do
		if slot0.mapDic[slot5].mapIndex == slot1 then
			return slot0.mapDic[slot5]
		end
	end

	return nil
end

slot0_0.getMapIndexType = function(slot0, slot1)
	return slot0:getMapActivityType(slot0.gridTypes[slot1])
end

slot0_0.updateMap = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot13, slot14, slot15, slot16
	slot1 = slot0_1.chequerConfig.difficult

	setImageSprite(slot0_1.mapCloseBg, GetSpriteFromAtlas("ui/" .. slot0_1.uiAtlasName .. "_atlas", "map_close_" .. slot1), true)
	setImageSprite(slot0_1.mapOpenBg, GetSpriteFromAtlas("ui/" .. slot0_1.uiAtlasName .. "_atlas", "map_open_" .. slot1), true)
	setImageSprite(slot0_1.mapClearBg, GetSpriteFromAtlas("ui/" .. slot0_1.uiAtlasName .. "_atlas", "map_open_" .. slot1), true)

	slot2 = slot0_1.chequerMap[1]
	slot3 = slot0_1.chequerMap[2]
	slot0_1.mapDic = {}
	slot4 = 0

	for slot8 = 1, slot2 do
		for slot12 = 1, slot3 do
			slot13 = slot0_1:getPosNum(slot8, slot12)
			slot4 = slot4 + 1

			if not table.contains(slot0_1.emptyPosNums, slot13) then
				local slot17_1
				slot14 = slot0_1:getMask()
				slot15 = slot0_1:getBottomGrid()
				slot16 = slot0_1:getUpGrid()

				slot0_1:setMapTfPosition(slot14, slot8, slot12)
				slot0_1:setMapTfPosition(slot15, slot8, slot12)
				slot0_1:setMapTfPosition(slot16, slot8, slot12)

				slot17_1 = {
					mask = slot14,
					bottomGrid = slot15,
					upGrid = slot16,
					v = slot8,
					h = slot12,
					posNum = slot13,
					mapIndex = slot4
				}

				onButton(slot0_1, slot16, function ()
					slot0_1:onClickGrid(slot17_1)
				end, SFX_CONFIRM)
				table.insert(slot0_1.mapDic, slot17_1)
			end
		end
	end
end

slot0_0.setMapGridType = function(slot0, slot1, slot2, slot3)
	local slot4, slot6, slot7, slot8, slot9, slot10
	slot1.type = slot2
	slot1.params = slot3
	slot4 = slot1.mask

	setActive(slot1.bottomGrid, true)

	slot6 = slot1.upGrid
	slot7 = findTF(slot6, "select")
	slot8 = findTF(slot6, "boss")
	slot9 = findTF(slot6, "bottomLight")
	slot10 = findTF(slot6, "outLine")

	setActive(slot4, false)
	setActive(slot7, false)
	setActive(slot10, false)
	setActive(slot8, false)
	setActive(slot9, false)

	if slot2 == ActivityConst.EXPEDITION_TYPE_OPEN or slot2 == ActivityConst.EXPEDITION_TYPE_GOT then
		setActive(slot7, true)
		slot6:SetAsLastSibling()
	elseif slot2 == ActivityConst.EXPEDITION_TYPE_LOCK then
		setActive(slot4, true)
		setActive(slot10, true)
	elseif slot2 == ActivityConst.EXPEDITION_TYPE_BAOXIANG then
		setActive(slot7, true)
		slot0:addBaoXiang(slot1)
		slot6:SetAsLastSibling()
	elseif slot2 == ActivityConst.EXPEDITION_TYPE_BOSS then
		setActive(slot7, true)
		setActive(slot8, true)
		slot6:SetAsLastSibling()
	elseif slot2 == slot4_0 then
		setActive(slot4, true)
		setActive(slot7, true)
		setActive(slot9, true)
		slot6:SetAsLastSibling()
	end
end

slot0_0.addBaoXiang = function(slot0, slot1)
	for slot5 = 1, #slot0.baoxiangList do
		if slot0.baoxiangList[slot5].mapIndex == slot1.mapIndex then
			return
		end
	end

	slot2 = slot0:getBaoxiang()

	slot0:showBaoxiang(slot1.v, slot1.h, slot1.mapIndex, slot2)
	table.insert(slot0.baoxiangList, {
		tf = slot2,
		mapIndex = slot1.mapIndex
	})
end

slot0_0.setMapTfPosition = function(slot0, slot1, slot2, slot3)
	slot4, slot5 = slot0:getPosition(slot2, slot3)
	slot1.localPosition = Vector3(slot4, slot5, 0)
end

slot0_0.updateTag = function(slot0)
	local slot5
	for slot4 = 1, #slot0.stgTags do
		slot5 = slot0.stgTags[slot4]

		if slot4 <= slot0.level then
			setActive(findTF(slot5, "open"), true)
			setActive(findTF(slot5, "close"), false)
		else
			setActive(findTF(slot5, "open"), false)
			setActive(findTF(slot5, "close"), true)
		end

		if slot4 == slot0.curSelectLevel then
			setActive(findTF(slot5, "open/on"), true)
			setActive(findTF(slot5, "open/off"), false)
		else
			setActive(findTF(slot5, "open/on"), false)
			setActive(findTF(slot5, "open/off"), true)
		end
	end
end

slot0_0.onClickGrid = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1.type
	slot3 = slot1.mapIndex
	slot4 = slot1.v
	slot5 = slot1.h

	if slot2 == slot4_0 then
		if not slot0.isMoveChar then
			slot0:openGrid(slot1.mapIndex)
		end
	elseif slot2 == ActivityConst.EXPEDITION_TYPE_BOSS then
		slot0.bossId = slot1.params

		if slot0.completeBossId == slot1.mapIndex then
			slot0:getGridReward(slot0.completeBossId)

			if PLATFORM_CODE == PLATFORM_JP then
				slot0:showBookUnLock()
			end
		elseif not slot0.isMoveChar and slot0.isTweening == 0 and not slot0.isOpenBaoxiang then
			slot0:showEnterBossUI()
		end
	elseif slot2 == ActivityConst.EXPEDITION_TYPE_LOCK and slot0.tickets <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("jiujiu_expedition_amount_tip"))
	end
end

slot0_0.moveChar = function(slot0_1, slot1_1, slot2_1, slot3_1)
	if LeanTween.isTweening(go(slot0_1.charactor)) then
		LeanTween.cancel(go(slot0_1.charactor))
	end

	if isActive(slot0_1.charactor) then
		slot0_1:hideChar(function ()
			slot0_1:showChar(slot1_1, slot2_1, slot3_1)
		end)
	else
		slot0_1:showChar(slot1_1, slot2_1, slot3_1)
	end
end

slot0_0.showChar = function(slot0_1, slot1, slot2, slot3_1)
	local slot4
	slot0_1.charactor.localPosition = Vector3(slot1, slot2 + slot1_0)

	setActive(slot0_1.charactor, true)

	slot4 = LeanTween.value(go(slot0_1.charactor), 0, 1, 0.2)

	slot4:setOnUpdate(System.Action_float(function (slot0)
		GetComponent(slot0_1.charactor, typeof(CanvasGroup)).alpha = slot0
	end))

	slot4 = LeanTween.moveLocal(go(slot0_1.charactor), Vector3(slot1, slot2, 0), 0.2)

	slot4:setOnComplete(System.Action(function ()
		if slot3_1 then
			slot3_1()
		end
	end))
end

slot0_0.hideChar = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = LeanTween.value(go(slot0_1.charactor), 1, 0, 0.2)

	slot2:setOnUpdate(System.Action_float(function (slot0)
		GetComponent(slot0_1.charactor, typeof(CanvasGroup)).alpha = slot0
	end))

	slot2 = slot0_1.charactor.localPosition
	slot3 = LeanTween.moveLocal(go(slot0_1.charactor), Vector3(slot2.x, slot2.y + slot1_0, 0), 0.2)

	slot3:setOnComplete(System.Action(function ()
		setActive(slot0_1.charactor, false)

		if slot1_1 then
			slot1_1()
		end
	end))
end

slot0_0.enterBattle = function(slot0)
	slot0:hideEnterBossUI()
	pg.m02:sendNotification(GAME.BEGIN_STAGE, {
		system = SYSTEM_REWARD_PERFORM,
		stageId = slot0.bossId
	})

	slot0.bossId = nil
end

slot0_0.openGrid = function(slot0, slot1)
	if slot0.inMessage then
		return
	end

	slot0.inMessage = true

	pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
		cmd = 1,
		activity_id = slot0.activityId,
		arg1 = slot1
	})
end

slot0_0.getGridReward = function(slot0, slot1)
	if slot0.inMessage then
		return
	end

	slot0.inMessage = true

	pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
		cmd = 2,
		activity_id = slot0.activityId,
		arg1 = slot1
	})
end

slot0_0.showEnterBossUI = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0.enterBossUI)
	setActive(slot0.enterBossUI, true)
end

slot0_0.hideEnterBossUI = function(slot0)
	setActive(slot0.enterBossUI, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.enterBossUI)
end

slot0_0.getPosNum = function(slot0, slot1, slot2)
	return (slot1 - 1) * slot0.chequerMap[2] + slot2
end

slot0_0.clear = function(slot0, slot1)
	for slot5 = 1, #slot0.mapDic do
		slot6 = slot0.mapDic[slot5]

		slot0:returnBottomGrid(slot6.bottomGrid)
		slot0:returnMask(slot6.mask)
		slot0:returnUpGrid(slot6.upGrid)
	end

	slot0.mapDic = {}

	if slot1 then
		for slot5 = 1, #slot0.baoxiangList do
			if LeanTween.isTweening(go(slot0.baoxiangList[slot5].tf)) then
				LeanTween.cancel(go(slot0.baoxiangList[slot5].tf))
			end

			slot0:returnBaoxiang(slot0.baoxiangList[slot5].tf)
		end

		slot0.baoxiangList = {}
	end

	slot0.expeditionMap = nil
end

slot0_0.getBaoxiang = function(slot0)
	local slot1
	slot1 = nil

	if #slot0.poolBaoxiangList > 0 then
		slot1 = table.remove(slot0.poolBaoxiangList, #slot0.poolBaoxiangList)
	else
		slot1 = tf(instantiate(slot0.tplBaoxiang))

		setParent(slot1, slot0.posCharactor)
	end

	setActive(findTF(slot1, "baoxiang_guan"), true)
	setActive(findTF(slot1, "baoxiang_kai"), false)

	return slot1
end

slot0_0.returnBaoxiang = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.poolBaoxiangList, slot1)
end

slot0_0.getMask = function(slot0)
	local slot1
	slot1 = nil

	if #slot0.poolMasks > 0 then
		slot1 = table.remove(slot0.poolMasks, #slot0.poolMasks)
	else
		slot1 = tf(instantiate(slot0.tplBgMask))

		setParent(slot1, slot0.posMask)
	end

	setActive(slot1, true)

	return slot1
end

slot0_0.returnMask = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.poolMasks, slot1)
end

slot0_0.getBottomGrid = function(slot0)
	local slot1
	slot1 = nil

	if #slot0.poolBottomGrids > 0 then
		slot1 = table.remove(slot0.poolBottomGrids, #slot0.poolBottomGrids)
	else
		slot1 = tf(instantiate(slot0.tplBottomGrid))

		setParent(slot1, slot0.posBottom)
	end

	setActive(slot1, true)

	return slot1
end

slot0_0.returnBottomGrid = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.poolBottomGrids, slot1)
end

slot0_0.getUpGrid = function(slot0)
	local slot1
	slot1 = nil

	if #slot0.poolUpGrids > 0 then
		slot1 = table.remove(slot0.poolUpGrids, #slot0.poolUpGrids)
	else
		slot1 = tf(instantiate(slot0.tplUpGrid))

		setParent(slot1, slot0.posUp)
	end

	setActive(slot1, true)

	return slot1
end

slot0_0.returnUpGrid = function(slot0, slot1)
	setActive(slot1, false)
	table.insert(slot0.poolUpGrids, slot1)
end

slot0_0.getPosition = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = (slot2 - 1) * slot2_0
	slot4 = -(slot1 - 1) * slot3_0

	if slot2 % 2 == 0 then
		slot4 = slot4 + slot3_0 / 2
	end

	return slot3, slot4
end

slot0_0.willExit = function(slot0)
	if LeanTween.isTweening(go(slot0.charactor)) then
		LeanTween.cancel(go(slot0.charactor))
	end

	for slot4 = 1, #slot0.baoxiangList do
		if LeanTween.isTweening(go(slot0.baoxiangList[slot4].tf)) then
			LeanTween.cancel(go(slot0.baoxiangList[slot4].tf))
		end
	end

	if LeanTween.isTweening(go(slot0.bookUnLock)) then
		LeanTween.cancel(go(slot0.bookUnLock))
	end
end

return slot0_0
