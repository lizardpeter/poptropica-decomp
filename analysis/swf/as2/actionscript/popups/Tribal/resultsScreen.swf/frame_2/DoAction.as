function init()
{
   bg.onRollOver = _root.useArrow;
   fldTribes.text = fldScores.text = "";
   matchClip.stop();
   btnContinue.onRelease = doContinue;
   if(poptropolis.isPractice == true)
   {
      medals._visible = false;
      fldRanks._visible = false;
      showPractice();
   }
   else
   {
      showScores();
   }
}
function doContinue()
{
   _root.camera.scene.sharedContent.poptropolis.resultsDone();
}
function showScores()
{
   var _loc3_ = poptropolis.getRankings();
   var _loc5_ = _loc3_.length;
   var _loc6_ = poptropolis.getCurMatch();
   var _loc4_ = _loc6_.unitType;
   var _loc7_ = _loc6_.id;
   matchClip.gotoAndStop(_loc7_ + 1);
   var _loc2_;
   var _loc1_ = 0;
   while(_loc1_ < _loc5_)
   {
      _loc2_ = _loc3_[_loc1_];
      if(_loc2_.isNpc() == false)
      {
         hilite._y += _loc1_ * hilite._height;
      }
      fldTribes.text += _loc2_.getTribe().getName() + "\n";
      fldScores.text += _loc2_.getScore() + " " + _loc4_ + "\n";
      _loc1_ = _loc1_ + 1;
   }
}
function showPractice()
{
   var _loc1_ = poptropolis.getCurMatch();
   var _loc3_ = _loc1_.id;
   matchClip.gotoAndStop(_loc3_ + 1);
   var _loc2_ = poptropolis.getPlayer();
   fldTribes.text = _loc2_.getTribe().getName();
   fldScores.text += _loc2_.getScore() + " " + _loc1_.unitType;
}
var poptropolis = _root.camera.scene.sharedContent.poptropolis;
init();
