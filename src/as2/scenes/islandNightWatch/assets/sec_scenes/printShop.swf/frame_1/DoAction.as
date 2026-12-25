function triggerAlert()
{
   loader.loadClip("char.swf", npc);
   this.onEnterFrame = function()
   {
      if(npc.loadingFinished)
      {
         delete this.onEnterFrame;
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 4536617, "casual", 6, 1, "nw_burg", 1, "nw_burg", "nw_burg", 1, "nw_moneysack", 1, 1);
         npc.avatar.nextFrame();
         npc.nextFrame();
         npc._visible = true;
      }
   };
}
function npcAction()
{
   npc.action("salute");
}
npc._visible = false;
var loader = new MovieClipLoader();
clock_mc.onEnterFrame = function()
{
   curTime = new Date();
   curMinutes = curTime.getMinutes();
   curHours = curTime.getHours();
   this.minute._rotation = curMinutes * 6;
   this.hour._rotation = curHours * 30;
};
