loadX = _root.FunBrain_so.data[_root.desc + "xPos"];
loadY = _root.FunBrain_so.data[_root.desc + "yPos"];
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnTryAgain.onRollOver = btnGiveUp.onRollOver = _root.useArrow;
btnTryAgain.onRelease = function()
{
   _root.char.loadScene(_root.desc, loadX, loadY, _root.island);
};
btnGiveUp.onRelease = function()
{
   _root.char.loadScene("FortressDoorway", 2100, 550, _root.island);
};
