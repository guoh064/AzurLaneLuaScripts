slot0 = class("IslandAchievementCard")

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot0_1.parent = slot2
	slot3 = slot0_1._tf
	slot0_1.nameTF = slot3:Find("name")
	slot3 = slot0_1._tf
	slot0_1.descTF = slot3:Find("desc")
	slot3 = slot0_1._tf
	slot0_1.goTF = slot3:Find("status/go")
	slot3 = slot0_1._tf
	slot0_1.getBtn = slot3:Find("status/get")
	slot3 = slot0_1._tf
	slot0_1.gotTF = slot3:Find("status/got")
	slot3 = slot0_1._tf
	slot0_1.lockTF = slot3:Find("lock")
	slot3 = slot0_1._tf
	slot3 = slot3:Find("stages")
	slot0_1.stageUIList = UIItemList.New(slot3, slot3:Find("tpl"))
	slot4 = slot0_1.stageUIList

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateStageItem(slot1, slot2)
		end
	end)

	slot4 = slot0_1._tf
	slot4 = slot4:Find("awards")
	slot0_1.awardUIList = UIItemList.New(slot4, slot4:Find("tpl"))
	slot5 = slot0_1.awardUIList

	slot5:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAwardItem(slot1, slot2)
		end
	end)
end

slot0.UpdateStageItem = function(slot0, slot1, slot2)
	local slot3, slot6
	slot2:GetComponent(typeof(Animation)):Stop()

	slot3 = slot1 + 1

	GetImageSpriteFromAtlasAsync("islandachievement", "achv_stage_" .. slot3, slot2:Find("icon"))

	slot5 = slot0.stageAchvs[slot3]
	slot2.name = slot5.id

	setActive(slot2:Find("line"), not (slot3 == 1))

	slot6 = slot5:GetStatus() == IslandAchievement.STATUS.GOT

	setActive(slot2:Find("line/got"), slot6)
	setActive(slot2:Find("circle/got"), slot6)
end

slot0.UpdateAwardItem = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.awards[slot1 + 1]

	GetImageSpriteFromAtlasAsync(slot3_1:getIcon(), "", slot2:Find("icon"))
	setText(slot2:Find("count"), slot3_1.count)
	onButton(slot0_1.parent, slot2, function ()
		slot0_1.parent:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot3_1
		})
	end)
end

slot0.UpdataData = function(slot0)
	local slot1, slot2, slot4
	setText(slot0.nameTF, slot0.achv:getConfig("name"))

	slot1 = slot0.achvAgency:GetCurProgress(slot0.achv)
	slot2 = slot0.achv:GetNum()

	setText(slot0.descTF, string.gsub(string.gsub(slot0.achv:getConfig("desc"), "$1", slot1), "$2", slot2))

	slot4 = slot0.achv:GetStatus()

	setActive(slot0.gotTF, slot4 == IslandAchievement.STATUS.GOT)
	setActive(slot0.getBtn, slot4 == IslandAchievement.STATUS.GET)

	slot5 = slot4 == IslandAchievement.STATUS.NORMAL

	setActive(slot0.goTF, slot5)

	if slot5 then
		setText(slot0.goTF:Find("Text"), slot1 .. "/" .. slot2)
	end

	slot0.awards = slot0.achv:GetAwards()

	slot0.awardUIList:align(#slot0.awards)
end

slot0.Update = function(slot0, slot1)
	slot0.achv = slot1
	slot0.achvAgency = getProxy(IslandProxy):GetIsland():GetAchievementAgency()

	slot0:UpdataData()

	slot0.stageAchvs = underscore.select(slot0.achvAgency:GetGroup(slot0.achv:getConfig("group")):GetSortAchvList(), function (slot0)
		return not slot0:IsHideType() or slot0:GetStatus() == IslandAchievement.STATUS.GET
	end)

	slot0.stageUIList:align(#slot0.stageAchvs)
end

slot0.PlayStageAnim = function(slot0, slot1, slot2_1)
	local slot3, slot4_1
	slot3 = slot0.stageUIList.container:Find(tostring(slot1))
	slot4_1 = slot3:GetComponent(typeof(DftAniEvent))

	slot4_1:SetEndEvent(function ()
		existCall(slot2_1)
		slot4_1:SetEndEvent(nil)
	end)
	slot3:GetComponent(typeof(Animation)):Play()
end

slot0.Dispose = function(slot0)
end

return slot0
