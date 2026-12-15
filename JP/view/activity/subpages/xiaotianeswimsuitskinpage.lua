local slot0_0
slot0_0 = class("XiaotianeSwimsuitSkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.rtDayImage = slot0.bg:Find("day_image")
	slot0.rtCharacter = slot0.bg:Find("character")
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1
	slot0_0.super.OnUpdateFlush(slot0_1)
	setText(slot0_1.dayTF, i18n("activity_permanent_progress") .. slot0_1.nday .. "/" .. #slot0_1.taskGroup)
	GetImageSpriteFromAtlasAsync("ui/activityuipage/xiaotianeswimsuitskinpage_atlas", tostring(slot0_1.nday), slot0_1.rtDayImage, true)

	if not slot0_1.model then
		slot1 = PoolMgr.GetInstance()

		slot1:GetSpineChar("xiaotiane_2", true, function (slot0)
			if slot0_1.model then
				return
			end

			slot0_1.model = slot0
			tf(slot0).localScale = Vector3(1, 1, 1)

			slot0:GetComponent("SpineAnimUI"):SetAction("stand2", 0)
			setParent(slot0, slot0_1.rtCharacter)
		end)
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.model then
		PoolMgr.GetInstance():ReturnSpineChar("xiaotiane_2", slot0.model)

		slot0.prefab1 = nil
		slot0.model1 = nil
	end

	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
