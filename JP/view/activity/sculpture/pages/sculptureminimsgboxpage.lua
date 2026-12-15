local slot0_0
slot0_0 = class("SculptureMiniMsgBoxPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculptureMiniMsgBoxUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.contentTxt = slot0._tf:Find("frame/Text"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("frame/btns/btn_confrim")
	slot0.btnImg = slot0.confirmBtn:GetComponent(typeof(Image))
	slot0.cancelBtn = slot0._tf:Find("frame/btns/btn_cancel")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()

		if slot0_1.settings.onYes then
			slot0_1.settings.onYes()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.settings.model then
			return
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		if slot0_1.settings.model then
			return
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.settings = slot1
	slot0.contentTxt.text = HXSet.hxLan(slot1.content)

	SetParent(slot0._tf, pg.UIMgr.GetInstance().OverlayMain)

	slot0.btnImg.sprite = GetSpriteFromAtlas("ui/SculptureUI_atlas", slot1.yes_text or "btn_confrim")

	if slot1.effect then
		slot0:LoadEffect()
	end

	setActive(slot0.cancelBtn, slot1.showNo)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.effectGo then
		Object.Destroy(slot0.effectGo)

		slot0.effectGo = nil
	end
end

slot0_0.LoadEffect = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = "liwucaijian_caidai"

	if not slot0_1.effectGo then
		slot2 = ResourceMgr.Inst

		slot2:getAssetAsync("ui/" .. slot1_1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
			if slot0_1.exited then
				return
			end

			slot0_1.effectGo = Object.Instantiate(slot0, slot0_1._tf)
			slot0_1.effectGo.name = slot1_1
		end), true, true)
	else
		setActive(slot0_1.effectGo, false)
		setActive(slot0_1.effectGo, true)
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
