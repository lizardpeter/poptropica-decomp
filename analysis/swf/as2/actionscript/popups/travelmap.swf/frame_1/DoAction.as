function checkMembership()
{
   var _loc2_;
   var _loc3_;
   if(rootClip.desc != "Home" && rootClip.avatar.isRegistred() && !rootClip.isActiveMember())
   {
      _loc2_ = new LoadVars();
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function(success)
      {
         if(success)
         {
            if(this.status != "nologin" && this.status != "badpass" && this.status != "dberror")
            {
               rootClip.avatar.FunBrain_so.data.mem_status = this.memstatus;
            }
         }
         gDoMemCheck = true;
         nextFrame();
      };
      _loc2_.login = rootClip.avatar.loadLogin();
      _loc2_.pass_hash = rootClip.avatar.FunBrain_so.data.password;
      _loc2_.dbid = rootClip.avatar.FunBrain_so.data.dbid;
      _loc2_.sendAndLoad(rootClip.getPrefix() + "/get_mem_status.php",_loc3_,"POST");
   }
   else
   {
      gDoMemCheck = true;
      nextFrame();
   }
}
function checkForSectionChange()
{
   createEmptyMovieClip("sectionChecker",getNextHighestDepth());
   sectionChecker.onEnterFrame = function()
   {
      if(_popModel.pathArray[0] != "gameplay")
      {
         delete this.onEnterFrame;
         com.poptropica.controllers.PopController.getInstance().removeFrameworkPopup();
      }
   };
   createEmptyMovieClip("adChecker",getNextHighestDepth());
   adChecker.onEnterFrame = function()
   {
      _level0.ads_mc._ad1._visible = false;
      _level0.ads_mc._ad2._visible = false;
   };
}
stop();
if(_root.island == "Home")
{
   rootClip = _root;
   bg._alpha = 100;
}
else
{
   rootClip = com.poptropica.models.PopModelConst.gameplayMC;
   _level0.bg_mc.gotoAndStop("fullSize_lbl");
   _level0._nav_mc._x = 627;
   _level0.section._x = 105;
   _level0._nav_logout._x = 796;
   _level0.ads_mc._ad1._visible = false;
   _level0.ads_mc._ad2._visible = false;
   _X = 105;
   _Y = 140;
   var _popModel = com.poptropica.models.PopModel.getInstance();
   checkForSectionChange();
   _popModel.sectionDimensionString = "fullSize_lbl";
}
bg.onRollOver = function()
{
   pointer.gotoAndStop("arrow");
};
var gDoMemCheck = true;
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      if(gDoMemCheck)
      {
         gDoMemCheck = false;
         checkMembership();
      }
      delete onEnterFrame;
   }
};
