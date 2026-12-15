local slot0_0
slot0_0 = class("ReversePacmanTechnologyHrView", import("view.base.BasePanel"))
slot0_0.GIFT_SUCCESS = "ReversePacmanTechnologyHrView::GIFT_SUCCESS"
slot0_0.STORY_SELECTED_OPTIONAL = "ReversePacmanTechnologyHrView::STORY_SELECTED_OPTIONAL"
slot0_0.STORY_ADD_FAVORABILITY = "ReversePacmanTechnologyHrView::STORY_ADD_FAVORABILITY"

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
	slot0:didEnter()
end

slot0_0.Init = function(slot0_1)
	local slot2, slot1_1
	setText(slot0_1.uiFrontText, i18n("reverse_pacman_owned"))

	slot1_1 = ReversePacmanTools.GetGiftItemID()
	slot2 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = slot1_1
	})

	setImageSprite(slot0_1.uiIconImage, GetSpriteFromAtlas(slot2:getIcon(), ""))
	onButton(slot0_1, slot0_1.uiCurrencyBtn, function ()
		local slot0
		slot0 = Drop.New({
			type = DROP_TYPE_VITEM,
			id = slot1_1
		})

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanItemPopScene,
			mediator = ReversePacmanItemPopMediator,
			data = {
				dropType = slot0.type,
				dropID = slot0.id,
				count = ReversePacmanTools.GetItemCnt(slot1_1),
				limitItemGuideID = ReversePacmanTools.GetActivity():getConfig("config_client").gift_link or 239
			}
		}))
	end, SFX_PANEL)

	slot0_1.uiScrollView = LuaList.New(slot0_1, handler(slot0_1, slot0_1.IndexItem), slot0_1.uiListTf, ReversePacmanTechnologyHrItem)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1, slot10_1
	slot1 = ReversePacmanTools.GetActivity()
	slot2_1 = slot1:getConfig("config_client").chasing_char
	slot0_1.roleIDList = Clone(slot2_1)
	slot3 = slot1:GetFavorabilityList()

	table.sort(slot0_1.roleIDList, function (slot0, slot1)
		local slot2
		slot2 = ReversePacmanTools.IsUnlockRole(slot0)

		if slot2 ~= ReversePacmanTools.IsUnlockRole(slot1) then
			return slot2 == true
		else
			return table.keyof(slot2_1, slot0) < table.keyof(slot2_1, slot1)
		end
	end)

	slot4 = slot0_1.uiScrollView

	slot4:StartScroll(#slot0_1.roleIDList)

	slot10_1 = slot0_1.OnSotryAddFavorablity
	slot0_1.eventIDList = {
		slot0_1:bind(slot0_0.GIFT_SUCCESS, handler(slot0_1, slot0_1.OnGiftSuccess)),
		slot0_1:bind(slot0_0.STORY_SELECTED_OPTIONAL, handler(slot0_1, slot0_1.OnStorySelectedOptional)),
		slot0_1:bind(slot0_0.STORY_ADD_FAVORABILITY, handler(slot0_1, slot10_1))
	}
	slot4 = ReversePacmanTools.GetFavorabilityUnreadyStory()

	if #slot4 > 0 then
		slot5 = {}

		for slot9, slot10_1 in ipairs(slot4) do
			table.insert(slot5, function (slot0)
				slot0_1:PlayFavorabilityStory(slot10_1, slot0)
			end)
		end

		seriesAsync(slot5, function ()
		end)
	end
end

slot0_0.Show = function(slot0)
	slot0:RefreshCurrency()
	slot0.uiScrollView:Refresh()
end

slot0_0.RefreshCurrency = function(slot0)
	setText(slot0.uiGiftCntText, i18n("reverse_pacman_count", ReversePacmanTools.GetItemCnt(ReversePacmanTools.GetGiftItemID())))
end

slot0_0.IndexItem = function(slot0, slot1, slot2)
	slot2:didEnter(slot0.roleIDList[slot1])
end

slot0_0.OnGiftSuccess = function(slot0, slot1, slot2)
	slot0.uiScrollView:Refresh()
	pg.TipsMgr.GetInstance():ShowTips(i18n("reverse_pacman_favourite_increased", HXSet.hxLan(pg.activity_chasing_character[slot2].name)))
	slot0:PlayFavorabilityStory(slot2)
end

slot0_0.PlayFavorabilityStory = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot6
	slot0:RefreshCurrency()

	slot3 = ReversePacmanTools.GetUpgradeFavorability(slot1)

	if slot3 ~= 0 then
		slot4 = pg.activity_chasing_character[slot1]
		slot0.storyRoleID = slot1
		slot0.storyOptionalFlag = slot4.love_level_show[slot3][2]
		slot6 = pg.NewStoryMgr.GetInstance()

		slot6:Play(slot4.love_level_show[slot3][1], function ()
			existCall(slot2_1)
		end)
	end
end

slot0_0.OnStorySelectedOptional = function(slot0, slot1, slot2)
	if slot2.optionalFlag == slot0.storyOptionalFlag then
		slot0:emit(ReversePacmanTechnologyMediator.CMD_SELECTED_OPTIONAL, {
			roleID = slot0.storyRoleID
		})
	end
end

slot0_0.OnSotryAddFavorablity = function(slot0, slot1, slot2)
	pg.TipsMgr.GetInstance():ShowTips(i18n("reverse_pacman_favourite_increased", HXSet.hxLan(pg.activity_chasing_character[slot2].name)))
	slot0.uiScrollView:Refresh()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.eventIDList) do
		slot0:disconnect(slot5)
	end

	slot0.eventIDList = nil

	slot0:detach()
	slot0.uiScrollView:Dispose()

	slot0.uiScrollView = nil
end

return slot0_0
