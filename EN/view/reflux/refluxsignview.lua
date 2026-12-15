slot0 = class("RefluxSignView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "RefluxSignUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
	slot0:tryAutoSign()
end

slot0.OnDestroy = function(slot0)
end

slot0.OnBackPress = function(slot0)
	slot0:Hide()
end

slot0.initData = function(slot0)
	slot0.refluxProxy = getProxy(RefluxProxy)
	slot0.dayAwardList = slot0:getAllAwardList()
	slot0.totalSignCount = #pg.return_sign_template.all
end

slot0.initUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf:Find("DayImg")
	slot0_1.daySpriteList = {}

	for slot5 = 0, slot0_1.totalSignCount - 1 do
		table.insert(slot0_1.daySpriteList, getImageSprite(slot1:GetChild(slot5)))
	end

	slot0_1.dayTpl = slot0_1._tf:Find("DayTpl")
	slot0_1.scrollRectTF = slot0_1._tf:Find("ScrollRect")
	slot0_1.dayContainerTF = slot0_1._tf:Find("ScrollRect/Container")
	slot0_1.signCountText = slot0_1._tf:Find("DayCount/Text")
	slot0_1.dayUIItemList = UIItemList.New(slot0_1.dayContainerTF, slot0_1.dayTpl)

	slot0_1.dayUIItemList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot16
		if slot0 == UIItemList.EventUpdate then
			slot4 = slot2:Find("Item2/Icon")
			slot5 = slot2:Find("Item3/Icon")
			slot6 = slot2:Find("DayImg")
			slot7 = slot2:Find("Got")
			slot8 = slot2:Find("GotMask")
			slot1 = slot1 + 1
			slot10 = slot0_1.dayAwardList[slot1]

			for slot14, slot15 in ipairs({
				slot2:Find("Item1/Icon"),
				slot4,
				slot5
			}) do
				slot16 = slot10[slot14]

				if slot16.type ~= DROP_TYPE_SHIP then
					setImageSprite(slot15, LoadSprite(slot16:getIcon()))
				else
					setImageSprite(slot15, LoadSprite("QIcon/" .. Ship.New({
						configId = slot16.id
					}):getPainting()))
				end
			end

			slot11 = slot1 <= slot0_1.refluxProxy.signCount

			setActive(slot7, slot11)
			setActive(slot8, slot11)
			setImageSprite(slot6, slot0_1.daySpriteList[slot1])
		end
	end)

	slot0_1.scrollSC = slot0_1.scrollRectTF:GetComponent(typeof(ScrollRect))
	slot0_1.hlgSC = slot0_1.dayContainerTF:GetComponent(typeof(HorizontalLayoutGroup))
	slot0_1.hlgLeft = slot0_1.hlgSC.padding.left
	slot0_1.hlgSpacing = slot0_1.hlgSC.spacing
	slot0_1.tplWidth = slot0_1.dayTpl:GetComponent(typeof(LayoutElement)).preferredWidth
end

slot0.updateUI = function(slot0)
	setText(slot0.signCountText, slot0.refluxProxy.signCount)
	slot0.dayUIItemList:align(slot0.totalSignCount)
	slot0:autoScroll(slot0.refluxProxy.signCount)
end

slot0.updateOutline = function(slot0)
end

slot0.getAllAwardList = function(slot0)
	local slot1, slot12
	slot1 = {}
	slot2 = slot0.refluxProxy.returnLV

	for slot6, slot7 in ipairs(pg.return_sign_template.all) do
		slot8 = pg.return_sign_template[slot7]
		slot12 = {}

		for slot17, slot18 in ipairs(slot8.award_display[slot0:getLevelIndex(slot2, slot8.level)]) do
			table.insert(slot12, Drop.Create(slot18))
		end

		table.insert(slot1, slot12)
	end

	return slot1
end

slot0.getLevelIndex = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		slot9 = slot7[2]

		if slot7[1] <= slot1 and slot1 <= slot9 then
			return slot6
		end
	end
end

slot0.tryAutoSign = function(slot0)
	if slot0.refluxProxy:isCanSign() then
		pg.m02:sendNotification(GAME.REFLUX_SIGN)
	end
end

slot0.autoScroll = function(slot0, slot1)
	slot3 = 0
	slot0.scrollSC.horizontalNormalizedPosition = math.clamp(slot1 == 1 and 0 or slot1 == slot0.dayContainerTF.childCount and 1 or slot1 / slot0.dayContainerTF.childCount, 0, 1)
end

return slot0
