function initChars()
{
   titleCard.npcHolder.npc.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 3353104, "casual", "fisherman", "wwMarshal", "wwNoName", "wwInvisible", "wwNoName", "HunterGiveUp", 1, 1, 1, "wwRough");
   titleCard.npcHolder.npc.avatar.nextFrame();
   titleCard.npcHolder.npc.nextFrame();
   titleCard.descTxt.text = "Meet The Man with No name\nHe's a rough and tumble rancher from somewhere. He grew\nup doing something and we think he might even have a name\n somewhere, but for all intents and purposes, not so much.";
   titleCard._visible = true;
   char.avatar.body._visible = false;
   char.avatar.hand1._visible = false;
   char.avatar.arm1._visible = false;
   char.avatar.hand2._visible = false;
   char.avatar.arm2._visible = false;
   char.avatar.item._visible = false;
   char.avatar.pack._visible = false;
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.avatar.body._visible = false;
   char1.avatar.hand1._visible = false;
   char1.avatar.arm1._visible = false;
   char1.avatar.hand2._visible = false;
   char1.avatar.arm2._visible = false;
   char1.avatar.item._visible = false;
   char1.avatar.pack._visible = false;
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 3353104, "casual", "fisherman", "wwMarshal", "wwNoName", "wwInvisible", "wwNoName", "HunterGiveUp", 1, 1, 1, "wwRough");
   char1.avatar.nextFrame();
   nextFrame();
}
stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
this.attachMovie("TitleCard", "titleCard", 2000);
titleCard._y = -500;
titleCard._visible = false;
titleCard.start_btn._alpha = 100;
_root.makeBitmap(bd, null, bg, 1900, 500, true, 4294967295.0, 1);
this.attachMovie("controlPanel", "control", 1000);
control._alpha = 0;
control._x = 0;
control._y = -8;
char = control.npcHolder.npc;
char1 = control.npcHolder1.npc;
this.attachMovie("gameBlock", "gameBlock", 1900);
gameBlock._alpha = 0;
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      titleCard.npcHolder.npc.loadMovie("char.swf");
      char.loadMovie("char.swf");
      char1.loadMovie("char.swf");
      onEnterFrame = function()
      {
         if(titleCard.npcHolder.npc.loadingFinished && char.loadingFinished && char1.loadingFinished)
         {
            delete onEnterFrame;
            initChars();
         }
      };
   }
};
