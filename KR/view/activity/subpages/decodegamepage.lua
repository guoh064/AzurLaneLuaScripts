local slot0_0, slot1_0
slot0_0 = class("DecodeGamePage", import(".TemplatePage.SkinTemplatePage"))
slot1_0 = nil

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.dayTF = slot0.bg:Find("Text"):GetComponent(typeof(Text))
	slot0.item = slot0.bg:Find("items/item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.start = slot0._tf:Find("AD/start")
	slot0.itemIcon = slot0._tf:Find("AD/ring/icon")
	slot0.itemLock = slot0._tf:Find("AD/ring/lock")
	slot0.itemGot = slot0._tf:Find("AD/ring/got")
	slot0.itemProgressG = slot0._tf:Find("AD/ring/bar_g")
	slot0.itemProgressB = slot0._tf:Find("AD/ring/bar_b")
	slot0.red = slot0._tf:Find("AD/red")
	slot0.number1 = slot0._tf:Find("AD/1"):GetComponent(typeof(Image))
	slot0.number2 = slot0._tf:Find("AD/2"):GetComponent(typeof(Image))
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)

	slot1_0 = slot0.activity:getConfig("config_client").decodeGameId

	onButton(slot0, slot0.start, function ()
		pg.m02:sendNotification(GAME.REQUEST_MINI_GAME, {
			type = MiniGameRequestCommand.REQUEST_HUB_DATA,
			callback = function ()
				pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_0)
			end
		})
	end, SFX_PANEL)
	GetImageSpriteFromAtlasAsync("equips/" .. Equipment.New({
		id = DecodeGameConst.AWARD[2]
	}):getConfig("icon"), "", slot0.itemIcon)
end

slot0_0.GetProgressColor = function(slot0)
	return "#E6F9FD", "#738285"
end

slot0_0.OnUpdateFlush = function(slot0_1)
	slot0_0.super.OnUpdateFlush(slot0_1)

	slot0_1.dayTF.text = slot0_1.nday .. "/7"

	pg.m02:sendNotification(GAME.REQUEST_MINI_GAME, {
		type = MiniGameRequestCommand.REQUEST_HUB_DATA,
		callback = function ()
			slot0_1:UpdateGameProgress()
		end
	})
end

slot0_0.UpdateGameProgress = function(slot0)
	local slot1, slot5, slot6, slot7, slot9, slot10
	slot1 = getProxy(MiniGameProxy)
	slot5 = DecodeGameModel.New()

	slot5:SetData(DecodeMiniGameView.GetData(slot1:GetHubByGameId(slot1_0), slot1:GetMiniGameData(slot1_0)))

	slot6 = slot5:GetUnlockedCnt()

	if slot6 < DecodeGameConst.MAP_ROW * DecodeGameConst.MAP_COLUMN * DecodeGameConst.MAX_MAP_COUNT then
		setFillAmount(slot0.itemProgressB, slot6 * DecodeGameConst.PROGRESS2FILLAMOUMT)
	else
		setFillAmount(slot0.itemProgressB, 1)
	end

	slot7 = {
		0.212,
		0.538,
		1
	}
	slot9 = 0

	for slot13, slot14 in ipairs(slot5:GetPassWordProgress()) do
		if slot14 then
			slot9 = slot9 + 1
		end
	end

	setFillAmount(slot0.itemProgressG, slot9 == 0 and 0 or slot7[slot9])

	slot10 = slot5.isFinished

	setActive(slot0.itemLock, not slot10)
	setActive(slot0.itemGot, slot10)
	slot0:UpdateCanUseCnt(slot5.canUseCnt)
	setActive(slot0.red, not slot10 and slot0:IsFinishAllTasks())
end

slot0_0.IsFinishAllTasks = function(slot0)
	return _.all(slot0.taskGroup[#slot0.taskGroup], function (slot0)
		return getProxy(TaskProxy):getFinishTaskById(slot0) ~= nil
	end)
end

slot0_0.UpdateCanUseCnt = function(slot0, slot1)
	local slot3
	slot2 = math.floor(slot1 / 10)
	slot3 = slot1 % 10
	slot0.number1.sprite = GetSpriteFromAtlas("ui/DecodeGameNumber_atlas", slot2)
	slot0.number2.sprite = GetSpriteFromAtlas("ui/DecodeGameNumber_atlas", slot3)
	tf(slot0.number1).localPosition = slot2 == 1 and Vector3(571, 221.6) or Vector3(551.7, 221.6)
	tf(slot0.number2).localPosition = slot3 == 1 and Vector3(644, 221.6) or Vector3(625.5, 221.6)
end

return slot0_0
