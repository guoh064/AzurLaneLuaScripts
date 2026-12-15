slot0 = class("WorldBossInfoAndRankPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldBossInfoAndRankUI"
end

slot0.OnLoaded = function(slot0)
	slot0.toggleRank = slot0._tf:Find("rank")
	slot0.toggleInfo = slot0._tf:Find("info")
	slot0.myRankTF = slot0._tf:Find("rank_panel/tpl")
	slot0.rankList = UIItemList.New(slot0._tf:Find("rank_panel/list"), slot0.myRankTF)
	slot0.maxRankCnt = pg.gameset.joint_boss_fighter_max.key_value
	slot0.rankCnt1 = slot0._tf:Find("rank_panel/cnt/Text"):GetComponent(typeof(Text))
	slot0.rankTF = slot0._tf:Find("rank_panel")
	slot0.maskTF = slot0._tf:Find("rank_panel/mask")
	slot0.maskTxt = slot0._tf:Find("rank_panel/mask/Text"):GetComponent(typeof(Text))
	slot0.infoTitle = slot0._tf:Find("info_panel/title/Text"):GetComponent(typeof(Text))
	slot0.infoSkillList = UIItemList.New(slot0._tf:Find("info_panel/scrollrect/content"), slot0._tf:Find("info_panel/scrollrect/content/tpl"))
end

slot0.SetCallback = function(slot0, slot1, slot2)
	slot0.callback = slot1
	slot0.flushRankCallback = slot2
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf

	slot1:SetSiblingIndex(2)
	onToggle(slot0_1, slot0_1.toggleInfo, function (slot0)
		if slot0 then
			slot0_1:ResetInfoLayout()
		end
	end)
end

slot0.Flush = function(slot0, slot1, slot2)
	slot0.boss = slot1
	slot0.proxy = slot2

	slot0:FlushRank()
	slot0:FlushInfo()

	if not slot0.boss:IsFullHp() then
		triggerToggle(slot0.toggleRank, true)
	else
		triggerToggle(slot0.toggleInfo, true)
		slot0:ResetInfoLayout()
	end
end

slot0.FlushInfo = function(slot0)
	local slot1_1
	slot0.infoTitle.text = slot0.boss.config.name
	slot1_1 = slot0.boss.config.description

	slot0.infoSkillList:make(function (slot0, slot1, slot2_2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			GetSpriteFromAtlasAsync("ui/WorldBossUI_atlas", "color_" .. slot3[2], function (slot0)
				slot2_2:Find("color"):GetComponent(typeof(Image)).sprite = slot0
			end)
			setText(slot2_2:Find("color/Text"), slot3[1])
		end
	end)
	slot0.infoSkillList:align(#slot1_1)
end

slot0.ResetInfoLayout = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = 28
	slot2_1 = slot0_1.boss.config.description

	onNextTick(function ()
		local slot0
		if slot0_1.exited then
			return
		end

		slot0 = slot0_1.infoSkillList

		slot0:each(function (slot0, slot1)
			local slot3, slot5, slot6, slot7, slot8
			slot3 = slot2_1[slot0 + 1][3]
			slot5 = "　"
			slot6, slot7 = math.modf(slot1:Find("color/Text").sizeDelta.x / slot1_1)
			slot8 = math.ceil(slot1_1 * slot7)

			for slot12 = 1, slot6 do
				slot5 = slot5 .. "　"
			end

			if slot7 > 0 then
				slot5 = slot5 .. "<size=" .. slot8 .. ">　</size>"
			end

			setText(slot1:Find("Text"), slot5 .. slot3)
		end)
	end)
end

slot0.FlushRank = function(slot0_1)
	local slot1, slot4, slot3_1
	slot1 = slot0_1.boss

	if not slot1 then
		return
	end

	slot3_1 = slot0_1.proxy:GetRank(slot1.id)
	slot4 = 0

	if not slot3_1 then
		slot0_1:emit(WorldBossMediator.ON_RANK_LIST, slot1.id)
	else
		slot0_1.rankList:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				slot0_1:UpdateRankTF(slot2, slot3_1[slot1 + 1], slot1 + 1)
			end
		end)
		slot0_1.rankList:align(math.min(#slot3_1, 3))
		slot0_1:UpdateSelfRank(slot3_1)

		slot4 = #slot3_1
	end

	slot0_1.rankCnt1.text = slot4 .. "<color=#A2A2A2>/" .. slot0_1.maxRankCnt .. "</color>"

	if slot0_1.flushRankCallback then
		slot0_1.flushRankCallback(slot4, slot0_1.maxRankCnt)
	end

	slot0_1:AddWaitResultTimer()
end

slot0.AddWaitResultTimer = function(slot0_1)
	local slot1, slot2
	slot0_1:RemoveWaitTimer()

	slot1 = slot0_1.boss
	slot2 = slot1:ShouldWaitForResult()

	setActive(slot0_1.maskTF, slot2)

	if slot2 then
		local slot3_1
		slot3_1 = slot1:GetWaitForResultTime()
		slot0_1.waitTimer = Timer.New(function ()
			local slot1
			slot1 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot1 < 0 then
				slot0_1:AddWaitResultTimer()

				if slot0_1.callback then
					slot0_1.callback(false)
				end
			else
				slot0_1.maskTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
			end
		end, 1, -1)

		slot0_1.waitTimer:Start()

		if slot0_1.callback then
			slot0_1.callback(true)
		end
	end
end

slot0.RemoveWaitTimer = function(slot0)
	if slot0.waitTimer then
		slot0.waitTimer:Stop()

		slot0.waitTimer = nil
	end
end

slot0.UpdateRankTF = function(slot0_1, slot1, slot2_1, slot3)
	setText(slot1:Find("name"), slot2_1.name)
	setText(slot1:Find("value/Text"), slot2_1.damage)
	setText(slot1:Find("number"), slot2_1.number or slot3)
	setActive(slot1:Find("value/view"), not slot2_1.isSelf)
	onButton(slot0_1, slot1:Find("value/view"), function ()
		slot0_1:emit(WorldBossMediator.FETCH_RANK_FORMATION, slot2_1.id, slot0_1.boss.id)
	end, SFX_PANEL)
end

slot0.UpdateSelfRank = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in ipairs(slot1) do
		if slot7.isSelf then
			slot2 = slot7
			slot2.number = slot6

			break
		end
	end

	if slot2 then
		slot0:UpdateRankTF(slot0.myRankTF, slot2)
	end
end

slot0.OnDestroy = function(slot0)
	slot0:RemoveWaitTimer()
end

return slot0
