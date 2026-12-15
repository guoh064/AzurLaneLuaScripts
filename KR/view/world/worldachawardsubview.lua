local slot0_0
slot0_0 = class("WorldAchAwardSubview", import("view.base.BaseSubView"))
slot0_0.ShowDrop = "WorldAchAwardSubview.ShowDrop"

slot0_0.getUIName = function(slot0)
	return "WorldAchAwardSubview"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.textTitle = slot1:Find("title/Text")
	slot1 = slot0_1._tf
	slot0_1.btnBG = slot1:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.itemContent = slot1:Find("award_list/content")
	slot3 = slot0_1.itemContent
	slot0_1.itemList = UIItemList.New(slot0_1.itemContent, slot3:Find("item"))
	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot10
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.awards[slot1]
			slot4 = not slot0_1.nextStar or slot3_2.star < slot0_1.nextStar
			slot5 = slot0_1.nextStar and slot3_2.star == slot0_1.nextStar
			slot6 = slot0_1.nextStar
			slot6 = slot6 and slot0_1.nextStar < slot3_2.star
			slot7 = slot2:Find("award")

			setActive(slot7, true)
			setActive(slot2:Find("lock_award"), false)
			updateDrop(slot7, slot3_2.drop)

			slot10 = slot7

			setGray(slot7.Find(slot10, "icon_bg"), slot4 or slot6)
			onButton(slot0_1, slot7, function ()
				slot0_1:emit(slot0_0.ShowDrop, slot3_2.drop)
			end, SFX_PANEL)
			setText(slot2:Find("star/count"), slot3_2.star)
			setActive(slot2:Find("star/bg_on"), slot5)
			setActive(slot2:Find("star/bg_off"), not slot5)
			setActive(slot2:Find("star/lock"), slot6)

			slot10 = slot2

			setActive(slot2.Find(slot10, "ready_mark"), slot5 and not slot4 and not slot0_1.hasAward)

			slot10 = slot2

			setActive(slot2.Find(slot10, "get_mark"), slot5 and slot0_1.hasAward)
			setActive(slot2:Find("got_mark"), slot4)
			setActive(slot2:Find("lock_mark"), slot6)
			setActive(slot2:Find("mark/on"), slot4)
			setActive(slot2:Find("mark/off"), not slot4)
		end
	end)
	onButton(slot0_1, slot0_1.btnBG, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0_0.isShowing = function(slot0)
	return slot0._tf and isActive(slot0._tf)
end

slot0_0.Setup = function(slot0, slot1)
	slot0.awards = slot1:GetAchievementAwards()
	slot0.hasAward, slot3 = nowWorld():AnyUnachievedAchievement(slot1)
	slot0.nextStar = slot3 and slot3.star or nil

	slot0.itemList:align(#slot0.awards)
	setText(slot0._tf:Find("title/Text"), slot1:GetBaseMap():GetName())
end

return slot0_0
