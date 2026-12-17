local slot0, slot1_0, slot2_0
slot0 = class("BackYardDecorationPutCard")
slot1_0 = {
	"word_furniture",
	"word_decorate",
	"word_wallpaper",
	"word_floorpaper",
	"word_wall",
	"word_collection",
	"word_shipskin",
	"word_medal"
}

slot2_0 = function(slot0)
	return i18n(slot1_0[slot0])
end

slot0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.nameTxt = findTF(slot0._tf, "name"):GetComponent(typeof(Text))
	slot0.tagTxt = findTF(slot0._tf, "tag"):GetComponent(typeof(Text))
	slot0.icon = findTF(slot0._tf, "icon"):GetComponent(typeof(Image))
	slot0.mark = findTF(slot0._tf, "mark")
end

slot0.MarkOrUnMark = function(slot0, slot1)
	setActive(slot0.mark, slot0.furniture.id == slot1)
end

slot0.Update = function(slot0, slot1, slot2)
	slot0.furniture = slot1
	slot0.nameTxt.text = slot1:getConfig("name")
	slot0.tagTxt.text = slot2_0(slot1:getConfig("tag"))
	slot0.icon.sprite = LoadSprite("furnitureicon/" .. slot1:getConfig("icon"))

	slot0:MarkOrUnMark(slot2)
end

slot0.Clear = function(slot0)
	slot0:MarkOrUnMark(false)
end

return slot0
