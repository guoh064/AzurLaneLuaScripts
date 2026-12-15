local slot0_0
slot0_0 = class("IslandShipAttr")
slot0_0.MANAGE_KEY = 5
slot0_0.COLLECT_KEY = 2
slot0_0.ATTRS = {
	"plant",
	"collect",
	"conserve",
	"cooking",
	"manage",
	"machinery"
}
slot0_0.ATTRS_CH = {
	i18n("island_ship_attrName_1"),
	i18n("island_ship_attrName_2"),
	i18n("island_ship_attrName_3"),
	i18n("island_ship_attrName_4"),
	i18n("island_ship_attrName_5"),
	i18n("island_ship_attrName_6")
}
slot0_0.ATTR_IMAGE = {
	{
		"SSS",
		"SS_"
	},
	{
		"SS",
		"SS_"
	},
	{
		"S",
		"S_"
	},
	{
		"A",
		"A_"
	},
	{
		"B",
		"B_"
	},
	{
		"C",
		"C_"
	},
	{
		"D",
		"D_"
	},
	{
		"E",
		"D_"
	}
}

slot0_0.ToChinese = function(slot0)
	return slot0_0.ATTRS_CH[table.indexof(slot0_0.ATTRS, slot0)]
end

slot0_0.GetAtrrName = function(slot0)
	return slot0_0.ATTRS[slot0]
end

slot0_0.Grade2Img = function(slot0)
	return slot0_0.ATTR_IMAGE[slot0]
end

return slot0_0
