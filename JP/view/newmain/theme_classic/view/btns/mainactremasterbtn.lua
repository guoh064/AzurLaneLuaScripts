slot0 = class("MainActRemasterBtn")

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0.tpl = slot1

	pg.DelegateInfo.New(slot0)

	slot0.event = slot2
	slot0.hideSubImg = slot4

	if slot3 then
		slot0._tf = slot0.tpl
	end
end

slot0.GetLinkConfig = function(slot0)
	return {
		param = "0",
		name = "event_actremaster",
		text_pic = "text_event_all",
		type = 3,
		pic = "event_actremaster",
		id = 1,
		group_id = 1,
		order = 1,
		time = {
			"default",
			51033
		}
	}
end

slot0.InShowTime = function(slot0)
	slot0.config = slot0:GetLinkConfig()

	return getProxy(ActivityRemasterProxy):ShouldShowActiveBtn()
end

slot0.NewGameObject = function(slot0)
	return slot0._tf or Object.Instantiate(slot0.tpl, slot0.tpl.parent).transform
end

slot0.Init = function(slot0_1, slot1)
	local slot2
	slot0_1._tf = slot0_1:NewGameObject()
	slot0_1._tf.gameObject.name = slot0_1.__cname
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Image")
	slot0_1.image = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1._tf
	slot2 = slot2:Find("sub_Image")
	slot0_1.subImage = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Tip")
	slot0_1.tipTr = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1._tf
	slot2 = slot2:Find("Tip/Text")
	slot0_1.tipTxt = slot2:GetComponent(typeof(Text))

	setActive(slot0_1._tf, true)

	slot0_1.tipTxt.text = ""

	slot0_1:InitTipImage()
	slot0_1:UpdatePosition(slot1)
	slot0_1:InitSubImage()
	slot0_1:InitImage(function ()
		slot0_1:OnInit()
		slot0_1:Register()
	end)
end

slot0.Register = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(NewMainMediator.OPEN_ACT_REMASTER_SCENE)
	end, SFX_MAIN)
end

slot0.InitImage = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.config.pic

	if not slot2 or slot2 == slot0_1.imgName then
		slot1_1()

		return
	end

	slot0_1.imgName = slot2

	LoadSpriteAtlasAsync(slot0_1:ResPath() .. "/" .. slot2, "", function (slot0)
		if IsNil(slot0_1.image) then
			return
		end

		slot0_1.image.sprite = slot0

		slot0_1.image:SetNativeSize()
		slot1_1()
	end)
end

slot0.InitSubImage = function(slot0)
	local slot1
	if slot0.hideSubImg then
		setActive(slot0.subImage.gameObject, false)

		return
	end

	slot1 = slot0.config.text_pic

	setActive(slot0.subImage.gameObject, slot1 ~= nil and slot1 ~= "")

	if not slot1 or slot1 == slot0.subImgName then
		return
	end

	slot0.subImgName = slot1

	GetImageSpriteFromAtlasAsync(slot0:ResPath() .. "/" .. slot1, "", slot0.subImage, true)
end

slot0.GetTipImage = function(slot0)
	return "tip"
end

slot0.InitTipImage = function(slot0)
	local slot1
	slot1 = slot0:GetTipImage()

	if not slot1 or slot1 == slot0.tipImageName then
		return
	end

	slot0.tipImageName = slot1

	GetImageSpriteFromAtlasAsync("LinkButton/" .. slot1, "", slot0.tipTr, true)
end

slot0.UpdatePosition = function(slot0, slot1)
	slot0._tf.anchoredPosition = Vector2(slot0._tf.anchoredPosition.x, -150 - (slot1 - 1) * (slot0._tf.sizeDelta.y + -20), 0)
end

slot0.Clear = function(slot0)
	if slot0._tf then
		setActive(slot0._tf, false)
	end
end

slot0.emit = function(slot0, ...)
	slot0.event:emit(...)
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	if slot0._tf then
		Destroy(slot0._tf.gameObject)

		slot0._tf = nil
	end
end

slot0.ResPath = function(slot0)
	return "LinkButton"
end

slot0.GetActivityID = function(slot0)
	assert(false, "策划配置default类型 必须重写这个方法")
end

slot0.CustomOnClick = function(slot0)
	assert(false, "策划配置type = 0 这个按钮必须自己定义跳转行为")
end

slot0.GetEventName = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0.OnInit = function(slot0)
	setActive(slot0.tipTr.gameObject, true)
end

return slot0
