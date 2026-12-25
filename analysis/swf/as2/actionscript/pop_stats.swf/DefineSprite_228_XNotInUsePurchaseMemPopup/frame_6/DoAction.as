btnNext._visible = false;
btnBack._visible = true;
txtFirstName.change = function()
{
   sendBtn._x += 5;
};
sentClip._visible = false;
sentClip.btnClose.onRelease = function()
{
   if(sentClip._currentframe < 3)
   {
      txtTheirName.text = "";
      txtTheirEmail.text = "";
   }
   sentClip._visible = false;
};
btnSend.onRelease = function()
{
   if(!popModel.avatar.isRegistred())
   {
      _parent.showMustRegister("membership");
      return undefined;
   }
   if(txtFirstName.text.length < 1 || txtTheirName.text.length < 1 || txtTheirEmail.text.length < 1)
   {
      sentClip._visible = true;
      sentClip.gotoAndStop(3);
      return undefined;
   }
   var _loc8_ = "^[^@ ]+\\@[-\\d\\w]+(\\.[-\\d\\w]+)+$";
   var _loc7_ = "gim";
   var _loc6_ = new RegExp(_loc8_,_loc7_);
   if(!_loc6_.test(txtTheirEmail.text))
   {
      sentClip._visible = true;
      sentClip.gotoAndStop(4);
      return undefined;
   }
   sentClip._visible = false;
   btnSend._visible = false;
   var _loc4_ = new LoadVars();
   var _loc5_ = new LoadVars();
   _loc5_.onLoad = function(success)
   {
      if(success)
      {
         if(this.answer == "ok")
         {
            sentClip._visible = true;
            sentClip.gotoAndStop(1);
         }
         else
         {
            sentClip._visible = true;
            sentClip.gotoAndStop(2);
            sentClip.txtError.text = this.msg;
            sentClip.btnResend.onRelease = btnSend.onRelease;
         }
      }
      else
      {
         sentClip._visible = true;
         sentClip.gotoAndStop(2);
         sentClip.txtError.text = "error sending email";
         sentClip.btnResend.onRelease = btnSend.onRelease;
      }
      btnSend._visible = true;
   };
   _loc4_.login = popModel.avatar.loadLogin();
   _loc4_.pass_hash = popModel.avatar.FunBrain_so.data.password;
   _loc4_.user_first_name = txtFirstName.text;
   _loc4_.recip_name = txtTheirName.text;
   _loc4_.recip_email = txtTheirEmail.text;
   _loc4_.request = "membership";
   _loc4_.sendAndLoad(_root.getPrefix() + "/store/email-person.php",_loc5_,"POST");
   _root.trackCampaign("","MembershipEvent","SendRequest");
};
txtFirstName.tabIndex = 1;
txtTheirName.tabIndex = 2;
txtTheirEmail.tabIndex = 3;
btnSend.tabIndex = 4;
