local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("JiuJiuExpeditionCollectionLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "JiuJiuExpeditionCollectionUI"
end

slot0_0.SetData = function(slot0, slot1, slot2, slot3, slot4)
	print(slot4)

	slot0.allDatas = slot1
	slot0.completeDatas = slot2
	slot0.getRewardIndex = slot3
	slot0.gotRewardIndex = slot4
end

slot1_0 = function(slot0, slot1, slot2)
	return table.contains(slot0.completeDatas, slot2)
end

slot2_0 = 0
slot3_0 = 1
slot4_0 = 2

slot0_0.IsGotAward = function(slot0, slot1)
	if slot1 <= slot0.gotRewardIndex then
		return true
	end

	return false
end

slot0_0.GetAwardState = function(slot0, slot1)
	if slot1 > slot0.gotRewardIndex + 1 then
		return slot2_0
	elseif slot1 <= slot0.gotRewardIndex then
		return slot4_0
	elseif slot1 == slot0.gotRewardIndex + 1 and slot1 <= slot0.getRewardIndex then
		return slot3_0
	else
		return slot2_0
	end
end

slot0_0.init = function(slot0)
	slot0.bookContainer = slot0._tf:Find("books")
	slot0.book = slot0._tf:Find("book")
	slot0.nextPageBtn = slot0._tf:Find("book/next")
	slot0.prevPageBtn = slot0._tf:Find("book/prev")
	slot0.scoreList = UIItemList.New(slot0._tf:Find("book/list"), slot0._tf:Find("book/list/tpl"))
	slot0.getBtn = slot0._tf:Find("book/get")
	slot0.gotBtn = slot0._tf:Find("book/got")
	slot1 = slot0._tf
	slot0.goBtn = slot1:Find("book/go")
	slot0.books = {
		slot0._tf:Find("books/1"),
		slot0._tf:Find("books/2"),
		slot0._tf:Find("books/3")
	}
	slot0.parent = slot0._tf.parent

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.isOpenBook then
			slot0_1:CloseBook()
		else
			slot0_1:emit(slot0_0.ON_CLOSE)
		end
	end, SFX_CANCEL)
	slot0_1:InitBooks()
end

slot0_0.InitBooks = function(slot0)
	setActive(slot0.bookContainer, true)
	setActive(slot0.book, false)
	slot0:updateBooks()
	slot0:UpdateTip()
end

slot0_0.updateBooks = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.books) do
		local slot6_1
		slot6_1 = slot4_1 <= slot0_1.gotRewardIndex + 1

		setActive(slot5:Find("lock"), not slot6_1)

		slot5:GetComponent(typeof(Image)).color = slot6_1 and Color.New(1, 1, 1, 1) or Color.New(0.46, 0.46, 0.46, 1)

		onButton(slot0_1, slot5, function ()
			if slot6_1 then
				slot0_1:OpenBook(slot4_1)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("jiujiu_expedition_book_tip"))
			end
		end, SFX_PANEL)
	end
end

slot0_0.UpdateTip = function(slot0)
	for slot4, slot5 in ipairs(slot0.books) do
		setActive(slot5:Find("tip"), slot0:GetAwardState(slot4) == slot3_0)
	end
end

slot0_0.OpenBook = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1.isOpenBook = true

	setActive(slot0_1.bookContainer, false)
	setActive(slot0_1.book, true)
	setActive(slot0_1.book:Find("1"), slot1_1 == 1)
	setActive(slot0_1.book:Find("2"), slot1_1 == 2)
	setActive(slot0_1.book:Find("3"), slot1_1 == 3)

	slot2_1 = slot0_1.allDatas[slot1_1]

	onButton(slot0_1, slot0_1.nextPageBtn, function ()
		setActive(slot0_1.nextPageBtn, false)
		setActive(slot0_1.prevPageBtn, true)
		slot0_1:UpdatePage(slot1_1, _.slice(slot2_1, 4, 2), 3)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevPageBtn, function ()
		setActive(slot0_1.nextPageBtn, true)
		setActive(slot0_1.prevPageBtn, false)
		slot0_1:UpdatePage(slot1_1, _.slice(slot2_1, 1, 3), 0)
	end, SFX_PANEL)

	slot3 = slot0_1:GetAwardState(slot1_1)

	setActive(slot0_1.getBtn, slot3 == slot3_0)
	setActive(slot0_1.gotBtn, slot3 == slot4_0)
	setActive(slot0_1.goBtn, slot3 == slot2_0)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(JiuJiuExpeditionCollectionMediator.ON_GET, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("jiujiu_expedition_reward_tip"))
	end, SFX_PANEL)
	triggerButton(slot0_1.prevPageBtn)
end

slot0_0.UpdatePage = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1.scoreList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			GetImageSpriteFromAtlasAsync("JiuJiuExpeditionCollectionIcon/" .. slot1_1 .. "_" .. slot1 + 1 + slot3_1, "", slot2:Find("icon"))
			setActive(slot2:Find("lock"), not slot1_0(slot0_1, slot1_1, slot2_1[slot1 + 1]))
		end
	end)
	slot0_1.scoreList:align(#slot2_1)
end

slot0_0.CloseBook = function(slot0)
	slot0.isOpenBook = false

	setActive(slot0.bookContainer, true)
	setActive(slot0.book, false)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.parent)
end

return slot0_0
