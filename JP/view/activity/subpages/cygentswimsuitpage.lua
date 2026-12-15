local slot0_0
slot0_0 = class("CygentSwimsuitPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot0_0.super.OnFirstFlush(slot0_1)

	slot1 = PoolMgr.GetInstance()

	slot1:GetSpineChar("xiaotiane_2", false, function (slot0)
		slot0.transform.localScale = Vector3(0.7, 0.7, 1)

		slot0.transform:SetParent(slot0_1.bg:Find("char"), false)
		slot0:GetComponent(typeof(SpineAnimUI)):SetAction("stand", 0)

		slot0_1.model = slot0
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	GetImageSpriteFromAtlasAsync("numbericon/t1/" .. slot0.nday, "", slot0.bg:Find("day1"))
	setText(slot0.bg:Find("progress"), "進度:" .. slot0.nday .. "/10")
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.model then
		slot0.model.transform.localScale = Vector3.one

		PoolMgr.GetInstance():ReturnSpineChar("xiaotiane_2", slot0.model)

		slot0.model = nil
	end
end

return slot0_0
