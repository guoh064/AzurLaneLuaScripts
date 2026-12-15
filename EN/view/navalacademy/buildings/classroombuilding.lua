local slot0_0
slot0_0 = class("ClassRoomBuilding", import(".NavalAcademyUpgradableBuilding"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.bubbleImg = slot0.bubble:Find("icon"):GetComponent(typeof(Image))
	slot0.floatImg = slot0.floatTF:GetComponent(typeof(Image))
	slot0.isUpdateIcon = false
end

slot0_0.UpdateBubble = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = slot0_1:GetResField()
	slot2 = slot1:GetGenResCnt() > 0

	setActive(slot0_1.bubble, slot2)

	if slot2 then
		slot0_1:FloatAni()
	end

	if not slot0_1.isUpdateIcon then
		slot4 = Item.getConfigData(slot1:GetResourceType()).icon
		slot0_1.bubbleImg.sprite = LoadSprite(slot4)
		slot0_1.floatImg.sprite = LoadSprite(slot4)

		onButton(slot0_1, slot0_1.bubble, function ()
			local slot0
			slot0 = slot0_1:GetResField()

			slot0_1:emit(NavalAcademyMediator.ON_GET_CLASS_RES)
		end, SFX_PANEL)

		slot0_1.isUpdateIcon = true
	end
end

slot0_0.GetGameObjectName = function(slot0)
	return "classRoom"
end

slot0_0.GetTitle = function(slot0)
	return i18n("school_title_dajiangtang")
end

slot0_0.OnClick = function(slot0)
	slot0:emit(NavalAcademyMediator.ON_OPEN_CLASSROOM)
end

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot1 = slot0:IsUnlock()

	setActive(slot0._tf:Find("name/level"), slot1)
	setActive(slot0._tf:Find("name/lock"), not slot1)
end

slot0_0.IsUnlock = function(slot0)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "ClassMediator")
end

slot0_0.GetResField = function(slot0)
	return slot0.parent.classResField
end

return slot0_0
