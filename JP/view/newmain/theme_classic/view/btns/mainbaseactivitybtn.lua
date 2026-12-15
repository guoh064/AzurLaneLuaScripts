local slot0_0
slot0_0 = class("MainBaseActivityBtn")
slot0_0.UPDATED_TIP = "MainBaseActivityBtn::UPDATED_TIP"

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4)
	slot0.tpl = slot1

	pg.DelegateInfo.New(slot0)

	slot0.event = slot2
	slot0.hideSubImg = slot4

	if slot3 then
		slot0._tf = slot0.tpl
	end
end

slot0_0.GetLinkConfig = function(slot0_1)
	local slot4, slot2_1
	slot2_1 = pg.activity_link_button
	slot4 = _.select(slot2_1.get_id_list_by_name[slot0_1:GetEventName()] or {}, function (slot0)
		local slot1
		slot1 = slot2_1[slot0].time

		if type(slot1) == "table" and slot1[1] and slot1[1] == "default" then
			return slot0_1:InActTime(slot1[2])
		else
			return pg.TimeMgr.GetInstance():inTime(slot1)
		end
	end)

	if #slot4 > 0 then
		table.sort(slot4, CompareFuncs({
			function (slot0)
				return slot2_1[slot0].order
			end
		}))

		return slot2_1[slot4[1]]
	end
end

slot0_0.InActTime = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1 or slot0:GetActivityID()

	if slot2 then
		slot3 = getProxy(ActivityProxy)
		slot4 = slot3
		slot3 = slot3.getActivityById(slot4, slot2)

		return slot3 and not slot3:isEnd()
	end

	return false
end

slot0_0.InShowTime = function(slot0)
	local slot1
	slot1 = slot0:GetLinkConfig()

	if slot1 ~= nil then
		slot0.config = slot1

		return true
	else
		return false
	end
end

slot0_0.NewGameObject = function(slot0)
	return slot0._tf or Object.Instantiate(slot0.tpl, slot0.tpl.parent).transform
end

slot0_0.Init = function(slot0_1, slot1)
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

slot0_0.Register = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.config.type <= 0 then
			slot0_1:CustomOnClick()
		else
			slot0_1:OnClick()
		end
	end, SFX_MAIN)
end

slot0_0.OnClick = function(slot0)
	slot0_0.Skip(slot0, slot0.config)
end

slot0_0.InitImage = function(slot0_1, slot1_1)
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

slot0_0.InitSubImage = function(slot0)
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

slot0_0.GetTipImage = function(slot0)
	return "tip"
end

slot0_0.InitTipImage = function(slot0)
	local slot1
	slot1 = slot0:GetTipImage()

	if not slot1 or slot1 == slot0.tipImageName then
		return
	end

	slot0.tipImageName = slot1

	GetImageSpriteFromAtlasAsync("LinkButton/" .. slot1, "", slot0.tipTr, true)
end

slot0_0.UpdatePosition = function(slot0, slot1)
	slot2 = math.max(slot1 - 5, 0)
	slot0._tf.anchoredPosition = Vector2(-6 - 200 * slot2, -150 - (slot1 - slot2 - 1) * (slot0._tf.sizeDelta.y + -20), 0)
end

slot0_0.Clear = function(slot0)
	if slot0._tf then
		setActive(slot0._tf, false)
	end
end

slot0_0.emit = function(slot0, ...)
	slot0.event:emit(...)
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	if slot0._tf then
		Destroy(slot0._tf.gameObject)

		slot0._tf = nil
	end
end

slot0_0.Skip = function(slot0_1, slot1_1)
	local slot2
	if slot1_1.type == GAMEUI_BANNER_1 then
		Application.OpenURL(slot1_1.param)
	elseif slot1_1.type == GAMEUI_BANNER_2 then
		slot0_1:emit(NewMainMediator.SKIP_SCENE, slot1_1.param)
	elseif slot1_1.type == GAMEUI_BANNER_3 then
		slot0_1:emit(NewMainMediator.SKIP_ACTIVITY, tonumber(slot1_1.param))
	elseif slot1_1.type == GAMEUI_BANNER_4 then
		slot0_1:emit(NewMainMediator.SKIP_SHOP, slot1_1.param)
	elseif slot1_1.type == GAMEUI_BANNER_5 then
		-- Nothing
	elseif slot1_1.type == GAMEUI_BANNER_6 then
		slot0_1:emit(NewMainMediator.GO_SCENE, SCENE.SELTECHNOLOGY)
	elseif slot1_1.type == GAMEUI_BANNER_7 then
		slot0_1:emit(NewMainMediator.GO_MINI_GAME, slot1_1.param[1])
	elseif slot1_1.type == GAMEUI_BANNER_8 then
		if getProxy(GuildProxy):getRawData() then
			slot0_1:emit(NewMainMediator.GO_SCENE, SCENE.GUILD)
		else
			slot0_1:emit(NewMainMediator.GO_SCENE, SCENE.NEWGUILD)
		end
	elseif slot1_1.type == GAMEUI_BANNER_14 then
		slot0_1:emit(NewMainMediator.OPEN_KINK_BUTTON_LAYER, Context.New({
			mediator = _G[slot1_1.param.mediator],
			viewComponent = _G[slot1_1.param.view]
		}))
	elseif slot1_1.type == GAMEUI_BANNER_15 then
		slot0_1:emit(NewMainMediator.SKIP_INS)
	elseif slot1_1.type == GAMEUI_BANNER_16 then
		if type(slot1_1.param) == "table" then
			slot0_1.IsPlayeds = pg.NewStoryMgr.GetInstance():IsPlayed(slot1_1.param[2])

			if not slot0_1.IsPlayeds then
				slot2 = pg.NewStoryMgr.GetInstance()

				slot2:Play(slot1_1.param[2], function ()
					slot0_1:emit(NewMainMediator.SKIP_CORE_ACTIVITY, slot1_1.param[1])
				end)
			else
				slot0_1:emit(NewMainMediator.SKIP_CORE_ACTIVITY, slot1_1.param[1])
			end
		else
			slot0_1:emit(NewMainMediator.SKIP_CORE_ACTIVITY, slot1_1.param)
		end
	end
end

slot0_0.ResPath = function(slot0)
	return "LinkButton"
end

slot0_0.GetActivityID = function(slot0)
	assert(false, "策划配置default类型 必须重写这个方法")
end

slot0_0.CustomOnClick = function(slot0)
	assert(false, "策划配置type = 0 这个按钮必须自己定义跳转行为")
end

slot0_0.GetEventName = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0_0.OnInit = function(slot0)
end

return slot0_0
