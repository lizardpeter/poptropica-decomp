bg.onPress = function()
{
};
close_btn.onPress = function()
{
   this.scaleTo(100, 1);
   _root.camera.scene.lostBingoGame();
};
close_btn.onRollOver = function()
{
   this.scaleTo(110, 1);
};
close_btn.onRollOut = function()
{
   this.scaleTo(100, 1);
};
