local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("SkinGuide5Page", import("...base.BaseActivityPage"))
slot1_0 = {
	"guandao",
	"lafei2",
	"kelifulan",
	"xingzuo"
}
slot2_0 = nil
slot3_0 = "ui/activityuipage/skinguide5page_atlas"

slot0.OnInit = function(slot0_1)
	slot0_1.ad = slot0_1._tf:Find("AD")

	if PLATFORM_CODE == PLATFORM_JP then
		slot2_0 = {
			Vector2(-488, 52),
			Vector2(-420, -41),
			Vector2(102, -82),
			Vector2(-471, -128)
		}
	elseif PLATFORM_CODE == PLATFORM_US then
		slot2_0 = {
			Vector2(-480, 189),
			Vector2(-445, -101),
			Vector2(-410, -101),
			Vector2(-354, -108)
		}
	else
		slot2_0 = {
			Vector2(-490, 130),
			Vector2(-400, -128),
			Vector2(89, 10),
			Vector2(-478, 57)
		}
	end

	slot0_1.paint = findTF(slot0_1.ad, "paint")
	slot0_1.paintGot = findTF(slot0_1.paint, "show/got")
	slot0_1.paintAnim = GetComponent(slot0_1.paint, typeof(Animator))
	slot0_1.itemContent = findTF(slot0_1.ad, "items/content")
	slot0_1.itemTpl = findTF(slot0_1.ad, "items/content/itemTpl")

	setActive(slot0_1.itemTpl, false)

	slot0_1.iconContent = findTF(slot0_1.ad, "iconContent")
	slot0_1.iconTpl = findTF(slot0_1.ad, "iconContent/IconTpl")

	setActive(slot0_1.iconTpl, false)

	slot0_1.desc = findTF(slot0_1.ad, "desc")
	slot0_1.got = findTF(slot0_1.ad, "got")
	slot0_1.get = findTF(slot0_1.ad, "get")
	slot0_1.getBound = findTF(slot0_1.ad, "get_bound")
	slot0_1.times = findTF(slot0_1.ad, "times")

	onButton(slot0_1, slot0_1.get, function ()
		if slot0_1.selectIndex then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, getProxy(TaskProxy):getTaskById(slot0_1.skinDatas[slot0_1.selectIndex].task))
		end
	end, sound, guideData)
end

slot0.OnDataSetting = function(slot0_1)
	local slot5, slot6, slot7, slot9, slot10, slot11
	slot0_1.taskProxy = getProxy(TaskProxy)
	slot0_1.taskList = slot0_1.activity:getConfig("config_data")
	slot0_1.totalCnt = #slot0_1.taskList

	if not slot0_1.skinDatas then
		slot0_1.skinDatas = {}

		for slot4_1 = 1, #slot0_1.taskList do
			local slot12_1
			slot5 = slot0_1.taskList[slot4_1]
			slot6 = slot1_0[slot4_1]
			slot7 = tf(instantiate(slot0_1.itemTpl))

			setParent(slot7, slot0_1.itemContent)
			setActive(slot7, true)
			onButton(slot0_1, slot7, function ()
				slot0_1:selectItem(slot4_1)
			end, SFX_CONFIRM)

			GetComponent(slot7, typeof(Image)).sprite = GetSpriteFromAtlas(slot3_0, "item_" .. slot6)
			slot9 = tf(Instantiate(slot0_1.iconTpl))

			setParent(slot9, slot0_1.iconContent)
			setActive(slot9, true)

			slot10 = slot0_1.taskProxy:getTaskById(slot5)
			slot10 = slot10 or slot0_1.taskProxy:getFinishTaskById(slot5)
			slot11 = slot10:getConfig("award_display")[1]
			slot12_1 = {
				type = slot11[1],
				id = slot11[2],
				count = slot11[3]
			}

			updateDrop(slot9, slot12_1)
			onButton(slot0_1, slot9, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot12_1)
			end, SFX_PANEL)
			table.insert(slot0_1.skinDatas, {
				task = slot5,
				name = slot6,
				item = slot7,
				icon = slot9
			})
		end
	end
end

slot0.selectItem = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8
	for slot5 = 1, #slot0.skinDatas do
		if LeanTween.isTweening(go(slot0.skinDatas[slot5].item)) then
			return
		end
	end

	slot2 = 0

	for slot6 = slot1 + 1, #slot0.skinDatas do
		slot0.skinDatas[slot6].item:SetAsFirstSibling()
		setActive(slot0.skinDatas[slot6].item, slot6 ~= slot1)
		setActive(slot0.skinDatas[slot6].icon, slot6 == slot1)

		slot0.skinDatas[slot6].targetPos = Vector2(slot2 * 215, 0)
		slot2 = slot2 + 1
	end

	for slot6 = 1, slot1 do
		slot0.skinDatas[slot6].item:SetAsFirstSibling()
		setActive(slot0.skinDatas[slot6].item, slot6 ~= slot1)
		setActive(slot0.skinDatas[slot6].icon, slot6 == slot1)

		slot0.skinDatas[slot6].targetPos = Vector2(slot2 * 215, 0)
		slot2 = slot2 + 1
	end

	slot3 = slot0.skinDatas[slot1].task
	slot5 = slot0.taskProxy:getFinishTaskById(slot0.skinDatas[slot1].task)

	setActive(slot0.get, not slot5 and slot0.remainCnt > 0)
	setActive(slot0.getBound, not slot5 and slot0.remainCnt > 0)
	setActive(slot0.got, slot5)

	slot0.paintGot.anchoredPosition = slot2_0[slot1]

	setActive(slot0.paintGot, slot5)

	slot6 = GetComponent(findTF(slot0.paint, "show"), typeof(Image))
	slot6.sprite = GetSpriteFromAtlas(slot3_0, "bg_" .. slot0.skinDatas[slot1].name)

	slot6:SetNativeSize()

	slot7 = GetComponent(findTF(slot0.paint, "temp"), typeof(Image))

	if slot0.selectIndex then
		slot7.sprite = GetSpriteFromAtlas(slot3_0, "bg_" .. slot0.skinDatas[slot0.selectIndex].name)
	else
		slot7.sprite = GetSpriteFromAtlas(slot3_0, "bg_" .. slot0.skinDatas[slot1].name)
	end

	slot7:SetNativeSize()

	if slot0.selectIndex and slot0.selectIndex ~= slot1 then
		slot8 = nil
		slot8 = (slot0.selectIndex ~= 1 or slot1 ~= #slot0.skinDatas or false) and (slot0.selectIndex == #slot0.skinDatas and slot1 == 1 and true or slot0.selectIndex < slot1 and true or false)

		slot0.paintAnim:SetTrigger(slot8 and "next" or "pre")
		slot0:updateItemPos(true, slot8)
	else
		slot0:updateItemPos(false)
	end

	slot0.selectIndex = slot1
end

slot0.OnFirstFlush = function(slot0)
	local slot1
	slot0.usedCnt = slot0.activity:getData1()
	slot0.unlockCnt = pg.TimeMgr.GetInstance():DiffDay(slot0.activity:getStartTime(), pg.TimeMgr.GetInstance():GetServerTime()) + 1
	slot0.unlockCnt = slot0.totalCnt < slot0.unlockCnt and slot0.totalCnt or slot0.unlockCnt
	slot0.remainCnt = slot0.totalCnt <= slot0.usedCnt and 0 or slot0.unlockCnt - slot0.usedCnt

	setText(slot0.desc, i18n("skin_page_desc", slot0.activity:getConfig("config_id")))
	setText(findTF(slot0.get, "desc"), i18n("skin_page_sign"))

	slot1 = 1

	for slot5 = 1, #slot0.skinDatas do
		if not (slot0.taskProxy:getFinishTaskById(slot0.skinDatas[slot5].task) or false) then
			slot1 = slot1 or slot5
		end
	end

	slot0:selectItem(slot1)
	slot0:updateItemData()
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.taskList) do
		if slot0.taskProxy:getFinishTaskById(slot6) ~= nil then
			slot1 = slot1 + 1
		end
	end

	if slot0.usedCnt ~= slot1 then
		slot0.usedCnt = slot1
		slot2 = slot0.activity
		slot2.data1 = slot0.usedCnt

		getProxy(ActivityProxy):updateActivity(slot2)
	end

	slot0.unlockCnt = (pg.TimeMgr.GetInstance():DiffDay(slot0.activity:getStartTime(), pg.TimeMgr.GetInstance():GetServerTime()) + 1) * slot0.activity:getConfig("config_id")
	slot0.unlockCnt = slot0.totalCnt < slot0.unlockCnt and slot0.totalCnt or slot0.unlockCnt
	slot0.remainCnt = slot0.totalCnt <= slot0.usedCnt and 0 or slot0.unlockCnt - slot0.usedCnt

	setText(findTF(slot0.times, "desc"), i18n("last_times_sign", slot0.remainCnt))

	slot2 = slot0.activity:getConfig("config_client").story

	for slot6, slot7 in ipairs(slot0.taskList) do
		if slot0.taskProxy:getFinishTaskById(slot7) and checkExist(slot2, {
			slot6
		}, {
			1
		}) then
			pg.NewStoryMgr.GetInstance():Play(slot2[slot6][1])
		end
	end

	slot0:selectItem(slot0.selectIndex)
	slot0:updateItemData()
end

slot4_0 = 215

slot0.updateItemPos = function(slot0, slot1, slot2)
	local slot3, slot4, slot9, slot10, slot11, slot12
	slot3 = Vector2(-slot4_0, 0)
	slot4 = Vector2((#slot0.skinDatas - 1) * slot4_0, 0)

	for slot8 = 1, #slot0.skinDatas do
		slot9 = slot0.skinDatas[slot8].item

		if LeanTween.isTweening(go(slot9)) then
			LeanTween.cancel(go(slot9))
		end

		slot10 = slot0.skinDatas[slot8].targetPos

		if slot1 then
			slot11 = slot9.anchoredPosition
			slot12 = {}

			if not slot2 and slot10.x < slot11.x then
				table.insert(slot12, slot4)
				table.insert(slot12, slot3)
			elseif slot2 and slot11.x < slot10.x then
				table.insert(slot12, slot3)
				table.insert(slot12, slot4)
			end

			table.insert(slot12, slot10)
			table.insert(slot12, slot10)
			slot0:tweenItem(slot9, slot12)
		else
			slot9.anchoredPosition = slot10
		end
	end
end

slot0.tweenItem = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot7
	if #slot2_1 >= 2 then
		local slot3_1, slot5_1
		slot3_1 = slot1_1.anchoredPosition
		slot4 = table.remove(slot2_1, 1)
		slot5_1 = table.remove(slot2_1, 1)
		slot7 = LeanTween.value(go(slot1_1), slot3_1.x, slot4.x, math.abs(slot4.x - slot3_1.x) / slot4_0 * 0.25)
		slot7 = slot7:setOnUpdate(System.Action_float(function (slot0)
			slot3_1.x = slot0
			slot1_1.anchoredPosition = slot3_1
		end))

		slot7:setOnComplete(System.Action(function ()
			slot1_1.anchoredPosition = slot5_1

			slot0_1:tweenItem(slot1_1, slot2_1)
		end))
	end
end

slot0.updateItemData = function(slot0)
	for slot4 = 1, #slot0.skinDatas do
		setActive(findTF(slot0.skinDatas[slot4].item, "got"), slot0.taskProxy:getFinishTaskById(slot0.skinDatas[slot4].task) or false)
	end
end

slot0.OnDestroy = function(slot0)
	local slot5
	for slot4 = 1, #slot0.skinDatas do
		slot5 = slot0.skinDatas[slot4].item

		if LeanTween.isTweening(go(slot5)) then
			LeanTween.cancel(go(slot5), false)
		end
	end
end

return slot0
