var popModel = com.poptropica.models.PopModel.getInstance();
var popController = com.poptropica.controllers.PopController.getInstance(popModel);
stop();
bg.onPress = function()
{
};
bg.useHandCursor = false;
bg.onRollOver = function()
{
   popController.setPointerDisplay("arrow");
};
btnCancel.onRollOver = _root.useArrow;
btnCancel.onRelease = function()
{
   this._parent.removeMovieClip();
};
btnGetMem.onPress = _parent.buyMemPopup;
btnNext.onPress = function()
{
   nextFrame();
};
btnBack.onPress = function()
{
   prevFrame();
};
btnTab1.onPress = function()
{
   gotoAndStop("tab1");
};
btnTab2.onPress = function()
{
   gotoAndStop("tab2");
};
btnTab3.onPress = function()
{
   gotoAndStop("tab3");
};
btnTab4.onPress = function()
{
   gotoAndStop("tab4");
};
btnTab5.onPress = function()
{
   gotoAndStop("tab5");
};
btnTab6.onPress = function()
{
   gotoAndStop("tab6");
};
