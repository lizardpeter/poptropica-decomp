function checkMembership()
{
   var _loc3_;
   var _loc4_;
   if(_root.avatar.isRegistred() && !_root.isActiveMember())
   {
      _loc3_ = new LoadVars();
      _loc4_ = new LoadVars();
      _loc4_.onLoad = function(success)
      {
         if(success)
         {
            if(this.status != "nologin" && this.status != "badpass" && this.status != "dberror")
            {
               _root.avatar.FunBrain_so.data.mem_status = this.memstatus;
            }
         }
         chooseFrame();
      };
      _loc3_.login = _root.avatar.loadLogin();
      _loc3_.pass_hash = _root.avatar.FunBrain_so.data.password;
      _loc3_.dbid = _root.avatar.FunBrain_so.data.dbid;
      _loc3_.sendAndLoad(_root.getPrefix() + "/get_mem_status.php",_loc4_,"POST");
   }
   else
   {
      chooseFrame();
   }
}
function chooseFrame()
{
   if(_root.isActiveMember() || testMode)
   {
      _root.camera.scene.clearNonMemberBlock();
   }
   _root.popupBack.btnClose.onRelease = _root.closePopup;
   _root.popupBack.btnClose._visible = true;
   _root.takeClick._visible = false;
   _root.closePopup();
}
gCampaignName = "CharliePromo";
gClickURL = "about/membership-tour.html?source=POP_img_RedDragon_MemberIsland-pop&medium=Display&campaign=Membership";
_root.trackCampaign(gCampaignName,"VideoImpressions","End Sneak Peek");
btnMembership.onRollOver = _root.useArrow;
btnMembership.onRelease = function()
{
   _root.trackCampaign(gCampaignName,"ClickToSponsor","End Sneak Peek");
   getURL(gClickURL,"_blank");
};
btnImage.onRollOver = _root.useArrow;
btnImage.onRelease = function()
{
   _root.trackCampaign(gCampaignName,"ClickToVideo","End Sneak Peek");
   getURL("island-tour/red-dragon-island.html", "_blank");
};
_root.popupBack.btnClose.onRelease = function()
{
   this._visible = false;
   checkMembership();
};
