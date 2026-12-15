local slot0_0
slot0_0 = class("LinkDunHuangPage", import(".JavelinComicSkinPage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("items/item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.bgImg = slot0.bg:GetComponent(typeof(Image))
	slot0.isReplaceBG = false
end

slot0_0.GetLinkId = function(slot0)
	return slot0.activity:getConfig("config_client").link_act
end

slot0_0.UpdatePuzzle = function(slot0_1, slot1_1, slot2_1, slot3)
	if slot2_1 and not table.contains(slot0_1.chargeIDList, slot3) then
		table.insert(slot0_1.chargeIDList, slot3)
		slot0_1:DoPieceAnimation(slot1_1, 1, 0, function ()
			setActive(slot1_1, not slot2_1)
			slot0_1:CheckFinalAward()
		end)
	else
		setActive(slot1_1, not slot2_1)
	end
end

slot0_0.DoPieceAnimation = function(slot0, slot1_1, slot2, slot3, slot4_1)
	local slot5
	if LeanTween.isTweening(slot1_1) then
		LeanTween.cancel(go(slot1_1), true)

		slot0.animations[slot1_1] = nil
	end

	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOn(false)

	slot0.animations[slot1_1] = true
	slot5 = LeanTween.value(slot1_1.gameObject, 1, 0, 1)
	slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
		setFillAmount(slot1_1, slot0)
	end))
	slot5 = slot5:setFrom(1)

	slot5:setOnComplete(System.Action(function ()
		pg.UIMgr.GetInstance():LoadingOff()
		slot4_1()
	end))
end

slot0_0.RegisterEvent = function(slot0)
end

slot0_0.UpdateMainView = function(slot0, slot1)
	if slot1 and not slot0.isReplaceBG then
		slot0:ReplaceBg()
	end
end

slot0_0.PlayStory = function(slot0)
end

slot0_0.FetchFinalAward = function(slot0)
	local slot2
	slot0_0.super.FetchFinalAward(slot0)

	slot2 = slot0.activity:getConfig("config_client").story[slot0.nday]
	slot2 = slot2 or {}

	if slot2[1] then
		pg.NewStoryMgr.GetInstance():Play(slot2[1])
	end
end

slot0_0.OnFetchFinalAwardDone = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = slot0.activity:getConfig("config_client").story
	slot3 = ipairs
	slot4 = slot2 or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = slot2[slot6]
		slot8 = slot8 or {}

		if slot8[1] and not pg.NewStoryMgr.GetInstance():IsPlayed(slot8[1]) then
			table.insert(slot1, slot8[1])
		end
	end

	pg.NewStoryMgr.GetInstance():SeriesPlay(slot1)
end

slot0_0.ReplaceBg = function(slot0)
	slot0.isReplaceBG = true
	slot0.bgImg.sprite = GetSpriteFromAtlas("ui/activityuipage/LinkDunhuangPage_atlas", "bg_finish")
end

return slot0_0
