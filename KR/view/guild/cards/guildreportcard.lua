slot0 = class("GuildReportCard")

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	slot0_1.viewComponent = slot2
	slot0_1._go = slot1
	slot0_1._tf = tf(slot1)

	pg.DelegateInfo.New(slot0_1)

	slot3 = slot0_1._tf
	slot0_1.bg = slot3:GetComponent(typeof(Image))
	slot3 = slot0_1._tf
	slot3 = slot3:Find("label")
	slot0_1.label = slot3:GetComponent(typeof(Image))
	slot3 = slot0_1._tf
	slot3 = slot3:Find("title/name")
	slot0_1.titleTxt = slot3:GetComponent(typeof(Text))
	slot3 = slot0_1._tf
	slot3 = slot3:Find("desc")
	slot0_1.descTxt = slot3:GetComponent(typeof(Text))
	slot4 = slot0_1._tf
	slot5 = slot0_1._tf
	slot0_1.awardList = UIItemList.New(slot4:Find("awards/content"), slot5:Find("awards/content/item"))
	slot3 = slot0_1._tf
	slot0_1.getBtn = slot3:Find("get")
	slot3 = slot0_1._tf
	slot0_1.gotBtn = slot3:Find("got")
	slot3 = slot0_1._tf
	slot0_1.rankBtn = slot3:Find("rank")

	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1.viewComponent:ShowReportRank(slot0_1.report.id)
	end, SFX_PANEL)
end

slot0.Update = function(slot0, slot1)
	slot0.report = slot1
	slot2 = slot1:GetType()
	slot0.bg.sprite = GetSpriteFromAtlas("ui/GuildEventReportUI_atlas", "bg_" .. slot2)
	slot0.label.sprite = GetSpriteFromAtlas("ui/GuildEventReportUI_atlas", "text_" .. slot2)
	slot3 = slot1:IsSubmited()

	setActive(slot0.getBtn, not slot3)
	setActive(slot0.gotBtn, slot3)

	if not slot3 then
		setGray(slot0.getBtn, slot1:IsLock(), true)
	end

	slot0:UpdateAwards()

	slot0.titleTxt.text = slot1:getConfig("name")
	slot0.descTxt.text = slot1:GetReportDesc()

	setActive(slot0.rankBtn, slot1:IsBoss())
end

slot0.UpdateAwards = function(slot0_1)
	local slot2_1, slot3_1
	slot2_1, slot3_1 = slot0_1.report:GetDrop()

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1.viewComponent:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
			setActive(slot2:Find("icon_bg/bouns"), slot1 + 1 <= slot3_1)
		end
	end)
	slot0_1.awardList:align(#slot2_1)
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
