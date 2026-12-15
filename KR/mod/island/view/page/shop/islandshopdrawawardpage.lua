local slot0_0
slot0_0 = class("IslandShopDrawAwardPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandDrawAwardPage"
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2.event, slot2.contextData)

	slot0.viewComponent = slot2
end

slot0_0.OnLoaded = function(slot0)
	setActive(slot0.rtDisplayPanel, false)
end

slot0_0.OnInit = function(slot0_1)
	local slot2, slot3
	slot0_1.bannerRectDic = {}

	eachChild(slot0_1.rtMiddle, function (slot0_2, slot1)
		local slot2_2
		setText(slot0_2:Find("got/Text"), i18n("island_draw_get"))

		slot2_2 = slot0_2.name

		switch(slot2_2, {
			S = function ()
				setText(slot0_2:Find("state_sequence/Text"), i18n("选择"))
				setText(slot0_2:Find("finish/Text"), i18n("island_draw_null"))
				onButton(slot0_1, slot0_2:Find("state_sequence"), function ()
					slot0_1:OpenChangeListWindow()
				end, SFX_PANEL)
				onButton(slot0_1, slot0_2:Find("btn_sequence"), function ()
					slot0_1:OpenChangeListWindow()
				end, SFX_PANEL)

				slot0_1.bannerRectDic[slot2_2] = BannerScrollRect4IslandDrawAward.New(slot0_2:Find("mask/view/container"), slot0_2:Find("dots"))
			end,
			A = function ()
				slot0_1.bannerRectDic[slot2_2] = BannerScrollRect4IslandDrawAward.New(slot0_2:Find("mask/view/container"), slot0_2:Find("dots"))
			end,
			select = function ()
				setText(slot0_2:Find("count_word/Text"), i18n("island_draw_num"))
				setText(slot0_2:Find("btn_select/Text"), i18n("island_draw_pick"))
				onButton(slot0_1, slot0_2:Find("btn_select"), function ()
					slot0_1:OpenSelectAwardWindow()
				end, SFX_PANEL)

				slot0_1.bannerRectDic[slot2_2] = BannerScrollRect4IslandDrawAward.New(slot0_2:Find("mask/view/container"), slot0_2:Find("dots"))
			end
		})
	end)

	slot2 = slot0_1.rtTitle

	setText(slot2:Find("Text"), i18n("island_draw_time"))

	slot2 = slot0_1.btnAll

	setText(slot2:Find("Text"), i18n("island_draw_reward"))
	onButton(slot0_1, slot0_1.btnAll, function ()
		slot0_1:OpenAllAwardWindow()
	end, SFX_PANEL)

	slot2 = slot0_1.btnDraw

	setText(slot2:Find("Text"), i18n("island_draw_lottery"))
	onButton(slot0_1, slot0_1.btnDraw, function ()
		if slot0_1.activity:GetTimesLeft() < 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_draw_float"))

			return
		end

		slot0_1:TryDraw(1)
	end, SFX_PANEL)

	slot2 = slot0_1.btnDrawTen

	setText(slot2:Find("Text"), i18n("island_draw_lottery"))
	onButton(slot0_1, slot0_1.btnDrawTen, function ()
		if slot0_1.activity:GetTimesLeft() < 10 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_draw_float"))

			return
		end

		slot0_1:TryDraw(10)
	end, SFX_PANEL)

	slot3 = slot0_1.rtDisplayPanel

	onButton(slot0_1, slot3:Find("bg"), function ()
		if slot0_1.inAnim then
			return
		end

		slot0_1:HideDrawAwardWindow()
	end, SFX_CANCEL)
end

slot0_0.TryDraw = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.activity:GetDrawTimes()

	if slot2_1 < slot1_1 then
		local slot3_1, slot4_1
		slot3_1 = Goods.Create({
			id = slot0_1.activity:GetDrawConfig("shop")
		}, Goods.TYPE_SHOPSTREET)
		slot4_1 = slot3_1:GetConsume()
		slot0_1.rawIconDic.diamond = slot0_1.rawIconDic.diamond or GetSpriteFromAtlas(slot4_1:getIcon(), "")

		slot0_1.viewComponent:ShowMsgBox({
			type = IslandMsgBox.TYPE_COMMON,
			content = i18n("island_draw_tip3", string.format("<icon name=diamond w=0.76 h=0.76/>×%d", slot4_1.count * (slot1_1 - slot2_1)), string.format("<icon name=ticket w=0.76 h=0.76/>×%d", slot1_1 - slot2_1)),
			onYes = function ()
				if slot4_1:getOwnedCount() < slot4_1.count * (slot1_1 - slot2_1) then
					slot0_1:ShowChargeWindow()
				else
					slot0_1:emit(IslandMediator.SHOPPING, slot3_1.id, slot1_1 - slot2_1)
				end
			end,
			rawIconDic = slot0_1.rawIconDic
		})

		return
	end

	slot0_1.viewComponent:ShowMsgBox({
		type = IslandMsgBox.TYPE_COMMON,
		content = i18n("island_draw_ready"),
		onYes = function ()
			slot0_1:emit(IslandMediator.DRAW_AWARD_OPERATION, {
				op = "do_draw",
				activity_id = slot0_1.activity.id,
				count = slot1_1
			})
		end
	})
end

slot0_0.ShowChargeWindow = function(slot0_1)
	slot0_1.viewComponent:ShowMsgBox({
		type = IslandMsgBox.TYPE_COMMON,
		content = i18n("island_draw_tip4"),
		onYes = function ()
			slot0_1.viewComponent:emit(IslandMediator.CHANGE_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_DIAMOND
			})
		end
	})
end

slot0_0.UpdateActivity = function(slot0_1, slot1)
	local slot5, slot6, slot2_1, slot3_1
	slot0_1.activity = slot1
	slot2_1 = slot0_1.activity:GetList()

	eachChild(slot0_1.rtMiddle, function (slot0_2, slot1)
		local slot2_2
		slot2_2 = slot0_2.name

		switch(slot2_2, {
			S = function ()
				local slot0
				setActive(slot0_2:Find("mask"), slot2_1)
				setActive(slot0_2:Find("btn_sequence"), slot2_1)
				setActive(slot0_2:Find("state_sequence"), not slot2_1)

				if slot2_1 then
					local slot0_3
					slot0_3 = slot0_1.activity:GetShowRankList(slot2_2)

					slot0_1.bannerRectDic[slot2_2]:Reset()

					for slot4, slot5 in ipairs(slot0_3) do
						GetImageSpriteFromAtlasAsync("island/IslandDrawAwardIcon/" .. pg.island_draw_reward[slot5].show, "", slot0_1.bannerRectDic[slot2_2]:AddChild():Find("Image"), true)
					end

					slot0_1.bannerRectDic[slot2_2]:SetTriggerDotCall(function (slot0)
						setActive(slot0_2:Find("got"), slot0_1.activity:GetLastItemCount(slot0_3[slot0]) == 0)
					end)
					slot0_1.bannerRectDic[slot2_2]:SetUp()
				else
					setActive(slot0_2:Find("got"), false)
				end

				slot0 = slot0_1.activity:GetTimesLeft(slot2_2)

				setText(slot0_2:Find("times_left/Text"), slot0 > 0 and i18n("island_draw_last") or i18n("island_draw_null"))
				setText(slot0_2:Find("times_left/times"), slot0 > 0 and slot0 or "")
			end,
			A = function ()
				local slot0, slot1_3
				setActive(slot0_2:Find("got"), false)

				slot0 = slot0_1.activity:GetTimesLeft(slot2_2)

				setText(slot0_2:Find("times_left/Text"), slot0 > 0 and i18n("island_draw_last") or i18n("island_draw_null"))
				setText(slot0_2:Find("times_left/times"), slot0 > 0 and slot0 or "")

				slot1_3 = slot0_1.activity:GetShowRankList(slot2_2)

				slot0_1.bannerRectDic[slot2_2]:Reset()

				for slot5, slot6 in ipairs(slot1_3) do
					GetImageSpriteFromAtlasAsync("island/IslandDrawAwardIcon/" .. pg.island_draw_reward[slot6].show, "", slot0_1.bannerRectDic[slot2_2]:AddChild():Find("Image"), true)
				end

				slot0_1.bannerRectDic[slot2_2]:SetTriggerDotCall(function (slot0)
					setActive(slot0_2:Find("got"), slot0_1.activity:GetLastItemCount(slot1_3[slot0]) == 0)
				end)
				slot0_1.bannerRectDic[slot2_2]:SetUp(1)
			end,
			select = function ()
				local slot0, slot1, slot8, slot9, slot2_3
				setActive(slot0_2:Find("got"), false)

				slot0 = slot0_1.activity:GetDrawCount()
				slot1 = slot0_1.activity:GetNextCountAwardTimes()
				slot1 = slot1 or 0

				setText(slot0_2:Find("count_word"), string.format("%d/%d", slot0, slot1))
				setActive(slot0_2:Find("btn_select/on"), slot1 > 0 and slot1 <= slot0)

				slot2_3 = slot0_1.activity:GetCountAwards()

				slot0_1.bannerRectDic[slot2_2]:Reset()

				for slot6, slot7 in ipairs(slot2_3) do
					slot8, slot9 = unpack(slot7)

					GetImageSpriteFromAtlasAsync("island/IslandDrawAwardIcon/" .. pg.island_draw_reward[slot8].show, "", slot0_1.bannerRectDic[slot2_2]:AddChild():Find("Image"), true)
				end

				slot0_1.bannerRectDic[slot2_2]:SetTriggerDotCall(function (slot0)
					local slot1, slot2
					slot1, slot2 = unpack(slot2_3[slot0])

					setActive(slot0_2:Find("got"), not slot2)
				end)
				slot0_1.bannerRectDic[slot2_2]:SetUp(2)
			end
		}, function ()
			local slot0, slot1
			setActive(slot0_2:Find("got"), false)

			slot0 = slot0_1.activity:GetTimesLeft(slot2_2)

			setText(slot0_2:Find("times_left/Text"), slot0 > 0 and i18n("island_draw_last") or i18n("island_draw_null"))
			setText(slot0_2:Find("times_left/times"), slot0 > 0 and slot0 or "")

			slot1 = slot0_1.activity:GetShowRankList(slot2_2)[1]

			if slot1 then
				GetImageSpriteFromAtlasAsync("island/IslandDrawAwardIcon/" .. pg.island_draw_reward[slot1].show, "", slot0_2:Find("mask/Image"), true)
				setActive(slot0_2:Find("got"), false)
			end
		end)
	end)

	slot3_1 = pg.TimeMgr.GetInstance()

	setText(slot0_1.rtTitle:Find("Text_1"), string.format("%s\n-%s", unpack(underscore.map({
		slot0_1.activity:getStartTime(),
		slot0_1.activity.stopTime
	}, function (slot0)
		return i18n("trade_card_tips4", unpack(string.split(slot3_1:STimeDescS(slot0, "%Y/%m/%d"), "/")))
	end))) .. i18n("island_draw_time_1"))

	slot5 = slot0_1.activity:GetTimesLeft()

	setActive(slot0_1.btnDraw:Find("bg/on"), slot5 >= 1)
	setActive(slot0_1.btnDraw:Find("bg/off"), slot5 < 1)
	setActive(slot0_1.btnDrawTen:Find("bg/on"), slot5 >= 10)
	setActive(slot0_1.btnDrawTen:Find("bg/off"), slot5 < 10)

	slot6 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot0_1.activity:GetDrawConfig("cost_free")
	})
	slot0_1.rawIconDic = {
		ticket = GetSpriteFromAtlas(slot6:getIcon(), "")
	}

	GetImageSpriteFromAtlasAsync(slot6:getIcon(), "", slot0_1.btnDraw:Find("cost/icon"))
	GetImageSpriteFromAtlasAsync(slot6:getIcon(), "", slot0_1.btnDrawTen:Find("cost/icon"))
end

slot0_0.OpenChangeListWindow = function(slot0)
	slot0.viewComponent:ShowMsgBox({
		type = IslandMsgBox.TYPE_DRAW_AWARD_LIST,
		activity = slot0.activity
	})
end

slot0_0.OpenAllAwardWindow = function(slot0)
	slot0.viewComponent:ShowMsgBox({
		type = IslandMsgBox.TYPE_DRAW_AWARD_ALL,
		activity = slot0.activity
	})
end

slot0_0.OpenSelectAwardWindow = function(slot0)
	slot0.viewComponent:ShowMsgBox({
		type = IslandMsgBox.TYPE_DRAW_AWARD_COUNT,
		activity = slot0.activity
	})
end

slot0_0.DrawOperation = function(slot0_1, slot1_1)
	switch(slot1_1.op, {
		set_list = function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_draw_sort"))
		end
	}, function ()
		if #slot1_1.awards > 0 then
			slot0_1:ShowDrawAwardWindow(slot1_1.awards)
		end
	end)
end

slot0_0.ShowDrawAwardWindow = function(slot0_1, slot1_1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = #slot1_1 > 1 and "ten" or "one"
	slot3_1 = nil

	eachChild(slot0_1.rtDisplayPanel:Find("window"), function (slot0, slot1)
		setActive(slot0, slot0.name == slot2_1)

		if slot0.name == slot2_1 then
			slot3_1 = slot0
		end

		eachChild(slot0:Find("container"), function (slot0, slot1)
			slot2 = slot0:Find("card")

			setActive(slot2:Find("front/S/IslandDrawAwardPage_bomb01"), false)
			setActive(slot2:Find("bg/S/SCardLoopVX"), false)
			setActive(slot2:Find("front/A/IslandDrawAwardPage_bomb02"), false)
			setActive(slot2:Find("bg/A/ACardLoopVX"), false)
		end)
	end)

	slot4_1 = {}

	UIItemList.StaticAlign(slot3_1:Find("container"), slot3_1:Find("container/tpl"), #slot1_1, function (slot0, slot1, slot2)
		local slot3, slot5, slot8
		slot1 = slot2_1 == "ten" and slot1 % 2 * 5 + 5 - math.floor(slot1 / 2) or slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot7_2
			slot3 = slot2:Find("card")
			slot5 = pg.island_draw_reward[slot1_1[slot1]]

			slot0_0.ShowDropInfo(Drop.New({
				type = slot5.drop_type,
				id = slot5.drop_id
			}), slot3:Find("mask/Image"))

			slot7_2 = switch(slot5.rarity, {
				function ()
					return "C"
				end,
				function ()
					return "B"
				end,
				function ()
					return "A"
				end,
				function ()
					return "S"
				end
			})
			slot8 = slot3:Find("mask/Image")

			if slot7_2 == "S" then
				setLocalScale(slot3:Find("mask/Image"), Vector3(1.2, 1.2, 1))
				setLocalPosition(slot3:Find("mask/Image"), {
					x = -17.5,
					y = -20
				})
			else
				setLocalScale(slot3:Find("mask/Image"), Vector3(1.7, 1.7, 1))
				setLocalPosition(slot3:Find("mask/Image"), Vector3.zero)
			end

			eachChild(slot3:Find("bg"), function (slot0, slot1)
				setActive(slot0, slot0.name == slot7_2)
			end)
			eachChild(slot3:Find("word"), function (slot0, slot1)
				setActive(slot0, slot0.name == slot7_2)
			end)
			eachChild(slot3:Find("front"), function (slot0, slot1)
				setActive(slot0, slot0.name == slot7_2)
			end)
			slot3:Find("Book"):GetComponent(typeof(Book)):SetCurrentPage(2)
			setCanvasGroupAlpha(slot3, 0)
			setCanvasGroupAlpha(slot3:Find("Book"), 1)

			slot4_1[slot1] = slot2
		end
	end)
	setCanvasGroupAlpha(slot0_1.rtDisplayPanel:Find("page"), 0)

	slot5 = {}

	table.insert(slot5, function (slot0)
		slot0_1.inAnim = true

		pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtDisplayPanel, {
			staticBlur = true
		})
		setActive(slot0_1.rtDisplayPanel, true)
		slot0_1.rtDisplayPanel:GetComponent(typeof(DftAniEvent)):SetTriggerEvent(slot0)
	end)
	table.insert(slot5, function (slot0_2)
		local slot1
		slot1 = {}

		for slot5_2, slot6_2 in ipairs(slot4_1) do
			local slot7_2
			slot7_2 = slot6_2:Find("card")

			table.insert(slot1, function (slot0)
				local slot1, slot2_3
				slot1 = {}
				slot2_3 = (slot5_2 - 1) % 5 * 2 + (slot5_2 > 5 and 1 or 0)

				if slot2_1 == "ten" and slot2_3 > 0 then
					table.insert(slot1, function (slot0)
						LeanTween.delayedCall(slot6_2.gameObject, 0.03 * slot2_3, System.Action(slot0))
					end)
				end

				table.insert(slot1, function (slot0_4)
					slot7_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
						slot0_4()
					end)
					switch(slot2_1, {
						one = function ()
							quickPlayAnimation(slot7_2, "anim_IslandDrawAwardPage_onetpl_In")
						end,
						ten = function ()
							quickPlayAnimation(slot7_2, slot2_3 % 2 == 0 and "anim_IslandDrawAwardPage_ten" or "anim_IslandDrawAwardPage_ten02")
						end
					})
				end)
				seriesAsync(slot1, slot0)
			end)
		end

		parallelAsync(slot1, function ()
			LeanTween.delayedCall(0.6, System.Action(function ()
				slot0_2()
			end))
		end)
	end)
	table.insert(slot5, function (slot0)
		local slot1
		slot1 = {}

		for slot5_2, slot6_2 in ipairs(slot4_1) do
			local slot7_2
			slot7_2 = slot6_2:Find("card")

			table.insert(slot1, function (slot0)
				local slot1, slot2_3
				slot1 = {}
				slot2_3 = slot5_2 - 1

				if slot2_3 > 0 then
					table.insert(slot1, function (slot0)
						LeanTween.delayedCall(slot6_2.gameObject, 0.1 * slot2_3, System.Action(slot0))
					end)
				end

				table.insert(slot1, function (slot0_4)
					local slot1_4
					slot1_4 = slot7_2:Find("Book"):GetComponent(typeof(AutoFlip))

					slot1_4:StartControl()
					slot7_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
						slot1_4:StopControl()
						slot0_4()
					end)
					quickPlayAnimation(slot7_2, "anim_IslandDrawAwardPage_uncover")
				end)
				seriesAsync(slot1, slot0)
			end)
		end

		quickPlayAnimation(slot0_1.rtDisplayPanel:Find("page"), "anim_IslandDrawAwardPage_page_in")
		parallelAsync(slot1, slot0)
	end)
	table.insert(slot5, function (slot0_2)
		LeanTween.delayedCall(0.5, System.Action(function ()
			slot0_2()
		end))
	end)
	seriesAsync(slot5, function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		quickPlayAnimation(slot0_1.rtDisplayPanel:Find("page"), "anim_IslandDrawAwardPage_page_out")

		slot0_1.inAnim = false
	end)
end

slot0_0.HideDrawAwardWindow = function(slot0)
	slot1 = pg.UIMgr.GetInstance()

	slot1:UnOverlayPanel(slot0.rtDisplayPanel, slot0._tf)
	setActive(slot0.rtDisplayPanel, false)

	slot2 = slot0.rtDisplayPanel

	eachChild(slot2:Find("window"), function (slot0, slot1)
		eachChild(slot0:Find("container"), function (slot0, slot1)
			LeanTween.cancel(slot0.gameObject)
		end)
	end)
end

slot0_0.Hide = function(slot0)
	if isActive(slot0.rtDisplayPanel) then
		slot0:HideDrawAwardWindow()
	end

	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()

	for slot4, slot5 in pairs(slot0.bannerRectDic) do
		slot5:Dispose()
	end

	slot0.bannerRectDic = nil
end

slot0_0.ShowDropInfo = function(slot0_1, slot1_1)
	switch(slot0_1.type, {
		[DROP_TYPE_ISLAND_INVITATION] = function ()
			GetImageSpriteFromAtlasAsync("island/IslandCharIcon/" .. slot0_1:getConfig("chara_pic"), "", slot1_1, true)
		end,
		[DROP_TYPE_ISLAND_FURNITURE] = function ()
			GetImageSpriteFromAtlasAsync("Island/IslandFurnitureIcon/" .. slot0_1:getConfig("icon"), "", slot1_1, true)
		end,
		[DROP_TYPE_ISLAND_DRESS] = function ()
			GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. slot0_1:getConfig("icon"), "", slot1_1, true)
		end,
		[DROP_TYPE_ISLAND_SKIN] = function ()
			GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. slot0_1:getConfig("icon"), "", slot1_1, true)
		end,
		[DROP_TYPE_ISLAND_ACTION] = function ()
			GetImageSpriteFromAtlasAsync("Island/IslandActionIcon/" .. slot0_1:getConfig("resource"), "", slot1_1, true)
		end
	})
end

return slot0_0
