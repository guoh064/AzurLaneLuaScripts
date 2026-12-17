pg = pg or {}
pg.ClickEffectMgr = singletonClass("ClickEffectMgr")
slot0 = pg.ClickEffectMgr
slot0.CONFIG = {
	NORMAL = {
		"ui",
		"clickeffect"
	},
	DORM3D = {
		"ui",
		"clickeffectdorm"
	}
}

slot0.Init = function(slot0, slot1)
	print("initializing click effect manager...")

	slot0.OverlayCamera = tf(GameObject.Find("OverlayCamera"))
	slot0.OverlayEffect = slot0.OverlayCamera:Find("Overlay/UIEffect")
	slot0.OverlayEffectClickCom = slot0.OverlayEffect:GetComponent("ClickEffectBehaviour")

	slot0.OverlayEffectClickCom:Init(slot0.OverlayCamera:GetComponent("Camera"), slot0.OverlayEffect)

	slot0.effectClick = nil
	slot0.effectDic = {}

	slot0:UpdateTouchEffect()
	slot0:SetClickEffect("NORMAL", nil, nil, slot1)
end

slot0.UpdateTouchEffect = function(slot0)
	SetActive(slot0.OverlayEffect, SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowTouchEffect))
end

slot0.ClearClickEffect = function(slot0)
	if slot0.clickEffect then
		slot0.OverlayEffectClickCom:UnRegisterEffect()
		SetActive(slot0.clickEffect, false)

		slot0.clickEffect = nil
	end
end

slot0.SetClickEffect = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot5, slot6_1, slot7_1
	if not slot0_1.CONFIG[slot1] then
		return
	end

	slot5 = slot0_1.CONFIG[slot1][1]
	slot6_1 = slot0_1.CONFIG[slot1][2]

	slot0_1:ClearClickEffect()

	slot0_1.clickEffect = slot0_1.effectDic[slot6_1]

	slot7_1 = function()
		slot0_1.OverlayEffectClickCom:RegisterEffect(slot0_1.clickEffect, slot2_1, slot3_1)

		if slot4_1 then
			slot4_1()
		end
	end

	if slot0_1.clickEffect then
		slot7_1()
	else
		LoadAnyAsync(slot5 .. "/" .. slot6_1, "", typeof(GameObject), function (slot0)
			slot0_1.effectDic[slot6_1] = go(slot0)

			setParent(slot0_1.effectDic[slot6_1], slot0_1.OverlayEffect)

			slot0_1.clickEffect = slot0_1.effectDic[slot6_1]

			slot7_1()
		end)
	end
end
