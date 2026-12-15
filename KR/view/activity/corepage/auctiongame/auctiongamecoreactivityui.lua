local slot0_0
slot0_0 = class("AuctionGameCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "AuctionGameCoreActivityUI"
end

slot0_0.preload = function(slot0, slot1)
	slot2 = {}

	table.insert(slot2, function (slot0)
		pg.m02:sendNotification(GAME.AUCTION_GAME_INIT, {
			callback = slot0
		})
	end)
	seriesAsync(slot2, slot1)
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.init = function(slot0_1, ...)
	local slot2, slot1_1
	slot0_0.super.init(slot0_1, ...)

	slot1_1 = slot0_1._tf
	slot0_1.btnBack = slot1_1:Find("adapt/TopPage/top/btn_back")
	slot1_1 = slot0_1._tf
	slot0_1.topPage = slot1_1:Find("adapt/TopPage")
	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text"), i18n("HelenaCoreActivity_title"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("HelenaCoreActivity_title2"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/taskBtn/Text"), i18n("auction_signin_task"))

	slot2 = slot0_1._tf

	setText(slot2:Find("adapt/auctionGameBtn/Text"), i18n("auction_signin_goto"))

	slot0_1.uiTaskTipGo = findTF(slot0_1._tf, "adapt/taskBtn/tip")
	slot0_1.uiAuctionTipGo = findTF(slot0_1._tf, "adapt/auctionGameBtn/tip")

	onButton(slot0_1, findTF(slot0_1._tf, "adapt/auctionGameBtn"), function ()
		local slot1
		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)

		if slot1 == nil or slot1 and slot1:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_activity_closed_tip"))

			return
		end

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.AUCTION_GAME_ENTRANCE)
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1._tf, "adapt/taskBtn"), function ()
		local slot1
		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)

		if slot1 == nil or slot1 and slot1:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auction_activity_closed_tip"))

			return
		end

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameTaskScene,
			mediator = AuctionGameTaskMediator,
			data = {}
		}))
	end, SFX_PANEL)

	slot1_1 = nil
	slot2 = slot0_1.tabsList

	slot2:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = underscore.detect(slot0_1.activities, function (slot0)
				return tostring(slot0:getConfig("is_show")) == slot2_2.name
			end)

			if not slot3_2 or slot3_2:isEnd() then
				setActive(slot2_2, false)
			elseif not slot0_1.pageDic[slot3_2.id] then
				warning(string.format("without page in act:", slot3_2.id))
			else
				slot0_1:OnToggleName(slot2_2, slot3_2)

				if slot0_1.pageDic[slot3_2.id] ~= nil then
					setActive(slot2_2:Find("tip"), slot3_2:readyToAchieve())
					onToggle(slot0_1, slot2_2, function (slot0)
						local slot1
						slot1 = slot2_2:Find("off")

						if slot0 then
							if slot1_1 ~= slot3_2.id then
								slot0_1:selectActivity(slot3_2)
							end

							slot1_1 = slot3_2.id
						end

						setActive(slot1, not slot0)
					end, SFX_PANEL)
				end
			end
		end
	end)
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	pg.NewStoryMgr.GetInstance():Play("TEBIEJINGPAISHIKE1")
	slot0:RefreshTip()
end

slot0_0.updateActivity = function(slot0, slot1)
	slot0_0.super.updateActivity(slot0, slot1)
	slot0:RefreshTip()
end

slot0_0.RefreshTip = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)

	if slot2 == nil then
		setActive(slot0.uiTaskTipGo, false)
		setActive(slot0.uiAuctionTipGo, false)
	else
		setActive(slot0.uiTaskTipGo, slot2:GetTaskTip())
		setActive(slot0.uiAuctionTipGo, slot2:readyToAchieve())
	end
end

slot0_0.verifyTabs = function(slot0, slot1)
	local slot2
	slot2 = slot0.activities[slot0:getActivityIndex(slot1) or slot0:getActivityIndex(slot0:GetActiveActivity()) or 1]

	if slot2 == nil then
		return
	end

	slot4 = slot0.tabs:Find(tostring(slot2:getConfig("is_show")))

	if #slot0.activities == 1 then
		setActive(slot0._tf:Find("adapt/tabs"), false)
	else
		setActive(slot0._tf:Find("adapt/tabs"), true)
	end

	triggerToggle(slot4, true)
end

slot0_0.OnToggleName = function(slot0, slot1, slot2)
	setText(slot1:Find("on/name"), i18n(slot2:getConfig("title_res_tag")))
	setText(slot1:Find("off/name"), i18n(slot2:getConfig("title_res_tag")))
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
end

return slot0_0
