function initChars()
{
   npc1.createNPC(100, 100, 0, 0, "specific", 1, "norm", 13806194, 4470824, "squint", "shark", "goatScar", 1, "wwMexBandiit", "wwPonyExpress", "wwPonyExpress", 1, "wwFrontGun", "wwMexBandit", 1);
   npc1.avatar.nextFrame();
   npc2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16703704, 15162414, "squint", "prisoner4", "MaintenanceMan", 1, "wwPrisoner", "wwCattledriver", "wwPonyExpress", 1, "wwFrontGun", "wwPrisoner", 1);
   npc2.avatar.nextFrame();
   npc3.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16703704, 0, "squint", "wwBanditGirl", "snootyLady", "wwBanditGirl", 1, "wwBanditGirl", "wwBanditGirl", 1, "wwFrontGun", "wwBanditGirl", 1);
   npc3.avatar.nextFrame();
   npc4.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16432566, 9837596, "squint", "yogosBucks", "shadowScar", "wwMustachioB", "wwMustachioB", "wwMustachioB", "wwMustachioB", 1, "wwFrontGun", "wwMustachioB", "wwMustachioB");
   npc4.avatar.nextFrame();
   npc5.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 4210493, "casual", "wwGSEvil", "wwGSEvil", "wwGSEvil", "wwMarshal", "wwGSEvil", "wwGSEvil", 1, "wwFrontGun", "wwGSEvil", 1);
   npc5.avatar.nextFrame();
   nextFrame();
   npc6.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16432566, 9837596, "squint", "yogosBucks", "shadowScar", "wwMustachioB", "wwMustachioB", "wwMustachioB", "wwMustachioB", 1, "wwFrontGun", "wwMustachioB", "wwMustachioB");
   npc6.avatar.nextFrame();
   npc6.action("frontFire");
   nextFrame();
}
stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
_root.makeBitmap(world.bgVector, null, world.bg, 2170, 480, true, 4294967295.0, 1);
this.attachMovie("TitleCard", "titleCard", 2000);
titleCard._y = -500;
titleCard._visible = false;
titleCard.start_btn._alpha = 100;
this.attachMovie("winSign", "winSign", 2001);
winSign._y = -500;
this.attachMovie("lostSign", "lostSign", 2002);
lostSign._y = -500;
this.attachMovie("gameBlock", "gameBlock", 1900);
gameBlock._alpha = 0;
var npc1 = world.npcHolder1.npc;
var npc2 = world.npcHolder2.npc;
var npc3 = world.npcHolder3.npc;
var npc4 = world.npcHolder4.npc;
var npc5 = world.npcHolder5.npc;
var npc6 = titleCard.npcHolder6.npc;
world._visible = false;
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      npc1.loadMovie("char.swf");
      npc2.loadMovie("char.swf");
      npc3.loadMovie("char.swf");
      npc4.loadMovie("char.swf");
      npc5.loadMovie("char.swf");
      npc6.loadMovie("char.swf");
      onEnterFrame = function()
      {
         if(npc1.loadingFinished && npc2.loadingFinished && npc3.loadingFinished && npc4.loadingFinished && npc5.loadingFinished && npc6.loadingFinished)
         {
            delete onEnterFrame;
            initChars();
         }
      };
   }
};
