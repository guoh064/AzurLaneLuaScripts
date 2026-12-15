local slot0_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("JoinGuildLayer", import("..base.BaseUI"))
slot2_0 = i18n("guild_search_list_max_count", 30)

slot0_0.getUIName = function(slot0)
	return "JoinGuildUI"
end

slot0_0.setGuildVOs = function(slot0, slot1)
	slot0.guildVOs = slot1
end

slot0_0.setPlayerVO = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.guildViewRect = slot1:Find("add_panel/view")
	slot1 = slot0_1._tf
	slot0_1.refreshBtn = slot1:Find("add_panel/center/refresh")
	slot1 = slot0_1._tf
	slot0_1.searchBtn = slot1:Find("add_panel/center/search")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("add_panel/center/search_bar")
	slot0_1.searchBar = slot1:GetComponent(typeof(InputField))
	slot1 = slot0_1._tf
	slot0_1.backBtn = slot1:Find("blur_panel/adapt/top/back")
	slot1 = slot0_1._tf
	slot0_1.sortBtn = slot1:Find("add_panel/center/sort_button")
	slot1 = slot0_1._tf
	slot0_1.sortBtnContainer = slot1:Find("add_panel/sort_panel/mask/content")
	slot0_1.sortBtnTpl = slot0_1:getTpl("add_panel/sort_panel/mask/content/tpl")
	slot1 = slot0_1._tf
	slot0_1.sortPanel = slot1:Find("add_panel/sort_panel")
	slot0_1.applyRedPage = GuildApplyRedPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.applyBluePage = GuildApplyBluePage.New(slot0_1._tf, slot0_1.event)
	slot1 = slot0_1._tf
	slot0_1.listEmptyTF = slot1:Find("empty")

	setActive(slot0_1.listEmptyTF, false)

	slot1 = slot0_1.listEmptyTF
	slot0_1.listEmptyTxt = slot1:Find("Text")

	setText(slot0_1.listEmptyTxt, i18n("list_empty_tip_joinguildui"))

	slot2 = slot0_1._tf

	setText(slot2:Find("tip"), slot2_0)

	slot1 = slot0_1.guildViewRect
	slot0_1.viewRect = slot1:GetComponent("LScrollRect")

	slot0_1.viewRect.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.viewRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1.items = {}
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.refreshBtn, function ()
		slot0_1:emit(JoinGuildMediator.REFRESH)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.searchBtn, function ()
		slot0_1:emit(JoinGuildMediator.SEARCH, slot0_1.searchBar.text)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortBtn, function ()
		if go(slot0_1.sortPanel).activeSelf then
			slot0_1:closeSortPanel()
		else
			slot0_1:openSortPanel()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortPanel, function ()
		slot0_1:closeSortPanel()
	end, SFX_PANEL)
end

slot0_0.openSortPanel = function(slot0)
	slot0.isOpenSortPanel = true

	setActive(slot0.sortPanel, true)

	if not slot0.isInitSort then
		slot0.isInitSort = true

		slot0:initSort()
	end
end

slot3_0 = {
	{
		"index_all"
	},
	{
		"index_blhx",
		{
			"faction",
			GuildConst.FACTION_TYPE_BLHX
		}
	},
	{
		"index_cszz",
		{
			"faction",
			GuildConst.FACTION_TYPE_CSZZ
		}
	},
	{
		"index_power",
		{
			"policy",
			GuildConst.POLICY_TYPE_POWER
		}
	},
	{
		"index_relax",
		{
			"policy",
			GuildConst.POLICY_TYPE_RELAXATION
		}
	}
}
slot4_0 = {}

slot0_0.initSort = function(slot0_1)
	local slot6
	for slot4, slot5_1 in ipairs(slot3_0) do
		slot6 = cloneTplTo(slot0_1.sortBtnTpl, slot0_1.sortBtnContainer)

		setImageSprite(slot6:Find("Image"), GetSpriteFromAtlas("ui/joinguildui_atlas", slot5_1[1]), true)
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1:filter(slot5_1)
				setActive(slot0_1.sortPanel, false)
			end
		end)
	end

	for slot4, slot5_1_1 in ipairs(slot4_0) do
		slot6 = cloneTplTo(slot0_1.sortBtnTpl, slot0_1.sortBtnContainer)

		setText(slot6:Find("Text"), slot5_1_1[2])
		onToggle(slot0_1, slot6, function (slot0)
			if slot0 then
				slot0_1:sortGuilds(slot5_1_1[1])
			end
		end)
	end
end

slot0_0.closeSortPanel = function(slot0)
	slot0.isOpenSortPanel = nil

	setActive(slot0.sortPanel, false)
end

slot0_0.onInitItem = function(slot0_1, slot1_1)
	slot0_1.items[slot1_1] = GuildApplyCard.New(slot1_1)

	onButton(slot0_1, slot0_1.items[slot1_1].applyBtn, function ()
		if slot0_1.playerVO:inGuildCDTime() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_leave_cd_time"))

			return
		end

		slot0_1:showApply(slot0_1.items[slot1_1].guildVO)
	end, SFX_PANEL)
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.items[slot2]

	if not slot3 then
		slot0:onInitItem(slot2)

		slot3 = slot0.items[slot2]
	end

	slot3:Update(slot0.sortVOs[slot1 + 1])
end

slot0_0.sortGuilds = function(slot0, slot1_1)
	slot0.sortVOs = slot0.guildVOs or {}

	table.sort(slot0.sortVOs, function (slot0, slot1)
		if not slot1_1 then
			return slot0.id < slot1.id
		elseif slot0[slot1_1] == slot1[slot1_1] then
			return slot0.id < slot1.id
		else
			return slot1[slot1_1] < slot0[slot1_1]
		end
	end)
	slot0.viewRect:SetTotalCount(#slot0.sortVOs, 0)
	setActive(slot0.listEmptyTF, #slot0.sortVOs <= 0)
end

slot0_0.filter = function(slot0, slot1)
	local slot2
	slot2 = slot1 or slot0.contextData.filterData
	slot0.sortVOs = {}

	if not slot2 or #slot2 < 2 then
		slot0.sortVOs = slot0.guildVOs or {}

		setImageSprite(slot0.sortBtn:Find("Image"), GetSpriteFromAtlas("ui/joinguildui_atlas", "index_all"), true)
	else
		for slot6, slot7 in ipairs(slot0.guildVOs) do
			if slot7[slot2[2][1]] == slot2[2][2] then
				table.insert(slot0.sortVOs, slot7)
			end
		end

		setImageSprite(slot0.sortBtn:Find("Image"), GetSpriteFromAtlas("ui/joinguildui_atlas", slot2[1]), true)
	end

	slot3 = _.all(slot0.sortVOs, function (slot0)
		return slot0:getFaction() == GuildConst.FACTION_TYPE_CSZZ
	end)
	slot4 = _.all(slot0.sortVOs, function (slot0)
		return slot0:getFaction() == GuildConst.FACTION_TYPE_BLHX
	end)
	slot0.contextData.filterData = slot2

	slot0.viewRect:SetTotalCount(#slot0.sortVOs, 0)
	setActive(slot0.listEmptyTF, #slot0.sortVOs <= 0)
end

slot0_0.showApply = function(slot0, slot1)
	local slot2
	slot2 = slot1:getFaction()

	if slot2 == GuildConst.FACTION_TYPE_BLHX then
		slot0.page = slot0.applyBluePage
	elseif slot2 == GuildConst.FACTION_TYPE_CSZZ then
		slot0.page = slot0.applyRedPage
	end

	slot0.page:ExecuteAction("Show", slot1)
end

slot0_0.CloseApply = function(slot0)
	if slot0.page and slot0.page:GetLoaded() and slot0.page:isShowing() then
		slot0.page:Hide()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isOpenSortPanel then
		slot0:closeSortPanel()
	elseif slot0.page and slot0.page:GetLoaded() and slot0.page:isShowing() then
		slot0.page:Hide()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		slot0:emit(slot0_0.ON_CLOSE)
	end
end

slot0_0.willExit = function(slot0)
	slot0.applyBluePage:Destroy()
	slot0.applyRedPage:Destroy()
	PoolMgr.GetInstance():DestroySprite("ui/JoinGuildUI_atlas")
end

return slot0_0
