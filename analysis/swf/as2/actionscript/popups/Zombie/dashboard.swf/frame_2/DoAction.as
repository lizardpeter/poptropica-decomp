dashboard.lights_bt.onRollOver = dashboard.radio1_bt.onRollOver = dashboard.radio2_bt.onRollOver = dashboard.horn_bt.onRollOver = _root.useArrow;
dashboard.lights_bt.onRelease = function()
{
   dashboard.play();
};
dashboard.radio1_bt.onRelease = function()
{
   dashboard.tunner.gotoAndPlay("station1");
};
dashboard.radio2_bt.onRelease = function()
{
   dashboard.tunner.gotoAndPlay("station2");
};
if(_root.camera.scene.darkOverlay.headlight._visible)
{
   dashboard.nextFrame();
}
