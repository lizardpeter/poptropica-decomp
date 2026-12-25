function setScreen()
{
   screen.screenFlash.gotoAndPlay(1);
   switch(this.num)
   {
      case 1:
         screen.gotoAndStop(5);
         break;
      case 2:
         screen.gotoAndStop(3);
         break;
      case 3:
         screen.gotoAndStop(2);
         break;
      case 4:
         screen.gotoAndStop(4);
         break;
      case 5:
         screen.gotoAndStop(1);
         break;
      case 6:
         screen.gotoAndStop(6);
      default:
         return;
   }
}
i = 1;
while(i <= 6)
{
   btn = this["btn" + i];
   btn.num = i;
   btn.onRollOver = setScreen;
   btn.onRelease = function()
   {
      if(this.desc[0] == _root.desc)
      {
         _root.manualSay(_root.char,"I\'m already here.");
         _root.popupClose.btnClose.onRelease();
      }
      else
      {
         _root.camera.scene.helicopterExit.desc = this.desc;
         _root.camera.scene.helicopter.liftOff();
         _root.popupClose.btnClose.onRelease();
      }
   };
   i++;
}
btn1.desc = ["Turnpike",438,1150];
btn2.desc = ["LochCastle",1387,2027];
btn3.desc = ["HimalayaCamp",2430,2070];
btn4.desc = ["PRDustyFarm",560,815];
btn5.desc = ["MansionExterior",4087,1015];
btn6.desc = ["BigfootCave",882,516];
if(!_root.avatar.checkEvent("cryptid_findBigfoot"))
{
   btn6._visible = false;
   dashboard.bigfootText._visible = false;
}
if(!_root.avatar.checkItem(1016))
{
   btn6.desc = ["HelicopterMap",100,100];
}
