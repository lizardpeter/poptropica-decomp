if(_root.camera.scene.radioMode == "buzzer")
{
   character._visible = false;
   backgroundMC.gotoAndStop(2);
}
this.onEnterFrame = function()
{
   delete character.onRollOver;
   delete character.onPress;
};
