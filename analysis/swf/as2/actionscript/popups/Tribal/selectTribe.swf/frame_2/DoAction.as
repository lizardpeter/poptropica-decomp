function init()
{
   startText._visible = false;
   poptropolis = _root.camera.scene.sharedContent.poptropolis;
   var _loc4_ = poptropolis.getTribes();
   if(_loc4_ == null)
   {
      _root.trc("select tribe: no tribes data");
      return undefined;
   }
   var _loc3_;
   i = _loc4_.length - 1;
   while(i >= 0)
   {
      _loc3_ = this["btn" + i];
      _loc3_.onRollOver = tribeRollOver;
      _loc3_.onRollOut = tribeRollOut;
      _loc3_.onRelease = selectTribe;
      _loc3_.tribe = _loc4_[i];
      _loc3_.tribeName = _loc3_.tribe.getName();
      if(_root.FunBrain_so.data.userData.Tribe != undefined)
      {
         if(poptropolis.getTribe(_root.FunBrain_so.data.userData.Tribe) == _loc3_.tribe)
         {
            _loc3_.onRelease();
            fldTagline.text = "Choose a new tribe or click START to continue.";
         }
      }
      i--;
   }
}
function setStartButton()
{
   startText._visible = true;
   btnStart.onRollOver = _root.useArrow;
   btnStart.onRollOut = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   btnStart.onRelease = selectAndClose;
}
function selectAndClose()
{
   poptropolis.newPlayer(selTribe);
   _root.closePopup();
}
function selectTribe()
{
   tribeGlow._x = this._x;
   tribeGlow._y = this._y;
   selTribe = this.tribe;
   if(!startText._visible)
   {
      setStartButton();
   }
   var _loc3_ = !com.poptropica.models.PopModel.getInstance().isActiveMember() ? "NonMember" : "Member";
   var _loc4_ = setTribe.getName();
   com.poptropica.controllers.PopController.getInstance().track("Tribes","SelectedTribe",_loc3_,_loc4_,false,PopModelConst.island,_root.SceneName);
   fldHeader.text = "You represent the " + this.tribeName + "!";
   fldTagline.text = "Click START to continue.";
}
function tribeRollOver()
{
   labelBox.activated = true;
   _root.useArrow();
   labelBox.fldLabel.text = this.tribeName;
   labelBox.box._width = labelBox.fldLabel.textWidth + 20;
}
function tribeRollOut()
{
   labelBox.activated = false;
   _root.pointer.gotoAndStop("arrow");
}
init();
trace("[SelectTribe] init");
var poptropolis;
var selTribe;
labelBox._alpha = 0;
labelBox.activated = false;
labelBox.onEnterFrame = function()
{
   if(this.activated)
   {
      this._alpha += (100 - this._alpha) / 4;
   }
   else
   {
      this._alpha += (- this._alpha) / 4;
   }
   this._x += (_xmouse - this._x) / 4;
   this._y += (_ymouse - this._y) / 4;
};
