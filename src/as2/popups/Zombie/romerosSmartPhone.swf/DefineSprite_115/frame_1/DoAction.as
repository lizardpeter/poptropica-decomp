function initChars()
{
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 15783342, 12893362, "open", 229, "huntergiveup", 7, "haroldmews", "dadchar1", "bartholdi", 1, 1, "labcoat", "skullcannon");
   char3.avatar.nextFrame();
   char3.nextFrame();
   play();
}
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char3);
this.onEnterFrame = function()
{
   if(char3.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
   }
};
var videoNum = 1;
var v1_time = 7200;
var v2_time = 12400;
var v3_time = 14100;
var v4_time = 13100;
