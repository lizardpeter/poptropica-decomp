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
         nextFrame();
      };
      _loc3_.login = _root.avatar.loadLogin();
      _loc3_.pass_hash = _root.avatar.FunBrain_so.data.password;
      _loc3_.dbid = _root.avatar.FunBrain_so.data.dbid;
      _loc3_.sendAndLoad(_root.getPrefix() + "/get_mem_status.php",_loc4_,"POST");
   }
   else
   {
      nextFrame();
   }
}
stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      checkMembership();
   }
};
