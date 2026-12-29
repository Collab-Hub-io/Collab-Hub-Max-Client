{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 8,
			"minor": 1,
			"revision": 11,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			34.0,
			90.0,
			1400.0,
			850.0
		],
		"bglocked": 1,
		"openinpresentation": 1,
		"default_fontsize": 12.0,
		"default_fontface": 0,
		"default_fontname": "Arial",
		"gridonopen": 1,
		"gridsize": [
			15.0,
			15.0
		],
		"gridsnaponopen": 1,
		"objectsnaponopen": 1,
		"statusbarvisible": 2,
		"toolbarvisible": 1,
		"lefttoolbarpinned": 0,
		"toptoolbarpinned": 0,
		"righttoolbarpinned": 0,
		"bottomtoolbarpinned": 0,
		"toolbars_unpinned_last_save": 0,
		"tallnewobj": 0,
		"boxanimatetime": 200,
		"enablehscroll": 1,
		"enablevscroll": 1,
		"devicewidth": 0.0,
		"description": "",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"id": "obj-1",
					"maxclass": "comment",
					"text": "Settings come from the buttons here or from the inlet (osc host 192.168.1.20). Each one is kept in the coll, shown, and sent to CH-Client, where CH-OSC.js does the OSC.",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						20.0,
						10.0,
						620.0,
						33.0
					]
				}
			},
			{
				"box": {
					"id": "obj-2",
					"maxclass": "inlet",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"index": 0,
					"comment": "to server, or osc and a setting",
					"patching_rect": [
						20.0,
						60.0,
						30.0,
						30.0
					]
				}
			},
			{
				"box": {
					"id": "obj-3",
					"maxclass": "newobj",
					"text": "route osc",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [
						20.0,
						100.0,
						71.6,
						22.0
					],
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-4",
					"maxclass": "newobj",
					"text": "s toCH-Server",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						110.0,
						135.0,
						97.2,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-5",
					"maxclass": "newobj",
					"text": "r fromCH-Server",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						1150.0,
						60.0,
						110.0,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-6",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"index": 0,
					"comment": "from server",
					"patching_rect": [
						1150.0,
						100.0,
						30.0,
						30.0
					]
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "outlet",
					"numinlets": 1,
					"numoutlets": 0,
					"index": 0,
					"comment": "what you receive as OSC, such as /control/slider1 0.5",
					"patching_rect": [
						1330.0,
						190.0,
						30.0,
						30.0
					]
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "newobj",
					"text": "t l l l",
					"numinlets": 1,
					"numoutlets": 3,
					"patching_rect": [
						20.0,
						420.0,
						58.800000000000004,
						22.0
					],
					"outlettype": [
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-11",
					"maxclass": "newobj",
					"text": "prepend store",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						200.0,
						460.0,
						97.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-12",
					"maxclass": "newobj",
					"text": "coll",
					"numinlets": 1,
					"numoutlets": 4,
					"patching_rect": [
						200.0,
						500.0,
						39.6,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-13",
					"maxclass": "newobj",
					"text": "route incoming mine filter names plain host outPort listen inPort target outlet",
					"numinlets": 12,
					"numoutlets": 12,
					"patching_rect": [
						330.0,
						460.0,
						519.6,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-14",
					"maxclass": "newobj",
					"text": "prepend #0_osc",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						20.0,
						640.0,
						103.60000000000001,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-15",
					"maxclass": "newobj",
					"text": "s CH-osc",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						680.0,
						65.2,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-16",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						290.0,
						540.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-17",
					"maxclass": "newobj",
					"text": "prepend x",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						200.0,
						580.0,
						71.6,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-18",
					"maxclass": "newobj",
					"text": "r CH-oscStates",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						760.0,
						60.0,
						103.60000000000001,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-19",
					"maxclass": "newobj",
					"text": "route #0_osc ready stopped",
					"numinlets": 4,
					"numoutlets": 4,
					"patching_rect": [
						760.0,
						100.0,
						180.4,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-20",
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						20.0,
						540.0,
						65.2,
						22.0
					],
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-21",
					"maxclass": "newobj",
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						20.0,
						580.0,
						46.0,
						22.0
					],
					"outlettype": [
						"bang",
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-22",
					"maxclass": "message",
					"text": "dump",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110.0,
						540.0,
						39.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-23",
					"maxclass": "message",
					"text": "hello",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						70.0,
						610.0,
						46.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-24",
					"maxclass": "newobj",
					"text": "freebang",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						110.0,
						640.0,
						65.2,
						22.0
					],
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-25",
					"maxclass": "message",
					"text": "close",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110.0,
						680.0,
						46.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-26",
					"maxclass": "newobj",
					"text": "route outStatus inStatus lastOut lastIn osc",
					"numinlets": 6,
					"numoutlets": 6,
					"patching_rect": [
						760.0,
						140.0,
						289.2,
						22.0
					],
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-27",
					"maxclass": "message",
					"text": "set Connect CH-Client",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000.0,
						140.0,
						148.4,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-30",
					"maxclass": "comment",
					"text": "Connect CH-Client",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						760.0,
						240.0,
						276.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						121.0,
						276.0,
						19.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-31",
					"maxclass": "comment",
					"text": "Connect CH-Client",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						900.0,
						240.0,
						274.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						298.0,
						121.0,
						274.0,
						19.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-32",
					"maxclass": "comment",
					"text": " ",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						1040.0,
						240.0,
						276.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						141.0,
						276.0,
						19.0
					],
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-33",
					"maxclass": "comment",
					"text": " ",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						1180.0,
						240.0,
						274.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						298.0,
						141.0,
						274.0,
						19.0
					],
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-34",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						760.0,
						190.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-35",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						900.0,
						190.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-36",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1040.0,
						190.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-37",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1180.0,
						190.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-40",
					"bgcolor": [
						0.3,
						0.4,
						0.3,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.6,
						0.2,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"mode": 1,
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"usebgoncolor": 1,
					"texton": "Incoming as OSC",
					"fontsize": 11.0,
					"text": "Incoming as OSC",
					"hint": "Send the controls and events you receive to your OSC program. The right outlet has them without this button",
					"patching_rect": [
						20.0,
						320.0,
						112.0,
						22.0
					],
					"presentation_rect": [
						8.0,
						28.0,
						112.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-41",
					"maxclass": "message",
					"text": "incoming $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						355.0,
						84.4,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-42",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						330.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-43",
					"bgcolor": [
						0.3,
						0.4,
						0.3,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.6,
						0.2,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"mode": 1,
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"usebgoncolor": 1,
					"texton": "My messages as OSC",
					"fontsize": 11.0,
					"text": "My messages as OSC",
					"hint": "Send a copy of your own controls and events to your OSC program",
					"patching_rect": [
						160.0,
						320.0,
						130.0,
						22.0
					],
					"presentation_rect": [
						124.0,
						28.0,
						130.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-44",
					"maxclass": "message",
					"text": "mine $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						160.0,
						355.0,
						58.800000000000004,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-45",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						425.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-46",
					"bgcolor": [
						0.3,
						0.4,
						0.3,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.6,
						0.2,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"mode": 1,
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"usebgoncolor": 1,
					"texton": "Filter",
					"fontsize": 11.0,
					"text": "Filter",
					"hint": "On: only the names on the right. Off: everything you receive",
					"patching_rect": [
						300.0,
						320.0,
						50.0,
						22.0
					],
					"presentation_rect": [
						8.0,
						52.0,
						50.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-47",
					"maxclass": "message",
					"text": "filter $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300.0,
						355.0,
						71.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-48",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						520.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-49",
					"bgcolor": [
						0.3,
						0.4,
						0.3,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.6,
						0.2,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"mode": 1,
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"usebgoncolor": 1,
					"texton": "Plain addresses",
					"fontsize": 11.0,
					"text": "Plain addresses",
					"hint": "On: /filter. Off: /control/filter",
					"patching_rect": [
						440.0,
						320.0,
						112.0,
						22.0
					],
					"presentation_rect": [
						8.0,
						98.0,
						112.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-50",
					"maxclass": "message",
					"text": "plain $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						440.0,
						355.0,
						65.2,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-51",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						615.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-52",
					"bgcolor": [
						0.3,
						0.4,
						0.3,
						1.0
					],
					"bgoncolor": [
						0.0,
						0.6,
						0.2,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"mode": 1,
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"usebgoncolor": 1,
					"texton": "OSC out to CH",
					"fontsize": 11.0,
					"text": "OSC out to CH",
					"hint": "Listen for OSC and send it to the hub",
					"patching_rect": [
						580.0,
						320.0,
						112.0,
						22.0
					],
					"presentation_rect": [
						298.0,
						28.0,
						112.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-53",
					"maxclass": "message",
					"text": "listen $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580.0,
						355.0,
						71.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-54",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						710.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-60",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"minimum": 1,
					"maximum": 65535,
					"triangle": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"bgcolor": [
						0.3,
						0.31,
						0.3,
						1.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"hint": "The port your OSC program listens on",
					"presentation": 1,
					"presentation_rect": [
						206.0,
						75.0,
						50.0,
						21.0
					],
					"patching_rect": [
						720.0,
						320.0,
						50.0,
						21.0
					]
				}
			},
			{
				"box": {
					"id": "obj-61",
					"maxclass": "message",
					"text": "outPort $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						720.0,
						355.0,
						78.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-62",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						850.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-63",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"minimum": 1,
					"maximum": 65535,
					"triangle": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"bgcolor": [
						0.3,
						0.31,
						0.3,
						1.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"hint": "The port your OSC program sends to",
					"presentation": 1,
					"presentation_rect": [
						446.0,
						28.0,
						50.0,
						21.0
					],
					"patching_rect": [
						830.0,
						320.0,
						50.0,
						21.0
					]
				}
			},
			{
				"box": {
					"id": "obj-64",
					"maxclass": "message",
					"text": "inPort $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						830.0,
						355.0,
						71.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-65",
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						970.0,
						500.0,
						84.4,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-68",
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						940.0,
						180.0,
						65.2,
						22.0
					],
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-69",
					"maxclass": "message",
					"text": "set 57121",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						940.0,
						215.0,
						71.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-70",
					"maxclass": "message",
					"text": "set 57120",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1040.0,
						215.0,
						71.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-75",
					"bgcolor": [
						0.3,
						0.31,
						0.3,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"fontsize": 10.0,
					"text": "Names: click to type them",
					"hint": "The names that pass the filter",
					"patching_rect": [
						20.0,
						130.0,
						222.0,
						22.0
					],
					"presentation_rect": [
						62.0,
						52.0,
						222.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-76",
					"maxclass": "newobj",
					"text": "t b 1",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						20.0,
						160.0,
						46.0,
						22.0
					],
					"outlettype": [
						"bang",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-77",
					"maxclass": "newobj",
					"text": "dialog Names to send as OSC with spaces between them (synth/* is every name that starts with synth/):",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						20.0,
						190.0,
						660.4000000000001,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-78",
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						20.0,
						265.0,
						65.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-79",
					"maxclass": "message",
					"text": "names $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20.0,
						290.0,
						65.2,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-80",
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						330.0,
						540.0,
						65.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-81",
					"maxclass": "newobj",
					"text": "prepend text",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						330.0,
						570.0,
						90.80000000000001,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-83",
					"bgcolor": [
						0.3,
						0.31,
						0.3,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"fontsize": 10.0,
					"text": "127.0.0.1",
					"hint": "The computer your OSC program runs on",
					"patching_rect": [
						150.0,
						130.0,
						112.0,
						22.0
					],
					"presentation_rect": [
						62.0,
						75.0,
						112.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-84",
					"maxclass": "newobj",
					"text": "t b 1",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						150.0,
						160.0,
						46.0,
						22.0
					],
					"outlettype": [
						"bang",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-85",
					"maxclass": "newobj",
					"text": "dialog IP address of the computer with the OSC program (127.0.0.1 is this one):",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						150.0,
						214.0,
						519.6,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-86",
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						150.0,
						265.0,
						65.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-87",
					"maxclass": "message",
					"text": "host $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						150.0,
						290.0,
						58.800000000000004,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-88",
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						442.0,
						540.0,
						65.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-89",
					"maxclass": "newobj",
					"text": "prepend text",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						442.0,
						570.0,
						90.80000000000001,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-91",
					"bgcolor": [
						0.3,
						0.31,
						0.3,
						1.0
					],
					"fontname": "Arial",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"presentation": 1,
					"style": "velvet",
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"textoncolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"fontsize": 10.0,
					"text": "all",
					"hint": "Who gets your OSC messages",
					"patching_rect": [
						280.0,
						130.0,
						136.0,
						22.0
					],
					"presentation_rect": [
						360.0,
						52.0,
						136.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-92",
					"maxclass": "newobj",
					"text": "t b 1",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						280.0,
						160.0,
						46.0,
						22.0
					],
					"outlettype": [
						"bang",
						"int"
					]
				}
			},
			{
				"box": {
					"id": "obj-93",
					"maxclass": "newobj",
					"text": "dialog Send OSC messages to (all or a room or a username):",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						280.0,
						238.0,
						385.20000000000005,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-94",
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						280.0,
						265.0,
						65.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-95",
					"maxclass": "message",
					"text": "target $1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						280.0,
						290.0,
						71.6,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-96",
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						554.0,
						540.0,
						65.2,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-97",
					"maxclass": "newobj",
					"text": "prepend text",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						554.0,
						570.0,
						90.80000000000001,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-100",
					"maxclass": "comment",
					"text": "port",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						20.0,
						730.0,
						32.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						176.0,
						76.0,
						32.0,
						19.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-101",
					"maxclass": "comment",
					"text": "Send to",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						80.0,
						730.0,
						54.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						8.0,
						76.0,
						54.0,
						19.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-102",
					"maxclass": "comment",
					"text": "port",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						140.0,
						730.0,
						32.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						414.0,
						29.0,
						32.0,
						19.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-103",
					"maxclass": "comment",
					"text": "Send to",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						200.0,
						730.0,
						60.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						298.0,
						53.0,
						60.0,
						19.0
					],
					"textcolor": [
						1.0,
						1.0,
						1.0,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-104",
					"maxclass": "comment",
					"text": "/1/fader1 0.5 becomes the control 1/fader1",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						260.0,
						730.0,
						274.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						298.0,
						76.0,
						274.0,
						19.0
					],
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-106",
					"maxclass": "comment",
					"text": "Right outlet: incoming OSC",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						380.0,
						730.0,
						162.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						124.0,
						98.0,
						162.0,
						19.0
					],
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"id": "obj-105",
					"maxclass": "comment",
					"text": "/strings/control/bow 1 goes to the room strings",
					"numinlets": 1,
					"numoutlets": 0,
					"fontname": "Arial",
					"fontsize": 11.0,
					"patching_rect": [
						320.0,
						730.0,
						274.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						298.0,
						97.0,
						274.0,
						19.0
					],
					"textcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"style": "velvet"
				}
			},
			{
				"box": {
					"autofit": 1,
					"background": 1,
					"forceaspect": 1,
					"id": "obj-110",
					"maxclass": "fpic",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"jit_matrix"
					],
					"patching_rect": [
						20.0,
						770.0,
						85.0,
						16.0
					],
					"pic": "CH-OSC-Title.png",
					"presentation": 1,
					"presentation_rect": [
						4.0,
						4.0,
						82.0,
						16.0
					]
				}
			},
			{
				"box": {
					"id": "obj-111",
					"maxclass": "panel",
					"mode": 0,
					"angle": 270.0,
					"proportion": 0.5,
					"background": 1,
					"bgcolor": [
						0.2,
						0.2,
						0.2,
						1.0
					],
					"rounded": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"patching_rect": [
						251.0,
						770.0,
						60.0,
						40.0
					],
					"presentation_rect": [
						4.0,
						24.0,
						284.0,
						141.0
					]
				}
			},
			{
				"box": {
					"id": "obj-112",
					"maxclass": "panel",
					"mode": 0,
					"angle": 270.0,
					"proportion": 0.5,
					"background": 1,
					"bgcolor": [
						0.2,
						0.2,
						0.2,
						1.0
					],
					"rounded": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"patching_rect": [
						252.0,
						770.0,
						60.0,
						40.0
					],
					"presentation_rect": [
						294.0,
						24.0,
						282.0,
						141.0
					]
				}
			},
			{
				"box": {
					"id": "obj-113",
					"maxclass": "panel",
					"mode": 0,
					"angle": 270.0,
					"proportion": 0.5,
					"background": 1,
					"bgcolor": [
						0.6,
						0.8,
						0.6,
						1.0
					],
					"rounded": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"presentation": 1,
					"patching_rect": [
						253.0,
						770.0,
						60.0,
						40.0
					],
					"presentation_rect": [
						0.0,
						0.0,
						580.0,
						169.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-2",
						0
					],
					"destination": [
						"obj-3",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-3",
						1
					],
					"destination": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-5",
						0
					],
					"destination": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-3",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						2
					],
					"destination": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						1
					],
					"destination": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						1
					],
					"destination": [
						"obj-16",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-17",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						1
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-20",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						1
					],
					"destination": [
						"obj-22",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-22",
						0
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						0
					],
					"destination": [
						"obj-23",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-25",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						0
					],
					"destination": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						4
					],
					"destination": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-19",
						2
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						1
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						2
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-32",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						3
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-40",
						0
					],
					"destination": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						1
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						2
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-49",
						0
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						4
					],
					"destination": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-51",
						0
					],
					"destination": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						7
					],
					"destination": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-54",
						0
					],
					"destination": [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						6
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-63",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-64",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						8
					],
					"destination": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-65",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-69",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						0
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						0
					],
					"destination": [
						"obj-76",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						1
					],
					"destination": [
						"obj-77",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						0
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-77",
						0
					],
					"destination": [
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
						0
					],
					"destination": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						3
					],
					"destination": [
						"obj-80",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-80",
						0
					],
					"destination": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						0
					],
					"destination": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						0
					],
					"destination": [
						"obj-84",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						1
					],
					"destination": [
						"obj-85",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						0
					],
					"destination": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						0
					],
					"destination": [
						"obj-86",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-86",
						0
					],
					"destination": [
						"obj-87",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						5
					],
					"destination": [
						"obj-88",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						0
					],
					"destination": [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						0
					],
					"destination": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						1
					],
					"destination": [
						"obj-93",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						9
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						0
					],
					"destination": [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-97",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			}
		],
		"dependency_cache": [],
		"autosave": 0
	}
}