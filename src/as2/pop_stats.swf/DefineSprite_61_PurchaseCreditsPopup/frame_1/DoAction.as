var popModel = com.poptropica.models.PopModel.getInstance();
var popController = com.poptropica.controllers.PopController.getInstance(popModel);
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
bg.onPress = function()
{
};
bg.useHandCursor = false;
bg.onRollOver = function()
{
   popController.setPointerDisplay("arrow");
};
txtFirstName.change = function()
{
   sendBtn._x += 5;
};
btnClose.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
btnBuyCreditCard.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
btnBuyMobile.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
btnSend.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
cbMembership.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
cbCredits.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
cbMembership.gotoAndStop(2);
cbMembership.onPress = function()
{
   cbCredits.gotoAndStop(1);
   this.gotoAndStop(2);
};
cbCredits.onPress = function()
{
   cbMembership.gotoAndStop(1);
   this.gotoAndStop(2);
};
btnClose.onRelease = function()
{
   this._parent.removeMovieClip();
};
btnBuyCreditCard.onRelease = _parent.buyCreditsPopup;
btnBuyMobile.onRelease = _parent.buyMobilePopup;
btnSend.onRelease = function()
{
   if(!popModel.__get__avatar().isRegistred())
   {
      _parent.showMustRegister("credits");
      return;
   }
   if(txtFirstName.text.length < 1 || txtTheirName.text.length < 1 || txtTheirEmail.text.length < 1)
   {
      sentClip._visible = true;
      sentClip.gotoAndStop(3);
      return;
   }
   var _loc8_ = "^[^@ ]+\\@[-\\d\\w]+(\\.[-\\d\\w]+)+$";
   var _loc7_ = "gim";
   var _loc6_ = new RegExp(_loc8_, _loc7_);
   if(!_loc6_.test(txtTheirEmail.text))
   {
      sentClip._visible = true;
      sentClip.gotoAndStop(4);
      return;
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
   _loc4_.login = popModel.__get__avatar().loadLogin();
   _loc4_.pass_hash = popModel.__get__avatar().FunBrain_so.data.password;
   _loc4_.user_first_name = txtFirstName.text;
   _loc4_.recip_name = txtTheirName.text;
   _loc4_.recip_email = txtTheirEmail.text;
   _loc4_.request = cbMembership._currentframe == 2 ? "membership" : "credits";
   _loc4_.sendAndLoad(com.poptropica.models.PopModelConst.__get__prefix() + "/store/email-person.php", _loc5_, "POST");
   _root.trackCampaign("", "MembershipEvent", "SendRequest");
};
txtFirstName.tabIndex = 1;
txtTheirName.tabIndex = 2;
txtTheirEmail.tabIndex = 3;
btnSend.tabIndex = 4;
