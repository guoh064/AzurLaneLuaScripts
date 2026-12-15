local slot0_0
slot0_0 = class("PublicGuildOfficePage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "PublicGuildDonateBluePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.itemList = UIItemList.New(slot0._tf:Find("frame/donate_panel/list"), slot0._tf:Find("frame/donate_panel/list/tpl"))
	slot0.cntTxt = slot0._tf:Find("frame/donate_panel/cnt/Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_1.cards = {}
	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateDonateTask(slot2, slot0_1.displays[slot1 + 1])
		end
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0.guild = slot1

	slot0:Flush()
	slot0_0.super.Show(slot0)
end

slot0_0.Flush = function(slot0)
	slot0.displays = slot0.guild:GetDonateTasks()

	slot0.itemList:align(#slot0.displays)
	pg.GuildPaintingMgr.GetInstance():Update("guild_office_blue", Vector3(-737, -171, 0))
end

slot0_0.UpdateDonateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5_1
	slot4 = slot0_1.guild:GetRemainDonateCnt()
	slot5_1 = slot0_1.cards[slot1]

	if not slot5_1 then
		slot5_1 = GuildDonateCard.New(slot1)
		slot0_1.cards[slot1] = slot5_1
	end

	slot5_1:update(slot2)
	onButton(slot0_1, slot5_1.commitBtn, function ()
		local slot1, slot3, slot5, slot0_2
		slot0_2 = slot5_1.dtask
		slot1 = slot0_2:getCommitItem()
		slot3 = slot5_1:GetResCntByAward(slot1)
		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			content = i18n("guild_donate_tip", Drop.Create(slot1):getConfig("name"), slot1[3], slot3, slot3 < slot1[3] and "#FF5C5CFF" or "#92FC63FF"),
			onYes = function ()
				slot0_1:emit(PublicGuildMainMediator.ON_COMMIT, slot0_2.id)
			end
		})
	end, SFX_PANEL)
	setButtonEnabled(slot5_1.commitBtn, slot4 > 0)

	slot0_1.cntTxt.text = i18n("guild_left_donate_cnt", slot4)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
