stop();
switch(_root.desc)
{
   case "Bank":
      bossNum = 1;
      break;
   case "Subway":
      bossNum = 2;
      break;
   case "Park":
      bossNum = 3;
      break;
   case "Sewer2":
      bossNum = 4;
      break;
   case "Junkyard":
      bossNum = 5;
      break;
   case "Skyscraper":
      bossNum = 6;
      break;
}
gotoAndStop(bossNum);
if(_root.checkBossesBeat() == 6)
{
   _root.camera.scene.char.avatar.completeEvent("beatBosses");
}
_root.camera.scene.char.avatar.FunBrain_so.data.beatBoss = bossNum;
