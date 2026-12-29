{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 0,
   "revision": 9,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   34.0,
   62.0,
   1000.0,
   816.0
  ],
  "openinpresentation": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "tags": "collab-hub",
  "showrootpatcherontab": 0,
  "showontab": 0,
  "globalpatchername": "CH-OSC",
  "title": "CH-OSC",
  "autosave": 0,
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      7.0,
      10.0,
      80.0,
      22.0
     ],
     "text": "p Basic",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       0.0,
       26.0,
       1000.0,
       790.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "border": 0,
         "filename": "helpdetails.js",
         "ignoreclick": 1,
         "jsarguments": [
          "CH-OSC"
         ],
         "maxclass": "jsui",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          10.0,
          10.0,
          605.0,
          169.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "bgcolor": [
          1.0,
          0.788235,
          0.470588,
          1.0
         ],
         "fontname": "Arial Bold",
         "hint": "",
         "ignoreclick": 1,
         "legacytextcolor": 1,
         "maxclass": "textbutton",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          10.0,
          196.0,
          20.0,
          20.0
         ],
         "rounded": 60.0,
         "text": "1",
         "textcolor": [
          0.34902,
          0.34902,
          0.34902,
          1.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "comment",
         "text": "Connect. Disconnect here when you close this help.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          36.0,
          197.0,
          310.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "bpatcher",
         "name": "ch.client.maxpat",
         "bgmode": 0,
         "border": 0,
         "clickthrough": 0,
         "enablehscroll": 0,
         "enablevscroll": 0,
         "lockeddragscroll": 0,
         "lockedsize": 0,
         "offset": [
          0.0,
          0.0
         ],
         "viewvisibility": 1,
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          10.0,
          222.0,
          321.3046875,
          168.92578125
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "bgcolor": [
          1.0,
          0.788235,
          0.470588,
          1.0
         ],
         "fontname": "Arial Bold",
         "hint": "",
         "ignoreclick": 1,
         "legacytextcolor": 1,
         "maxclass": "textbutton",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          350.0,
          196.0,
          20.0,
          20.0
         ],
         "rounded": 60.0,
         "text": "2",
         "textcolor": [
          0.34902,
          0.34902,
          0.34902,
          1.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "comment",
         "text": "Turn on 'My messages as OSC', 'Incoming as OSC' and 'OSC out to CH'.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          376.0,
          197.0,
          554.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "bpatcher",
         "name": "ch.osc.maxpat",
         "bgmode": 0,
         "border": 0,
         "clickthrough": 0,
         "enablehscroll": 0,
         "enablevscroll": 0,
         "lockeddragscroll": 0,
         "lockedsize": 0,
         "offset": [
          0.0,
          0.0
         ],
         "viewvisibility": 1,
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          350.0,
          222.0,
          580.0,
          169.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-9",
         "bgcolor": [
          1.0,
          0.788235,
          0.470588,
          1.0
         ],
         "fontname": "Arial Bold",
         "hint": "",
         "ignoreclick": 1,
         "legacytextcolor": 1,
         "maxclass": "textbutton",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          20.0,
          416.0,
          20.0,
          20.0
         ],
         "rounded": 60.0,
         "text": "3",
         "textcolor": [
          0.34902,
          0.34902,
          0.34902,
          1.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "comment",
         "text": "Send a control",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          46.0,
          416.0,
          190.0,
          21.0
         ],
         "fontsize": 13.0,
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "slider",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          24.0,
          450.0,
          200.0,
          20.0
         ],
         "orientation": 1
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "number",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          24.0,
          484.0,
          50.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "message",
         "text": "push all slider1 $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          24.0,
          520.0,
          113,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "text": "s toCH-Server",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          556.0,
          96,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "comment",
         "text": "It goes to everyone else as usual, and to your OSC program as /control/slider1.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          592.0,
          220.0,
          48.0
         ],
         "linecount": 3
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "comment",
         "text": "Your OSC program gets",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          272.0,
          416.0,
          300.0,
          21.0
         ],
         "fontsize": 13.0,
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "text": "udpreceive 57121",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          276.0,
          450.0,
          115,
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
         "text": "route /control/slider1 /control/webSlider3 /event/webEvent3",
         "numinlets": 4,
         "numoutlets": 4,
         "patching_rect": [
          276.0,
          488.0,
          333,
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
         "text": "print OSC-In",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          491.0,
          450.0,
          87,
          22.0
         ],
         "outlettype": [
          ""
         ]
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          276.0,
          530.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          382.3333333333333,
          530.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "button",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          488.66666666666663,
          528.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "comment",
         "text": "slider1",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          273.0,
          554.0,
          90.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "comment",
         "text": "webSlider3",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          379.3333333333333,
          554.0,
          90.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "comment",
         "text": "webEvent3",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          485.66666666666663,
          554.0,
          90.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "comment",
         "text": "udpreceive stands in for your program. For webSlider3 and webEvent3, use those buttons on the Web Interface at https://server.collab-hub.io.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          272.0,
          592.0,
          370.0,
          48.0
         ],
         "linecount": 3
        }
       },
       {
        "box": {
         "id": "obj-29",
         "bgcolor": [
          1.0,
          0.788235,
          0.470588,
          1.0
         ],
         "fontname": "Arial Bold",
         "hint": "",
         "ignoreclick": 1,
         "legacytextcolor": 1,
         "maxclass": "textbutton",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          674.0,
          416.0,
          20.0,
          20.0
         ],
         "rounded": 60.0,
         "text": "4",
         "textcolor": [
          0.34902,
          0.34902,
          0.34902,
          1.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "comment",
         "text": "Your OSC program sends",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          700.0,
          416.0,
          220.0,
          21.0
         ],
         "fontsize": 13.0,
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "text": "udpsend 127.0.0.1 57120",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          678.0,
          556.0,
          156,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "message",
         "text": "/control/oscSlider 64",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          738.0,
          450.0,
          125,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "message",
         "text": "/1/fader1 0.5",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          708.0,
          484.0,
          83,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "message",
         "text": "/event/go",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          678.0,
          518.0,
          65,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "comment",
         "text": "Everyone else gets the controls oscSlider and 1/fader1, and the event go.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          674.0,
          592.0,
          246.0,
          34.0
         ],
         "linecount": 2
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "comment",
         "text": "Port 57121 can have only one listener on a computer. Close other patches with udpreceive 57121 while you use this help.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          666.0,
          920.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-37",
         "maxclass": "textbutton",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "",
          "",
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          10.0,
          692.0,
          120.0,
          20.0
         ],
         "text": "OSC tutorial"
        }
       },
       {
        "box": {
         "id": "obj-38",
         "maxclass": "message",
         "text": ";\rmax opendoc 06-OSC.maxtut.xml",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          145.0,
          692.0,
          215.0,
          35.0
         ],
         "linecount": 2
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "panel",
         "angle": 270.0,
         "background": 1,
         "bgcolor": [
          1.0,
          1.0,
          1.0,
          0.0
         ],
         "border": 1,
         "bordercolor": [
          0.2,
          0.2,
          0.2,
          1.0
         ],
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          406.0,
          240.0,
          250.0
         ],
         "proportion": 0.5
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "panel",
         "angle": 270.0,
         "background": 1,
         "bgcolor": [
          1.0,
          1.0,
          1.0,
          0.0
         ],
         "border": 1,
         "bordercolor": [
          0.2,
          0.2,
          0.2,
          1.0
         ],
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          262.0,
          406.0,
          390.0,
          250.0
         ],
         "proportion": 0.5
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "panel",
         "angle": 270.0,
         "background": 1,
         "bgcolor": [
          1.0,
          1.0,
          1.0,
          0.0
         ],
         "border": 1,
         "bordercolor": [
          0.2,
          0.2,
          0.2,
          1.0
         ],
         "mode": 0,
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          664.0,
          406.0,
          266.0,
          250.0
         ],
         "proportion": 0.5
        }
       }
      ],
      "lines": [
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
          "obj-12",
          0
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
          "obj-13",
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
          "obj-18",
          0
         ],
         "destination": [
          "obj-20",
          0
         ],
         "midpoints": [
          285.5,
          480.0,
          476.0,
          480.0,
          476.0,
          443.0,
          500.5,
          443.0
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
          "obj-21",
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
          "obj-22",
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
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-32",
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
          "obj-33",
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
          "obj-34",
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
          "obj-37",
          0
         ],
         "destination": [
          "obj-38",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      97.0,
      10.0,
      80.0,
      22.0
     ],
     "text": "p \"Inside Max\"",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       0.0,
       26.0,
       1000.0,
       790.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "border": 0,
         "filename": "helpname.js",
         "ignoreclick": 1,
         "jsarguments": [
          "CH-OSC"
         ],
         "maxclass": "jsui",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          10.0,
          10.0,
          232.04000854492188,
          57.599853515625
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "comment",
         "text": "Use OSC inside Max",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          78.0,
          500.0,
          21.0
         ],
         "fontsize": 13.0,
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "comment",
         "text": "The right outlet has the controls and events you receive as OSC messages. No port and no udpreceive are needed, and 'Incoming as OSC' can stay off. This module works with the CH-Client on the Basic tab.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          100.0,
          900.0,
          34.0
         ],
         "linecount": 2
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "bpatcher",
         "name": "ch.osc.maxpat",
         "bgmode": 0,
         "border": 0,
         "clickthrough": 0,
         "enablehscroll": 0,
         "enablevscroll": 0,
         "lockeddragscroll": 0,
         "lockedsize": 0,
         "offset": [
          0.0,
          0.0
         ],
         "viewvisibility": 1,
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          50.0,
          150.0,
          580.0,
          169.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "text": "route /control/webSlider3 /event/webEvent3",
         "numinlets": 3,
         "numoutlets": 3,
         "patching_rect": [
          340.0,
          380.0,
          251,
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
         "id": "obj-6",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          340.0,
          422.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "button",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          458.5,
          420.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "comment",
         "text": "webSlider3",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          337.0,
          446.0,
          90.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "comment",
         "text": "webEvent3",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          455.5,
          446.0,
          90.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "comment",
         "text": "Someone sends push all webSlider3 64. The outlet gives /control/webSlider3 64, and route passes on the 64.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          660.0,
          380.0,
          300.0,
          48.0
         ],
         "linecount": 3
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "text": "print Server",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          50.0,
          380.0,
          82,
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
         "maxclass": "comment",
         "text": "The left outlet has the same messages the usual way: webSlider3 64.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          410.0,
          250.0,
          34.0
         ],
         "linecount": 2
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "comment",
         "text": "Filter works on the right outlet: only the names you type come out.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          490.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "comment",
         "text": "With 'Plain addresses' on, controls come as /webSlider3 instead of /control/webSlider3. Events always start with /event/.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          515.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "comment",
         "text": "Your own messages do not come out here, only what other people send you.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          540.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "comment",
         "text": "To try it, connect the CH-Client on the Basic tab, then use webSlider3 and webEvent3 on the Web Interface at https://server.collab-hub.io.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          565.0,
          860.0,
          20.0
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-4",
          1
         ],
         "destination": [
          "obj-5",
          0
         ],
         "midpoints": [
          620.5,
          350.0,
          349.5,
          350.0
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
          "obj-5",
          1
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
          "obj-4",
          0
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      187.0,
      10.0,
      80.0,
      22.0
     ],
     "text": "p Settings",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       0.0,
       26.0,
       1000.0,
       790.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "border": 0,
         "filename": "helpname.js",
         "ignoreclick": 1,
         "jsarguments": [
          "CH-OSC"
         ],
         "maxclass": "jsui",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          10.0,
          10.0,
          232.04000854492188,
          57.599853515625
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "comment",
         "text": "Change the settings with messages",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          78.0,
          500.0,
          21.0
         ],
         "fontsize": 13.0,
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "comment",
         "text": "Each button on the module also has a message for the inlet. The settings last until the module closes, so send them when your patch opens to keep them. This module works with the CH-Client on the Basic tab.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          100.0,
          900.0,
          34.0
         ],
         "linecount": 2
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "bpatcher",
         "name": "ch.osc.maxpat",
         "bgmode": 0,
         "border": 0,
         "clickthrough": 0,
         "enablehscroll": 0,
         "enablevscroll": 0,
         "lockeddragscroll": 0,
         "lockedsize": 0,
         "offset": [
          0.0,
          0.0
         ],
         "viewvisibility": 1,
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          50.0,
          488.0,
          580.0,
          169.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "message",
         "text": "osc host 127.0.0.1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          142.0,
          114,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "comment",
         "text": "The computer your OSC program runs on: an IP address or a name.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          143.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "message",
         "text": "osc outPort 57121",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          172.0,
          113,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "comment",
         "text": "The port your OSC program listens on.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          173.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          14.0,
          201.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "message",
         "text": "osc incoming $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          202.0,
          103,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "comment",
         "text": "Incoming as OSC: send the controls and events you receive.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          203.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          14.0,
          231.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "message",
         "text": "osc mine $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          232.0,
          81,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "comment",
         "text": "My messages as OSC: send a copy of your own controls and events.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          233.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "message",
         "text": "osc names webSlider3 synth/*",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          262.0,
          177,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "comment",
         "text": "The names that pass the filter. synth/* is every name that starts with synth/.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          263.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          14.0,
          291.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "message",
         "text": "osc filter $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          292.0,
          77,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "comment",
         "text": "Filter: 1 passes only those names, 0 passes everything you receive.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          293.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          14.0,
          321.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "message",
         "text": "osc plain $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          322.0,
          80,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "comment",
         "text": "Plain addresses: /1/fader1 instead of /control/1/fader1.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          323.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "message",
         "text": "osc inPort 57120",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          352.0,
          106,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "comment",
         "text": "The port your OSC program sends to.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          353.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          14.0,
          381.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "message",
         "text": "osc listen $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          382.0,
          83,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "comment",
         "text": "OSC out to CH: listen for OSC and send it to the hub.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          383.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "message",
         "text": "osc target all",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          412.0,
          84,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "comment",
         "text": "Who gets those messages: all, a room or a username.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          413.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          14.0,
          441.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "message",
         "text": "osc outlet $1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          442.0,
          84,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "comment",
         "text": "The right outlet: 0 turns it off, 1 turns it on. It is on at first and has no button.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          250.0,
          443.0,
          560.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "comment",
         "text": "To keep your settings, connect a message like this one to the module's inlet:",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          668.0,
          620.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "newobj",
         "text": "loadbang",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          50.0,
          696.0,
          69,
          22.0
         ],
         "outlettype": [
          "bang"
         ]
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "message",
         "text": "osc host 192.168.1.20, osc outPort 9000, osc names go synth/*, osc filter 1, osc incoming 1",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          50.0,
          728.0,
          501,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-36",
         "maxclass": "comment",
         "text": "Anything that does not start with osc goes to the server, such as push all slider1 0.5. For two programs, use two CH-OSC modules.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          764.0,
          900.0,
          20.0
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          167.0,
          44.0,
          167.0,
          44.0,
          481.0,
          59.5,
          481.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          197.0,
          44.0,
          197.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          227.0,
          44.0,
          227.0,
          44.0,
          481.0,
          59.5,
          481.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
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
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          257.0,
          44.0,
          257.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-15",
          0
         ],
         "destination": [
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          287.0,
          44.0,
          287.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          317.0,
          44.0,
          317.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-18",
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
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          347.0,
          44.0,
          347.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-23",
          0
         ],
         "destination": [
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          377.0,
          44.0,
          377.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          407.0,
          44.0,
          407.0,
          44.0,
          481.0,
          59.5,
          481.0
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
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-28",
          0
         ],
         "destination": [
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          437.0,
          44.0,
          437.0,
          44.0,
          481.0,
          59.5,
          481.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-31",
          0
         ],
         "destination": [
          "obj-4",
          0
         ],
         "midpoints": [
          59.5,
          467.0,
          44.0,
          467.0,
          44.0,
          481.0,
          59.5,
          481.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-30",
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
          "obj-34",
          0
         ],
         "destination": [
          "obj-35",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
     "patching_rect": [
      277.0,
      10.0,
      80.0,
      22.0
     ],
     "text": "p Addresses",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       0.0,
       26.0,
       1000.0,
       790.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "border": 0,
         "filename": "helpname.js",
         "ignoreclick": 1,
         "jsarguments": [
          "CH-OSC"
         ],
         "maxclass": "jsui",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          10.0,
          10.0,
          232.04000854492188,
          57.599853515625
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "comment",
         "text": "How names and addresses match",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          78.0,
          500.0,
          21.0
         ],
         "fontsize": 13.0,
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "comment",
         "text": "From Collab-Hub to your OSC program",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          112.0,
          500.0,
          20.0
         ],
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "comment",
         "text": "control synth/filter 440",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          138.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "comment",
         "text": "/control/synth/filter 440",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          138.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "comment",
         "text": "event go",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          164.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "comment",
         "text": "/event/go",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          164.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "comment",
         "text": "control 1/fader1 0.5, with Plain addresses on",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          190.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-9",
         "maxclass": "comment",
         "text": "/1/fader1 0.5",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          190.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "comment",
         "text": "From your OSC program to Collab-Hub",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          228.0,
          500.0,
          20.0
         ],
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "comment",
         "text": "/control/synth/filter 440",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          254.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "comment",
         "text": "The control synth/filter, for the target on the module.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          254.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "comment",
         "text": "/event/go",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          280.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "comment",
         "text": "The event go, for the target on the module.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          280.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "comment",
         "text": "/1/fader1 0.5",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          306.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "comment",
         "text": "The control 1/fader1. Any address with a value is a control.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          306.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "comment",
         "text": "/go",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          332.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "comment",
         "text": "The event go. An address without a value is an event.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          332.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "comment",
         "text": "/strings/control/bow 1",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          358.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "comment",
         "text": "The control bow, for the room or person strings.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          358.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "comment",
         "text": "/chat hello",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          384.0,
          260.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "comment",
         "text": "A chat message.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          384.0,
          580.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "comment",
         "text": "Good to know",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          10.0,
          422.0,
          500.0,
          20.0
         ],
         "fontface": 1
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "comment",
         "text": "Numbers always go out as decimal ones, also 64.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          446.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "comment",
         "text": "A bundle with a time tag waits until its time, up to a minute.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          471.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "comment",
         "text": "What your OSC program sends straight back is ignored, so messages do not go round in circles.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          496.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "comment",
         "text": "'Another program uses port 57120' on the module means that something else already listens there. Choose another port, in your OSC program too.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          521.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "comment",
         "text": "SuperCollider listens on port 57120 itself. Choose another port for OSC out to CH if both run on one computer, such as 57130.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          546.0,
          860.0,
          20.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "comment",
         "text": "To reach a phone, tablet or another computer, both need to be on the same network. Type its IP address next to Send to.",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          24.0,
          571.0,
          860.0,
          20.0
         ]
        }
       }
      ],
      "lines": []
     }
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 9,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       59.0,
       81.0,
       640.0,
       480.0
      ],
      "gridsize": [
       15.0,
       15.0
      ],
      "showontab": 1,
      "boxes": [],
      "lines": []
     },
     "patching_rect": [
      400.0,
      10.0,
      34.0,
      22.0
     ],
     "text": "p ?"
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      400.0,
      50.0,
      54.0,
      22.0
     ],
     "text": "onecopy"
    }
   }
  ],
  "lines": []
 }
}