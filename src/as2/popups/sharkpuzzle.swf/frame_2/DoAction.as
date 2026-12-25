stop();
canPress = true;
btnNose.onPress = function()
{
   if(canPress)
   {
      canPress = false;
      if(!t1.pressed && t2.pressed && !t3.pressed && t4.pressed && !t5.pressed && t6.pressed && t7.pressed)
      {
         eyes.gotoAndPlay("right");
      }
      else
      {
         eyes.gotoAndPlay("wrong");
      }
   }
};
if(!_root.camera.scene.char.avatar.checkItem(16))
{
   symbols._visible = false;
}
