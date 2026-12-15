local slot0_0
slot0_0 = class("BackYardDecorationMsgBox", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BackYardDecorationMsgBox"
end

slot0_0.OnLoaded = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.cancelBtn = slot0._tf:Find("frame/control/cancel_btn")
	slot0.deleteBtn = slot0._tf:Find("frame/control/delete_btn")
	slot0.saveBtn = slot0._tf:Find("frame/control/save_btn")
	slot0.applyBtn = slot0._tf:Find("frame/control/set_btn")
	slot0.input = slot0._tf:Find("frame/bound/input")
	slot0.inputField = slot0._tf:Find("frame/bound/input/InputField")
	slot0.desc = slot0._tf:Find("frame/bound/desc"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("frame/bound/mask/Icon"):GetComponent(typeof(Image))
	slot0.iconRaw = slot0._tf:Find("frame/bound/mask/Icon_raw"):GetComponent(typeof(RawImage))
	slot0.title = slot0._tf:Find("frame/title"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.innerMsgbox = slot0._tf:Find("msg")
	slot0.innerMsgboxContent = slot0.innerMsgbox:Find("bound/Text"):GetComponent(typeof(Text))
	slot0.innerMsgboxComfirmBtn = slot0.innerMsgbox:Find("btns/btn1")
	slot0.innerMsgboxCancelBtn = slot0.innerMsgbox:Find("btns/btn2")
	slot0.innerCloseBtn = slot0._tf:Find("msg/close")
	slot0.scrollTitleText = slot0.innerMsgbox:Find("bound/title"):GetComponent(typeof(Text))
	slot0.scrollText = slot0.innerMsgbox:Find("bound/scrollrect/Text"):GetComponent(typeof(Text))

	setText(slot0.cancelBtn:Find("Text"), i18n("word_cancel"))
	setText(slot0.deleteBtn:Find("Text"), i18n("word_delete"))
	setText(slot0.saveBtn:Find("Text"), i18n("word_save"))
	setText(slot0.applyBtn:Find("Text"), i18n("backyard_theme_word_apply"))
	setText(slot0.innerMsgboxComfirmBtn:Find("Text"), i18n("word_ok"))
	setText(slot0.innerMsgboxCancelBtn:Find("Text"), i18n("word_cancel"))
	setText(slot0.inputField:Find("Placeholder"), i18n("enter_theme_name"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.showInnerMsg then
			slot0_1:HideInnerMsgBox()
		else
			slot0_1:Hide()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.innerCloseBtn, function ()
		slot0_1:HideInnerMsgBox()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.deleteBtn, function ()
		local slot0
		if slot0_1.theme:IsPushed() then
			slot0 = slot0_1

			slot0:ShowInnerMsgBox(i18n("backyard_decoration_theme_template_delete_tip"), function ()
				slot0_1:emit(BackYardDecorationMediator.DELETE_THEME, slot0_1.theme.id)
				slot0_1:Hide()
			end, true)
		else
			slot0_1:emit(BackYardDecorationMediator.DELETE_THEME, slot0_1.theme.id)
			slot0_1:Hide()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.saveBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.inputField)

		if wordVer(slot0) > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_name_forbid"))

			return
		end

		slot0_1:emit(BackYardDecorationMediator.SAVE_THEME, slot0_1.theme.id, slot0)
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.applyBtn, function ()
		local slot1, slot0_2
		slot0_2 = function(slot0)
		end

		slot1 = slot0_1

		slot1:emit(BackYardDecorationMediator.APPLY_THEME, slot0_1.theme, function (slot0, slot1_3)
			local slot2, slot6
			gcAll(false)

			if slot0 then
				slot0_1:emit(BackYardDecorationMediator.ADD_FURNITURES, slot0_1.theme.id, slot1_3, slot0_2)
				slot0_1:Hide()
			else
				slot2 = slot0_1
				slot6 = slot0_1.theme

				slot2:ShowInnerMsgBox(i18n("backyarad_theme_replace", slot6:getName()), function ()
					slot0_1:emit(BackYardDecorationMediator.ADD_FURNITURES, slot0_1.theme.id, slot1_3, slot0_2)
					slot0_1:HideInnerMsgBox()
					slot0_1:Hide()
				end)
			end
		end)
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.inputField, function ()
		if not slot0_1.unEmpty then
			setText(slot0_1.desc, i18n("backyard_theme_save_tip"))
		end
	end)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.theme = slot1
	slot0.unEmpty = slot2

	if slot2 then
		slot0:ApplyTheme()
	else
		slot0:NewTheme()
	end

	slot0.title.text = slot2 and slot1:IsSystem() and i18n("courtyard_label_system_theme") or i18n("courtyard_label_custom_theme")

	setActive(slot0.frame, true)
	setActive(slot0._tf, true)
	setActive(slot0.innerMsgbox, false)
	setActive(slot0.input, not slot2)
	setActive(slot0.cancelBtn, not slot2)
	setActive(slot0.deleteBtn, slot2 and not slot1:IsSystem())
	setActive(slot0.applyBtn, slot2)
	setActive(slot0.saveBtn, not slot2)
	slot0._tf:SetAsLastSibling()
end

slot0_0.RemoveSizeTag = function(slot0, slot1)
	return string.gsub(string.gsub(slot1, "</size>", ""), "<size=%d+>", "")
end

slot0_0.ApplyTheme = function(slot0_1)
	local slot1
	slot1 = slot0_1.theme
	slot0_1.desc.text = i18n("backyard_theme_set_tip", slot1:getName())

	if not slot1:IsSystem() and (BackYardThemeTempalteUtil.FileExists(slot1:GetTextureIconName()) or slot1:IsPushed()) then
		setActive(slot0_1.iconRaw.gameObject, false)
		setActive(slot0_1.icon.gameObject, false)
		BackYardThemeTempalteUtil.GetTexture(slot1:GetTextureIconName(), slot1:GetIconMd5(), function (slot0)
			if not IsNil(slot0_1.iconRaw) and slot0 then
				setActive(slot0_1.iconRaw.gameObject, true)

				slot0_1.iconRaw.texture = slot0
			end
		end)
	else
		setActive(slot0_1.iconRaw.gameObject, false)
		setActive(slot0_1.icon.gameObject, true)

		slot0_1.icon.sprite = LoadSprite("furnitureicon/" .. slot1:getIcon())
	end
end

slot0_0.NewTheme = function(slot0)
	slot2 = slot0.theme.id

	setInputText(slot0.inputField, i18n("backyard_theme_defaultname") .. slot2)

	slot0.desc.text = i18n("backyard_theme_save_tip", i18n("backyard_theme_defaultname") .. slot2)
	slot0.icon.sprite = LoadSprite("furnitureicon/default_theme")

	setActive(slot0.iconRaw.gameObject, false)
	setActive(slot0.icon.gameObject, true)
end

slot0_0.ShowInnerMsgBox = function(slot0_1, slot1, slot2_1, slot3, slot4)
	setActive(slot0_1.frame, false)
	setActive(slot0_1.innerMsgbox, true)
	setActive(slot0_1.innerMsgboxCancelBtn, slot3)

	if slot4 then
		slot0_1.innerMsgboxContent.text = ""
		slot0_1.scrollTitleText.text = slot4
		slot0_1.scrollText.text = slot1
	else
		slot0_1.scrollTitleText.text = ""
		slot0_1.scrollText.text = ""
		slot0_1.innerMsgboxContent.text = slot1
	end

	onButton(slot0_1, slot0_1.innerMsgboxComfirmBtn, function ()
		if slot2_1 then
			slot2_1()
		end
	end, SFX_PANEL)

	if slot3 then
		onButton(slot0_1, slot0_1.innerMsgboxCancelBtn, function ()
			setActive(slot0_1.innerMsgbox, false)
			setActive(slot0_1.frame, true)
		end, SFX_PANEL)
	end

	slot0_1.showInnerMsg = true
end

slot0_0.HideInnerMsgBox = function(slot0)
	setActive(slot0.frame, true)
	setActive(slot0.innerMsgbox, false)

	slot0.showInnerMsg = false
end

slot0_0.OnDestroy = function(slot0)
	if not IsNil(slot0.iconRaw.texture) then
		Object.Destroy(slot0.iconRaw.texture)

		slot0.iconRaw.texture = nil
	end
end

return slot0_0
