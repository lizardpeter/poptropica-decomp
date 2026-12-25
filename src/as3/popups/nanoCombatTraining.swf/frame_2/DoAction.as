function fnGoGame()
{
   _root.loadSceneAS3("game.scenes.virusHunter.shipDemo.ShipDemo");
}
var _popModel = com.poptropica.models.PopModel.getInstance();
var _popController = com.poptropica.controllers.PopController.getInstance(_popModel);
bg.onRollOver = function()
{
   _popController.setPointerDisplay("arrow");
};
if(_root.isActiveMember())
{
   nonmember._visible = false;
   member.btnLaunch.onRelease = function()
   {
      if(_root.globalScene)
      {
         _root.char.avatar.FunBrain_so.data.lastRoom = _root.islandMain;
      }
      else
      {
         _root.char.avatar.FunBrain_so.data.lastRoom = _root.desc;
      }
      if(!_root.char.avatar.checkItem(3334))
      {
         _root.pickedItem = 3334;
         _root.char.avatar.getItem(3334, "Store");
         delete member.btnLaunch.onRelease;
         wait = 0;
         onEnterFrame = function()
         {
            wait++;
            if(wait > 15)
            {
               delete onEnterFrame;
               fnGoGame();
            }
         };
      }
      else
      {
         fnGoGame();
      }
   };
   member.btnLaunch.onRollOver = function()
   {
      _root.useArrow();
   };
   member.btnLaunch.onRollOut = function()
   {
      _popController.setPointerDisplay("arrow");
   };
}
else
{
   member._visible = false;
   nonmember.btnTour.onRelease = function()
   {
      getURL("about/membership-tour.html", "_blank");
   };
   nonmember.btnTour.onRollOver = function()
   {
      _root.useArrow();
   };
   nonmember.btnTour.onRollOut = function()
   {
      _popController.setPointerDisplay("arrow");
   };
}
btnClose.onRelease = function()
{
   _root.closePopup();
};
btnClose.onRollOver = function()
{
   _root.useArrow();
};
btnClose.onRollOut = function()
{
   _popController.setPointerDisplay("arrow");
};
_root.popupBack._visible = true;
_root.popupBack.btnClose._visible = false;
_root.popupClose._visible = false;
