local slot0, slot8, slot9, slot10, slot12, slot13, slot20, slot21, slot22, slot26, slot28, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot11_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot23_0, slot24_0, slot25_0, slot27_0, slot29_0, slot30_0, slot31_0, slot32_0
slot0 = class("MonopolyPtScene", import("..base.BaseUI"))
slot0.story = false
slot1_0 = 312011
slot2_0 = 312010
slot3_0 = "kaibaoxiang_boss"
slot4_0 = "kaibaoxiang_putong"
slot5_0 = "unknown3"
slot0.battle = false
slot6_0 = {
	201211,
	401231,
	301051,
	101171
}
slot7_0 = {
	201217,
	431232,
	331055,
	131171
}
slot8 = 0.6
slot9 = 100
slot10 = "dafuweng_walk"
slot11_0 = "stand"
slot12 = "dafuweng_stand"
slot13 = "dafuweng_jump"
slot14_0 = "dafuweng_run"
slot15_0 = "dafuweng_touch"
slot16_0 = "maoxian_baoxiang"
slot17_0 = "maoxian_gold"
slot18_0 = "maoxian_item"
slot19_0 = "maoxian_oil"
slot20 = 35
slot21 = 1
slot22 = 2
slot23_0 = "back"
slot24_0 = "mid"
slot25_0 = "front"
slot26 = 2
slot27_0 = 1920
slot28 = 1080
slot29_0 = false
slot30_0 = 0
slot31_0 = {
	700,
	1400,
	2100,
	2800,
	3500,
	4200,
	4900,
	5600,
	6300,
	7000,
	9000,
	9650,
	10200,
	10900,
	11600,
	12300,
	13000,
	13800,
	14500,
	15430
}

slot0.getUIName = function(slot0)
	return "MonopolyPtUI"
end

slot0.init = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:initEvent()
	slot0:activityDataUpdata()
	slot0:updataUI()
	slot0:initMap()
end

slot0.initMap = function(slot0_1)
	local slot1, slot2
	if slot0_1.useCount < 9 then
		slot0_1:createMap("ground_1")
	elseif slot0_1.useCount == 9 then
		slot0_1:createMap("ground_2")
		slot0_1:createMap("ground_3")
		slot0_1:createMap("ground_4")
	elseif slot0_1.useCount == 10 then
		slot0_1:createMap("ground_3")
		slot0_1:createMap("ground_4")
	elseif slot0_1.useCount > 9 and slot0_1.useCount < 19 then
		slot0_1:createMap("ground_4")
	elseif slot0_1.useCount == 19 then
		slot0_1:createMap("ground_5")

		if MonopolyPtScene.battle then
			LeanTween.delayedCall(go(slot0_1._tf), 1, System.Action(function ()
				local slot0, slot1, slot2
				slot0 = slot0_1:getPtData()
				slot1, slot2 = slot0:GetResProgress()

				pg.m02:sendNotification(GAME.ACT_NEW_PT, {
					cmd = 1,
					activity_id = slot0:GetId(),
					arg1 = slot2
				})
			end))

			if slot0_1.baoxiangModel then
				local slot1_1
				slot1_1 = slot0_1.baoxiangModel:GetComponent(typeof(SpineAnimUI))

				slot0_1:setModelAnim(slot1_1, "boss_kaiqi", 1, function ()
					slot0_1:setModelAnim(slot1_1, "boss_kai", 0, nil)
				end)
				slot0_1:changeCharAction(slot16_0, 1, nil)
			else
				slot0_1.baoxiangKai = true
			end

			if slot0_1.anims then
				slot0_1:changeCharAction(slot16_0, 1, nil)
			else
				slot0_1.charMaoxian = true
			end
		end
	elseif slot0_1.useCount >= 20 then
		slot0_1:createMap("ground_5")
	end

	if slot0_1.useCount > 0 then
		if MonopolyPtScene.battle and slot0_1.useCount >= 19 then
			slot0_1:updateMap(slot31_0[#slot31_0])
		else
			slot0_1:updateMap(slot31_0[slot0_1.useCount])
		end

		for slot4 = 1, 20 do
			slot0_1.translate.anchoredPosition = Vector2(slot0_1.mid.anchoredPosition.x + slot0_1.distance, 0)

			if slot0_1.mapTf:InverseTransformPoint(slot0_1.translate.position).x <= slot27_0 - 600 then
				slot0_1:createMap()
			end
		end
	end

	if slot0_1.useCount == 0 and not MonopolyPtScene.story then
		slot1 = slot0_1:getStoryData(0)

		setActive(slot0_1.btnStart, false)
		setActive(slot0_1.btnBack, false)
		setActive(slot0_1.btnMain, false)
		setActive(slot0_1.labelDropShip, false)

		slot2 = pg.NewStoryMgr.GetInstance()

		slot2:Play(slot1, function ()
			MonopolyPtScene.story = true

			setActive(slot0_1.btnStart, true)
			setActive(slot0_1.btnBack, true)
			setActive(slot0_1.btnMain, true)
			setActive(slot0_1.labelDropShip, false)
			slot0_1:updataUI()
		end, true, true)
	end
end

slot32_0 = {
	1,
	1,
	1,
	2,
	3,
	4,
	4,
	4,
	5
}

slot0.createMap = function(slot0_1, slot1)
	local slot3, slot4, slot6, slot8, slot10, slot5_1
	if not slot0_1.mapIndexs then
		slot0_1.mapIndexs = Clone(slot32_0)
	end

	if #slot0_1.mapIndexs == 0 then
		return
	end

	slot1 = "ground_" .. table.remove(slot0_1.mapIndexs, 1)

	if slot1 == "ground_2" or slot1 == "ground_3" or slot1 == "ground_5" then
		if not slot0_1.onceMap then
			slot0_1.onceMap = {}
		end

		if table.contains(slot0_1.onceMap, slot1) then
			return
		else
			table.insert(slot0_1.onceMap, slot1)
		end
	end

	slot3 = tf(Instantiate(findTF(slot0_1.groundTf, slot1)))
	slot4 = findTF(slot3, "back")

	SetParent(slot4, slot0_1.back)
	setActive(slot4, true)

	slot4.anchoredPosition = Vector2(slot0_1.distance, 0)

	slot4:SetAsFirstSibling()

	slot5_1 = findTF(slot3, "mid")

	SetParent(slot5_1, slot0_1.mid)
	setActive(slot5_1, true)

	slot5_1.anchoredPosition = Vector2(slot0_1.distance, 0)
	slot6 = findTF(slot3, "front")

	SetParent(slot6, slot0_1.front)
	setActive(slot6, true)

	slot6.anchoredPosition = Vector2(slot0_1.distance, 0)

	Destroy(slot3)

	slot0_1.distance = slot0_1.distance + slot3.sizeDelta.x

	if slot0_1.cellPos then
		slot0_1.cellPos:SetAsLastSibling()
	end

	if slot0_1.char then
		slot0_1.char:SetAsLastSibling()
	end

	if slot1 == "ground_2" then
		slot0_1.housePosition = findTF(slot5_1, "house/img").position
	elseif slot1 == "ground_5" then
		slot0_1.endPosition = findTF(slot5_1, "house/img").position
	end

	if slot1 == "ground_2" then
		slot8 = Ship.New({
			configId = slot1_0,
			skin_id = slot2_0
		})
		slot10 = PoolMgr.GetInstance()

		slot10:GetSpineChar(slot8:getPrefab(), true, function (slot0)
			slot0_1.mingShimodel = slot0
			slot0_1.mingShimodel.transform.localScale = Vector3(0.4, 0.4, 0.4)
			slot0_1.mingShimodel.transform.localPosition = Vector3.zero

			slot0_1.mingShimodel.transform:SetParent(findTF(slot5_1, "house/char"), false)
			slot0_1:setModelAnim(slot0_1.mingShimodel:GetComponent(typeof(SpineAnimUI)), slot11_0, 0, nil)
		end)
	elseif slot1 == "ground_5" then
		if slot0_1.useCount <= 19 and not MonopolyPtScene.battle then
			slot8 = PoolMgr.GetInstance()

			slot8:GetSpineChar(slot5_0, true, function (slot0)
				slot0_1.enemyModel = slot0
				slot0_1.enemyModel.transform.localScale = Vector3(0.4, 0.4, 0.4)
				slot0_1.enemyModel.transform.localPosition = Vector3.zero

				slot0_1.enemyModel.transform:SetParent(findTF(slot5_1, "house/enemy"), false)
				slot0_1:setModelAnim(slot0_1.enemyModel:GetComponent(typeof(SpineAnimUI)), "normal", 0, nil)
			end)
		else
			slot8 = PoolMgr.GetInstance()

			slot8:GetSpineChar(slot3_0, true, function (slot0)
				local slot1
				slot0_1.baoxiangModel = slot0
				slot0_1.baoxiangModel.transform.localScale = Vector3(0.3, 0.3, 0.3)
				slot0_1.baoxiangModel.transform.localPosition = Vector3.zero

				slot0_1.baoxiangModel.transform:SetParent(findTF(slot5_1, "house/baoxiang"), false)

				slot1 = slot0_1.baoxiangModel:GetComponent(typeof(SpineAnimUI))

				if slot0_1.baoxiangKai then
					local slot2_2
					slot0_1.baoxiangKai = false
					slot2_2 = slot0_1.baoxiangModel:GetComponent(typeof(SpineAnimUI))

					slot0_1:setModelAnim(slot2_2, "boss_kaiqi", 1, function ()
						slot0_1:setModelAnim(slot2_2, "boss_kai", 0, nil)
					end)
					slot0_1:changeCharAction(slot16_0, 1, nil)

					return
				end

				if slot0_1.useCount >= 20 then
					slot0_1:setModelAnim(slot1, "boss_kai", 0, nil)
				else
					slot0_1:setModelAnim(slot1, "boss_guan", 0, nil)
					setActive(slot0_1.baoxiangModel, false)
				end
			end)
		end
	end
end

slot0.initData = function(slot0_1)
	local slot1
	slot0_1.distance = 0
	slot0_1.moveDistance = 0
	slot0_1.activityId = slot0_1.contextData.config_id
	slot0_1.leftCount = 0
	slot0_1.inAnimatedFlag = false
	slot0_1.lastBonusTimes = 0
	slot0_1.baoxiangCells = {}
	slot1 = pg.activity_template[slot0_1.activityId]
	slot0_1.storys = slot1.config_client.story
	slot0_1.battles = slot1.config_client.battle
	slot0_1.awardsTimer = Timer.New(function ()
		local slot4, slot5
		if slot0_1.awardTfs and #slot0_1.awardTfs > 0 then
			for slot3 = #slot0_1.awardTfs, 1, -1 do
				slot4 = slot0_1.awardTfs[slot3]
				slot5 = slot4.anchoredPosition
				slot5.y = slot5.y + 3

				if slot5.y >= 150 then
					Destroy(table.remove(slot0_1.awardTfs, slot3))
				else
					slot4.anchoredPosition = slot5
				end
			end
		end
	end, 0.03333333333333333, -1)

	slot0_1.awardsTimer:Start()
end

slot0.initUI = function(slot0_1)
	local slot9, slot11
	slot0_1._ad = findTF(slot0_1._tf, "AD")
	slot0_1.char = findTF(slot0_1._ad, "map/mask/container/mid/char")
	slot0_1.btnStart = findTF(slot0_1._ad, "btnStart")
	slot0_1.btnBack = findTF(slot0_1._ad, "btnBack")
	slot0_1.labelCount = findTF(slot0_1._ad, "btnStart/txt")

	setActive(slot0_1.btnStart, true)

	slot0_1.btnMain = findTF(slot0_1._ad, "btnMain")
	slot0_1.labelDropShip = findTF(slot0_1._ad, "labelDropShip")
	slot0_1.mapTf = findTF(slot0_1._ad, "map")
	slot0_1.container = findTF(slot0_1._ad, "map/mask/container")
	slot0_1.back = findTF(slot0_1._ad, "map/mask/container/back")
	slot0_1.mid = findTF(slot0_1._ad, "map/mask/container/mid")
	slot0_1.front = findTF(slot0_1._ad, "map/mask/container/front")
	slot0_1.cellPos = findTF(slot0_1._ad, "map/mask/container/mid/posCell")
	slot0_1.tplCell = findTF(slot0_1._ad, "tplCell")
	slot0_1.mapCells = {}
	slot0_1.curCellIndex = nil
	slot0_1.translate = findTF(slot0_1.container, "translate")
	slot0_1.awardTf = findTF(slot0_1._ad, "awardTpl")
	slot0_1.awardParent = findTF(slot0_1.char, "award")
	slot0_1.groundTf = findTF(slot0_1._ad, "map/mask/container/ground")

	setActive(slot0_1.groundTf, false)

	slot0_1.models = {}
	slot0_1.anims = {}
	slot0_1.modelIds = {}
	slot0_1.clickModelTime = {}

	for slot4 = 1, #slot6_0 do
		local slot5_1, slot6_1
		slot5_1 = slot4
		slot6_1 = slot6_0[slot4]
		slot9 = Ship.New({
			configId = slot6_1,
			skin_id = slot7_0[slot4]
		})
		slot11 = PoolMgr.GetInstance()

		slot11:GetSpineChar(slot9:getPrefab(), true, function (slot0_2)
			local slot1_2
			slot0_2.transform.localScale = Vector3.one
			slot0_2.transform.localPosition = Vector3(0, 0, 0)
			slot0_2.transform.anchorMin = Vector2(0.5, 0)
			slot0_2.transform.anchorMax = Vector2(0.5, 0)

			slot0_2.transform:SetParent(findTF(slot0_1.char, slot5_1), false)

			slot1_2 = slot0_2:GetComponent(typeof(SpineAnimUI))

			table.insert(slot0_1.modelIds, slot6_1)
			table.insert(slot0_1.models, slot0_2)
			table.insert(slot0_1.anims, slot1_2)

			if #slot0_1.anims == #slot6_0 then
				if slot0_1.charMaoxian then
					slot0_1.charMaoxian = false

					slot0_1:changeCharAction(slot16_0, 0, nil)
				else
					slot0_1:changeCharAction(slot11_0, 0, nil)
				end
			end

			table.insert(slot0_1.clickModelTime, 0)
			onButton(slot0_1._binder, findTF(slot0_1.char, slot5_1).transform, function ()
				local slot0
				if not slot1_2 or not slot0_2 or slot0_1.inAnimatedFlag then
					return
				end

				if Time.time - slot0_1.clickModelTime[slot5_1] < 3 then
					return
				end

				slot0_1.clickModelTime[slot5_1] = Time.time

				if LeanTween.isTweening(go(slot0_1.cellPos)) then
					return
				end

				slot0 = slot0_1

				slot0:setModelAnim(slot1_2, slot15_0, 1, function ()
					slot0_1:setModelAnim(slot1_2, slot11_0, 0, nil)
				end)
			end, SFX_PANEL)
		end)
	end
end

slot0.initEvent = function(slot0_1)
	onButton(slot0_1._binder, slot0_1.btnStart, function ()
		local slot0, slot2, slot4, slot7, slot8_2
		if slot0_1.leftCount and slot0_1.leftCount <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

			return
		end

		slot0 = {}
		slot2 = slot0_1:getPtData():GetAward()
		slot4 = getProxy(PlayerProxy):getRawData()
		slot7, slot8_2 = Task.StaticJudgeOverflow(slot4.gold, slot4.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
			{
				slot2.type,
				slot2.id,
				slot2.count
			}
		})

		if slot7 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot8_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:start()
		end)
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1._binder, slot0_1.btnMain, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
end

slot0.getPtData = function(slot0)
	return ActivityPtData.New(getProxy(ActivityProxy):getActivityById(slot0.activityId))
end

slot0.addAwards = function(slot0, slot1)
	if not slot0.awardTfs then
		slot0.awardTfs = {}
	end

	for slot5 = 1, #slot1 do
		slot7 = tf(instantiate(go(slot0.awardTf)))

		setParent(slot7, slot0.awardParent)
		updateDrop(slot7, slot1[slot5])

		slot7.anchoredPosition = Vector2(0, 0)

		setActive(slot7, true)
		table.insert(slot0.awardTfs, slot7)
	end
end

slot0.start = function(slot0)
	if slot0.inAnimatedFlag then
		return
	end

	if slot0.leftCount and slot0.leftCount <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

		return
	end

	slot0:changeAnimeState(true)
	slot0:move(slot14_0, function ()
	end)
end

slot0.checkCountStory = function(slot0, slot1)
	local slot5, slot2_1
	slot2_1 = slot0.useCount
	slot5 = _.detect(slot0.activity:getDataConfig("story") or {}, function (slot0)
		return slot0[1] == slot2_1
	end)

	if slot5 then
		pg.NewStoryMgr.GetInstance():Play(slot5[2], slot1)
	else
		slot1()
	end
end

slot0.changeAnimeState = function(slot0, slot1, slot2)
	if slot1 then
		slot0.btnStart:GetComponent(typeof(Image)).raycastTarget = false
		slot0.inAnimatedFlag = true
	else
		slot0.inAnimatedFlag = false
		slot0.btnStart:GetComponent(typeof(Image)).raycastTarget = true
	end

	setActive(slot0.btnStart, not slot1)
end

slot0.updataActivity = function(slot0, slot1)
	slot0:activityDataUpdata()
	slot0:updataUI()

	if slot0.useCount == 9 then
		slot0:createMap("ground_2")
		slot0:createMap("ground_3")
	elseif slot0.useCount == 19 then
		slot0:createMap("ground_5")
	end
end

slot0.activityDataUpdata = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot2 = ActivityPtData.New(getProxy(ActivityProxy):getActivityById(slot0.activityId))
	slot3, slot4, slot5 = slot2:GetResProgress()
	slot6 = slot2:GetLevel()
	slot7 = slot2:CanGetAward()
	slot8 = slot2:CanGetNextAward()
	slot9 = 20 - slot6
	slot10 = math.floor(slot3 / 500) - slot6

	if slot9 < slot10 then
		slot10 = slot9
	end

	slot0.useCount = slot6
	slot0.leftCount = slot10

	if slot29_0 then
		slot30_0 = slot30_0 + 1
		slot0.useCount = slot30_0
		slot0.leftCount = 20 - slot30_0
	end

	slot0.leftLastDrop = 20 - slot0.useCount
end

slot0.updataUI = function(slot0)
	if slot0.leftLastDrop then
		setText(findTF(slot0.labelDropShip, "text"), "" .. slot0.leftLastDrop)
		setActive(slot0.labelDropShip, slot0.leftLastDrop > 0)
	end

	setText(slot0.labelCount, slot0.leftCount)

	if slot0.useCount >= 20 then
		setActive(slot0.btnStart, false)
	end
end

slot0.updataChar = function(slot0)
	if not isActive(slot0.char) then
		SetActive(slot0.char, true)
		slot0.char:SetAsLastSibling()
	end
end

slot0.move = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = {}

	table.insert(slot3, function (slot0_2)
		local slot1, slot2, slot4, slot5, slot6, slot3_2
		if slot0_1.useCount >= #slot31_0 then
			slot0_1.useCount = #slot31_0 - 1
		end

		slot1 = slot31_0[slot0_1.useCount + 1] - slot0_1.moveDistance

		if slot0_1.useCount == 9 and slot0_1.housePosition then
			-- Nothing
		elseif slot0_1.useCount == 19 and slot0_1.endPosition then
			-- Nothing
		elseif slot0_1.useCount == 10 then
			slot0_1:createCell(slot1)
		else
			slot0_1:createCell(slot1)
		end

		slot2 = slot1 / 250
		slot3_2 = 0

		slot0_1:changeCharAction(slot1_1, 0, nil)

		slot4 = slot1 / (slot2 / 0.6)
		slot5 = 0

		if LeanTween.isTweening(go(slot0_1.cellPos)) then
			LeanTween.cancel(go(slot0_1.cellPos))
		end

		slot6 = LeanTween.value(go(slot0_1.cellPos), 0, slot1, slot2)
		slot6 = slot6:setEase(LeanTweenType.linear)
		slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
			slot0_1:updateMap(slot0 - slot3_2)

			slot3_2 = slot0
		end))

		slot6:setOnComplete(System.Action(function ()
			local slot0, slot1, slot4, slot6, slot2_3, slot3_3
			slot0 = nil

			if slot0_1.useCount > 1 then
				slot0 = slot0_1:getStoryData(slot0_1.useCount + 1)
			end

			slot1 = slot0_1
			slot1 = slot1:getBattle(slot0_1.useCount + 1)
			slot2_3 = slot0_1.useCount + 1
			slot3_3 = slot0_1

			slot3_3:changeCharAction(slot11_0, 0, nil)

			slot3_3 = function()
				local slot0, slot1, slot5
				slot0 = slot0_1:getPtAwardData(slot2_3)

				assert(slot0)

				if slot0[1] == 1 and slot0[2] == 1 then
					slot1 = slot0_1

					slot1:setModelAnim(slot0_1.anims[1], slot17_0, 1, function ()
						slot0_1:setModelAnim(slot0_1.anims[1], slot11_0, 0)
					end)
				elseif slot0[1] == 1 and slot0[2] == 2 then
					slot1 = slot0_1

					slot1:setModelAnim(slot0_1.anims[1], slot19_0, 1, function ()
						slot0_1:setModelAnim(slot0_1.anims[1], slot11_0, 0)
					end)
				elseif slot0[1] == 2 and slot0[2] == 54016 then
					slot1 = slot0_1

					slot1:setModelAnim(slot0_1.anims[1], slot18_0, 1, function ()
						slot0_1:setModelAnim(slot0_1.anims[1], slot11_0, 0)
					end)
				else
					local slot4_4
					slot1 = slot0_1
					slot4_4 = slot16_0

					slot1:setModelAnim(slot0_1.anims[1], slot4_4, 1, function ()
						slot0_1:setModelAnim(slot0_1.anims[1], slot11_0, 0)
					end)
				end

				for slot4_4 = 2, #slot0_1.anims do
					slot5 = slot0_1

					slot5:setModelAnim(slot0_1.anims[slot4_4], slot16_0, 1, function ()
						slot0_1:setModelAnim(slot0_1.anims[slot4_4], slot11_0, 0)
					end)
				end
			end

			if slot0_1.putongModel then
				local slot5_3
				slot4 = slot0_1.putongModel
				slot5_3 = slot4:GetComponent(typeof(SpineAnimUI))
				slot6 = slot0_1

				slot6:setModelAnim(slot5_3, "putong_kaiqi", 1, function ()
					if slot5_3 then
						slot0_1:setModelAnim(slot5_3, "putong_kai", 0, nil)
					end
				end)

				slot0_1.putongModel = nil
			end

			if slot0 and tonumber(slot0) ~= 0 then
				slot4 = pg.NewStoryMgr.GetInstance()

				slot4:Play(slot0, function ()
					if slot3_3 then
						slot3_3()
					end

					LeanTween.delayedCall(go(slot0_1._tf), 1, System.Action(function ()
						slot0_2()
					end))
				end, true, true)
			elseif slot0_1.useCount == 19 and tonumber(slot1) ~= 0 and not MonopolyPtScene.battle then
				MonopolyPtScene.battle = true

				pg.m02:sendNotification(GAME.BEGIN_STAGE, {
					system = SYSTEM_PERFORM,
					stageId = tonumber(slot1)
				})
			else
				if slot3_3 then
					slot3_3()
				end

				LeanTween.delayedCall(go(slot0_1._tf), 1, System.Action(function ()
					slot0_2()
				end))
			end
		end))
	end)
	table.insert(slot3, function (slot0)
		local slot1, slot2, slot3
		slot1 = slot0_1:getPtData()
		slot2, slot3 = slot1:GetResProgress()

		pg.m02:sendNotification(GAME.ACT_NEW_PT, {
			cmd = 1,
			activity_id = slot1:GetId(),
			arg1 = slot3
		})
		slot0_1:changeAnimeState(false)
		slot0_1:updataActivity()
		slot0()
	end)
	seriesAsync(slot3, slot2)
end

slot0.getBattle = function(slot0, slot1)
	for slot5 = 1, #slot0.battles do
		if slot0.battles[slot5][1] == slot1 then
			return slot0.battles[slot5][2]
		end
	end

	return nil
end

slot0.getStoryData = function(slot0, slot1)
	for slot5 = 1, #slot0.storys do
		if slot0.storys[slot5][1] == slot1 then
			return slot0.storys[slot5][2]
		end
	end

	return nil
end

slot0.createCell = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot3_1
	slot3_1 = tf(instantiate(go(slot0_1.tplCell)))
	slot3_1.localPosition = Vector3(slot0_1.cellPos:InverseTransformPoint(slot0_1.char.position).x + slot1 + 100, 0, 0)
	slot3_1.localScale = Vector3(0.5, 0.5, 0.5)

	setActive(findTF(slot3_1, "bg_gold"), false)
	setActive(findTF(slot3_1, "bg_oil"), false)
	setActive(findTF(slot3_1, "bg_item"), false)

	slot5 = slot0_1:getPtAwardData(slot0_1.useCount + 1)

	if slot5 then
		if slot5[1] == 1 and slot5[2] == 1 then
			setActive(findTF(slot3_1, "bg_gold"), true)
		elseif slot5[1] == 1 and slot5[2] == 2 then
			setActive(findTF(slot3_1, "bg_oil"), true)
		elseif slot5[1] == 2 and slot5[2] == 54016 then
			setActive(findTF(slot3_1, "bg_item"), true)
		else
			slot6 = PoolMgr.GetInstance()

			slot6:GetSpineChar(slot4_0, true, function (slot0)
				if slot3_1 then
					slot0.transform.localScale = Vector3(0.5, 0.5, 0.5)
					slot0.transform.localPosition = Vector3.zero

					slot0.transform:SetParent(findTF(slot3_1, "baoxiang"), false)
					slot0_1:setModelAnim(slot0:GetComponent(typeof(SpineAnimUI)), "putong_guan", 0, nil)

					slot0_1.putongModel = slot0
				else
					table.insert(slot0_1.baoxiangCells, slot0)
					setActive(slot0, false)
				end
			end)
		end
	else
		setActive(findTF(slot3_1, "bg_item"), true)
	end

	setActive(slot3_1, true)
	setParent(slot3_1, slot0_1.cellPos)
	table.insert(slot0_1.mapCells, slot3_1)
end

slot0.getPtAwardData = function(slot0, slot1)
	if not slot0.ptDatas then
		slot0.ptDatas = pg.activity_event_pt[slot0.activityId].drop_client
	end

	if slot1 <= #slot0.ptDatas then
		return slot0.ptDatas[slot1]
	end

	return nil
end

slot0.insertMapTf = function(slot0, slot1, slot2, slot3)
	if slot2 == slot23_0 then
		SetParent(slot1, findTF(slot0.container, "back"))
	elseif slot2 == slot24_0 then
		SetParent(slot1, findTF(slot0.container, "mid"))
	elseif slot2 == slot25_0 then
		SetParent(slot1, findTF(slot0.container, "front"))
	else
		print("没有配置层级，无法分配背景tf")
	end

	setActive(slot1, true)

	slot1.anchoredPosition = Vector2(slot3, 0)
end

slot0.sortMap = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6 = 1, #slot0.mapGround do
		if slot0.mapGround[slot6].layer == slot1 then
			table.insert(slot2, slot0.mapGround[slot6])
		end
	end

	table.sort(slot2, function (slot0, slot1)
		if slot1.index < slot0.index then
			return false
		elseif slot0.index < slot1.index then
			return true
		end
	end)

	for slot6 = 1, #slot2 do
		for slot11, slot12 in ipairs(slot2[slot6].tfs) do
			slot12:SetAsLastSibling()
		end
	end
end

slot0.getGround = function(slot0, slot1)
	local slot6
	for slot5 = 1, #slot0.mapGround do
		slot6 = slot0.mapGround[slot5]

		if slot6.name == slot1 then
			return slot6
		end
	end

	return nil
end

slot0.updateMap = function(slot0, slot1, slot2)
	if slot0.char then
		slot0.char.anchoredPosition = Vector2(slot0.char.anchoredPosition.x + slot1, slot0.char.anchoredPosition.y)
	end

	slot0.translate.anchoredPosition = Vector2(slot0.mid.anchoredPosition.x + slot0.distance - slot1, 0)

	if slot0.mapTf:InverseTransformPoint(slot0.translate.position).x <= slot27_0 - 600 then
		if slot0.useCount < 9 then
			slot0:createMap("ground_1")
		elseif slot0.useCount < 20 then
			slot0:createMap("ground_4")
		end
	end

	slot0.moveDistance = slot0.moveDistance + slot1
	slot0.back.anchoredPosition = Vector2(slot0.back.anchoredPosition.x - slot1, 0)
	slot0.mid.anchoredPosition = Vector2(slot0.mid.anchoredPosition.x - slot1, 0)
	slot0.front.anchoredPosition = Vector2(slot0.front.anchoredPosition.x - slot1, 0)

	if #slot0.mapCells > 0 and slot0.mapTf:InverseTransformPoint(slot0.mapCells[1].position).x < -1500 then
		Destroy(table.remove(slot0.mapCells, 1))
	end
end

slot0.setModelAnim = function(slot0, slot1_1, slot2, slot3_1, slot4_1)
	slot1_1:SetActionCallBack(nil)
	slot1_1:SetAction(slot2, 0)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			if slot3_1 == 1 then
				slot1_1:SetActionCallBack(nil)
			end

			if slot4_1 then
				slot4_1()
			end
		end
	end)

	if slot3_1 ~= 1 and slot4_1 then
		slot4_1()
	end
end

slot0.changeCharAction = function(slot0, slot1, slot2_1, slot3_1)
	for slot7 = 1, #slot0.anims do
		local slot8_1, slot9_1
		slot8_1 = slot7
		slot9_1 = slot0.anims[slot7]

		slot9_1:SetActionCallBack(nil)
		slot9_1:SetAction(slot1, 0)
		slot9_1:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				if slot2_1 == 1 then
					slot9_1:SetActionCallBack(nil)
					slot9_1:SetAction(slot11_0, 0)
				end

				if slot8_1 == 1 and slot3_1 then
					slot3_1()
				end
			end
		end)

		if slot8_1 == 1 and slot2_1 ~= 1 and slot3_1 then
			slot3_1()
		end
	end
end

slot0.onHide = function(slot0)
end

slot0.willExit = function(slot0)
	if LeanTween.isTweening(go(slot0.cellPos)) then
		LeanTween.cancel(go(slot0.cellPos))
	end

	if LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	if #slot0.baoxiangCells > 0 then
		for slot4 = 1, #slot0.baoxiangCells do
			PoolMgr.GetInstance():ReturnSpineChar(slot4_0, slot0.baoxiangCells[slot4])
		end

		slot0.baoxiangCells = {}
	end

	if slot0.enemyModel then
		PoolMgr.GetInstance():ReturnSpineChar(slot5_0, slot0.enemyModel)
	end

	if slot0.baoxiangModel then
		PoolMgr.GetInstance():ReturnSpineChar(slot3_0, slot0.baoxiangModel)
	end

	if slot0.mingShimodel then
		PoolMgr.GetInstance():ReturnSpineChar(slot1_0, slot0.mingShimodel)
	end

	for slot4 = 1, #slot0.models do
		PoolMgr.GetInstance():ReturnSpineChar(slot0.modelIds[slot4], slot0.models[slot4])
	end

	for slot4 = #slot0.mapCells, 1, -1 do
		Destroy(slot0.mapCells[slot4])
	end

	slot0.mapCells = {}

	if slot0.awardsTimer then
		if slot0.awardsTimer.running then
			slot0.awardsTimer:Stop()
		end

		slot0.awardsTimer = nil
	end

	if slot0.awardTfs and #slot0.awardTfs > 0 then
		for slot4 = #slot0.awardTfs, 1, -1 do
			Destroy(table.remove(slot0.awardTfs, slot4))
		end
	end
end

return slot0
