package game.ui.settings
{
   import ash.core.Entity;
   import com.adobe.crypto.*;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.ButtonSpec;
   import game.ui.hud.Hud;
   import game.ui.popup.Popup;
   import game.util.DisplayPositionUtils;
   import game.util.ProxyUtils;
   import game.util.SceneUtil;
   
   public class AccountSettingsPopup extends Popup
   {
      
      public static const GROUP_ID:String = "account_settings_panel";
      
      private static const STORE_EVENT:String = "StoreEvent";
      
      private static const CHANGE_PASSWORD_COMPLETED:String = "ChangePasswordCompleted";
      
      private const EMAIL_MESSAGE_TIMEOUT:Number = 1.1;
      
      private const OUTPUT_MESSAGE_TIMEOUT:Number = 4;
      
      private var _passwordText:TextField;
      
      private var _newPasswordText:TextField;
      
      private var _repeatPasswordText:TextField;
      
      private var _parentEmailText:TextField;
      
      private var _emailMessageText:TextField;
      
      private var _outputText:TextField;
      
      private var _authorizeButton:Entity;
      
      private var _emailButton:Entity;
      
      private var _cancelButton:Entity;
      
      private var _buyButton:Entity;
      
      private var _renewButton:Entity;
      
      private var _cancelConfirmYesButton:Entity;
      
      private var _cancelConfirmNoButton:Entity;
      
      private var _backButton:Entity;
      
      private var _outputPanel:MovieClip;
      
      private var _cancelPanel:MovieClip;
      
      private var _lastParentEmailSent:String;
      
      private var _savedEmailStatusMessage:String = "";
      
      private var _waitingForEmailMessage:Boolean = false;
      
      public function AccountSettingsPopup(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         this.groupPrefix = "ui/settings/";
         this.screenAsset = "accountSettings.swf";
         this.id = "account_settings_panel";
         super.init(param1);
         this.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _backButton = loadBackButton();
         this.loadCloseButton("topRight",0,0,false,this.screen);
         this.screen.x = this.shellApi.viewportWidth * 0.5 - this.screen.width * 0.5;
         this.screen.y = this.shellApi.viewportHeight * 0.5 - this.screen.height * 0.5;
         this.screen["userName"].text = this.shellApi.profileManager.active.login;
         _passwordText = this.screen["oldPassword"];
         _newPasswordText = this.screen["newPassword"];
         _repeatPasswordText = this.screen["repeatPassword"];
         _parentEmailText = this.screen["parentEmail"];
         _emailMessageText = this.screen["emailMessage"];
         _outputPanel = this.screen["output_message"];
         _outputText = _outputPanel["output"];
         _cancelPanel = this.screen["cancel_confirm"];
         _authorizeButton = ButtonCreator.createButtonEntity(this.screen["authorizeButton"],this,this.onAuthorizeClicked);
         _emailButton = ButtonCreator.createButtonEntity(this.screen["emailButton"],this,this.onEmailClicked);
         _cancelButton = ButtonCreator.createButtonEntity(this.screen["cancelButton"],this,this.onCancelClicked);
         _buyButton = ButtonCreator.createButtonEntity(this.screen["buyButton"],this,this.onBuyClicked);
         _renewButton = ButtonCreator.createButtonEntity(this.screen["renewButton"],this,this.onBuyClicked);
         _cancelConfirmYesButton = ButtonCreator.createButtonEntity(_cancelPanel["yesButton"],this,this.cancelMembership);
         _cancelConfirmNoButton = ButtonCreator.createButtonEntity(_cancelPanel["noButton"],this,this.closeCancelPanel);
         _cancelButton.get(Display).visible = false;
         _buyButton.get(Display).visible = false;
         _renewButton.get(Display).visible = false;
         _cancelPanel.visible = false;
         _outputPanel.visible = false;
         _parentEmailText.addEventListener("change",clearEmailText);
         _passwordText.addEventListener("change",clearPasswordText);
         _newPasswordText.addEventListener("change",clearPasswordText);
         _repeatPasswordText.addEventListener("change",clearPasswordText);
         checkParentEmailStatus();
         initMemberData();
      }
      
      private function loadBackButton() : Entity
      {
         var _loc1_:ButtonSpec = new ButtonSpec();
         _loc1_.position = DisplayPositionUtils.getPosition("topLeft",this.screen.width,this.screen.height,0,0);
         _loc1_.clickHandler = onBackClicked;
         _loc1_.container = this.screen;
         return ButtonCreator.loadButtonEntityFromSpec("ui/general/backButton.swf",this,_loc1_);
      }
      
      private function onBackClicked(param1:Entity) : void
      {
         this.playClick();
         this.close();
         var _loc2_:Popup = new SettingsPopup();
         var _loc3_:Hud = Hud(super.getGroupById("hud"));
         _loc2_.popupRemoved.addOnce(_loc3_.closeSettings);
         _loc3_.addChildGroup(_loc2_);
         _loc2_.init(_loc3_.groupContainer);
         _loc3_.enableHUDButtons(false,true);
      }
      
      private function onAuthorizeClicked(param1:Entity) : void
      {
         var _loc2_:URLVariables = null;
         this.playClick();
         _authorizeButton.get(Display).visible = false;
         if(_passwordText.text == "")
         {
            updatePasswordText("Enter your password, please.");
         }
         else if(_newPasswordText.text == "")
         {
            updatePasswordText("Enter your password, please.");
         }
         else if(_newPasswordText.text.length < 5)
         {
            updatePasswordText("Sorry, that password is too short.");
         }
         else if(_repeatPasswordText.text == "")
         {
            updatePasswordText("Retype your new password.");
         }
         else if(_repeatPasswordText.text != _newPasswordText.text)
         {
            updatePasswordText("Sorry, passwords do not match.");
         }
         else if(_passwordText.text == _newPasswordText.text)
         {
            updatePasswordText("Your new password matches the old one. Please choose a new password.");
         }
         else if(isHere(_newPasswordText.text,this.shellApi.profileManager.active.login) || isHere(_newPasswordText.text,"password"))
         {
            updatePasswordText("Your new password is too easy to guess – please pick another.");
         }
         else
         {
            SceneUtil.lockInput(this,true);
            _loc2_ = new URLVariables();
            _loc2_.login = this.shellApi.profileManager.active.login;
            _loc2_.pass_hash = MD5.hash(_passwordText.text.toLowerCase());
            _loc2_.pass_hash_new = MD5.hash(_newPasswordText.text.toLowerCase());
            serverRequest("/change_password.php",_loc2_,passwordChangeSuccess,passwordChangeError);
         }
      }
      
      private function onEmailClicked(param1:Entity) : void
      {
         var _loc2_:URLVariables = null;
         this.playClick();
         if(_emailButton.get(Display).alpha != 1)
         {
            return;
         }
         if(_parentEmailText.text == "")
         {
            updateEmailText("Please enter a Parent Email Address.");
            return;
         }
         if(!checkEmailString(_parentEmailText.text))
         {
            updateEmailText("The Parent Email address is not valid.");
            return;
         }
         if(_lastParentEmailSent != _parentEmailText.text)
         {
            _emailButton.get(Display).alpha = 0.4;
            _lastParentEmailSent = _parentEmailText.text;
            _loc2_ = new URLVariables();
            _loc2_.login = this.shellApi.profileManager.active.login;
            _loc2_.pass_hash = this.shellApi.profileManager.active.pass_hash;
            _loc2_.dbid = String(this.shellApi.profileManager.active.dbid);
            _loc2_.parent_email = _lastParentEmailSent;
            _loc2_.action = "insertParentEmail";
            serverRequest("/store/password_recovery.php",_loc2_,parentEmailSuccess,parentEmailError);
         }
         else
         {
            trace("parent emails match");
            if(!_waitingForEmailMessage)
            {
               _waitingForEmailMessage = true;
               _emailButton.get(Display).alpha = 0.4;
               SceneUtil.lockInput(this,true);
               _savedEmailStatusMessage = _emailMessageText.text;
               _emailMessageText.text = "";
               SceneUtil.delay(this,1.1,revealResetErrorMessage);
            }
         }
      }
      
      private function onBuyClicked(param1:Entity) : void
      {
         this.playClick();
         navigateToURL(new URLRequest("/store/buy-membership.html"),"_blank");
      }
      
      private function onCancelClicked(param1:Entity) : void
      {
         this.playClick();
         _cancelButton.get(Display).visible = false;
         _cancelPanel.visible = true;
      }
      
      private function initMemberData() : void
      {
         var _loc1_:URLVariables = new URLVariables();
         _loc1_.login = this.shellApi.profileManager.active.login;
         _loc1_.pass_hash = this.shellApi.profileManager.active.pass_hash;
         _loc1_.dbid = String(this.shellApi.profileManager.active.dbid);
         serverRequest("/get_vindicia_mem_status.php",_loc1_,memberDataSuccess,memberDataError);
      }
      
      private function memberDataSuccess(param1:Event) : void
      {
         trace("Membership data success: " + param1.currentTarget.data);
         if(this.screen == null)
         {
            return;
         }
         var _loc2_:URLVariables = new URLVariables(param1.currentTarget.data);
         var _loc4_:String = _loc2_.memstatus;
         var _loc7_:String = _loc2_.memdate;
         var _loc5_:String = _loc2_.renewdate;
         var _loc8_:TextField = this.screen["memberStatus"];
         var _loc3_:TextField = this.screen["renewMessage"];
         var _loc6_:TextField = this.screen["renewDate"];
         switch(_loc4_)
         {
            case "expired":
               _loc8_.text = "Cancelled";
               _loc3_.text = "Expired On";
               _loc6_.text = formatDate(_loc7_);
               _buyButton.get(Display).visible = true;
               break;
            case "active-renew":
               _loc8_.text = "Active";
               _loc3_.text = "Will Renew On";
               _loc6_.text = formatDate(_loc5_);
               _cancelButton.get(Display).visible = true;
               break;
            case "active-pending":
               _loc8_.text = "Active";
               _loc3_.text = "Will Renew On";
               _loc6_.text = formatDate(_loc5_);
               _outputPanel.visible = true;
               _outputText.text = "Please check back in 24 hrs to cancel";
               break;
            case "active-norenew":
               _loc8_.text = "Active";
               _loc3_.text = "Expires On";
               _loc6_.text = formatDate(_loc7_);
               _renewButton.get(Display).visible = true;
               break;
            case "notmember":
               _loc8_.text = "Nonmember";
               _loc3_.text = "";
               _loc6_.text = "";
               _buyButton.get(Display).visible = true;
               break;
            default:
               _loc8_.text = _loc4_;
         }
      }
      
      private function memberDataError(param1:IOErrorEvent) : void
      {
         trace("Membership data retrieval failure");
      }
      
      private function checkParentEmailStatus() : void
      {
         var _loc1_:URLVariables = new URLVariables();
         _loc1_.login = this.shellApi.profileManager.active.login;
         _loc1_.pass_hash = this.shellApi.profileManager.active.pass_hash;
         _loc1_.dbid = String(this.shellApi.profileManager.active.dbid);
         _loc1_.parent_email = _parentEmailText.text;
         _loc1_.action = "hasParentEmail";
         serverRequest("/store/password_recovery.php",_loc1_,parentEmailStatusSuccess,parentEmailStatusError);
      }
      
      private function parentEmailStatusSuccess(param1:Event) : void
      {
         var _loc3_:String = null;
         trace("Parent email status data: " + param1.currentTarget.data);
         if(this.screen == null)
         {
            return;
         }
         if(param1.currentTarget.data.charAt(0) == "&")
         {
            param1.currentTarget.data = param1.currentTarget.data.substr(1);
         }
         var _loc2_:URLVariables = new URLVariables(param1.currentTarget.data);
         if(_loc2_.answer == "ok")
         {
            _loc3_ = _loc2_.has_parent_email;
            if(_loc3_ == "Verified" || _loc3_ == "Expired" || _loc3_ == "Pending")
            {
               _emailMessageText.text = "Parent Email Request " + _loc2_.has_parent_email + ".";
               _parentEmailText.text = _loc2_.parent_email;
            }
         }
         else
         {
            _emailMessageText.text = "Database Error, Please try again later.";
         }
      }
      
      private function parentEmailStatusError(param1:IOErrorEvent) : void
      {
         if(this.screen)
         {
            _emailMessageText.text = "Parent email status failed";
         }
      }
      
      private function passwordChangeSuccess(param1:Event) : void
      {
         var _loc3_:SharedObject = null;
         var _loc4_:String = null;
         trace("Password change data: " + param1.currentTarget.data);
         var _loc2_:URLVariables = new URLVariables(param1.currentTarget.data);
         if(_loc2_.answer == "ok" || _loc2_.answer == "success")
         {
            this.shellApi.track("StoreEvent","ChangePasswordCompleted");
            this.shellApi.profileManager.active.pass_hash = MD5.hash(_passwordText.text.toLowerCase());
            this.shellApi.profileManager.save();
            _loc3_ = ProxyUtils.as2lso;
            _loc3_.data.password = MD5.hash(_passwordText.text.toLowerCase());
            _loc3_.flush();
            updatePasswordText("Your password successfully changed.");
         }
         else
         {
            showAuthButton();
            _loc4_ = _loc2_.answer;
            if(_loc4_ == "wrongpass" || _loc4_.charAt(0) == "w")
            {
               updatePasswordText("Sorry, your password is incorrect.");
            }
            else if(_loc4_ == "nologin" || _loc4_.charAt(0) == "n")
            {
               updatePasswordText("Enter your name, please.");
            }
            else
            {
               updatePasswordText("An error while connecting to database occurred. Try a bit later.");
            }
         }
         SceneUtil.lockInput(this,false);
      }
      
      private function passwordChangeError(param1:IOErrorEvent) : void
      {
         SceneUtil.lockInput(this,false);
         showAuthButton();
         updatePasswordText("Password change failed.");
      }
      
      private function clearPasswordText(param1:Event) : void
      {
         showAuthButton();
         updatePasswordText("");
      }
      
      private function updatePasswordText(param1:String) : void
      {
         if(this.screen)
         {
            this.screen["passwordMessage"].text = param1;
         }
      }
      
      private function parentEmailSuccess(param1:Event) : void
      {
         var _loc3_:SharedObject = null;
         trace("Parent email data: " + param1.currentTarget.data);
         undimEmailButton();
         var _loc2_:URLVariables = new URLVariables(param1.currentTarget.data);
         if(_loc2_.answer == "ok")
         {
            trace("Parent email accepted!");
            _loc3_ = ProxyUtils.as2lso;
            _loc3_.data.parentEmail = _parentEmailText.text;
            _loc3_.flush();
            checkParentEmailStatus();
         }
         else
         {
            updateEmailText("We were unable to save this email address. Please try again.");
         }
      }
      
      private function parentEmailError(param1:IOErrorEvent) : void
      {
         undimEmailButton();
         updateEmailText("Parent email request failed.");
      }
      
      private function clearEmailText(param1:Event) : void
      {
         updateEmailText("");
      }
      
      private function updateEmailText(param1:String) : void
      {
         if(this.screen)
         {
            _emailMessageText.text = param1;
         }
      }
      
      private function revealResetErrorMessage() : void
      {
         undimEmailButton();
         _waitingForEmailMessage = false;
         SceneUtil.lockInput(this,false);
         updateEmailText(_savedEmailStatusMessage);
      }
      
      private function cancelMembership(param1:Entity) : void
      {
         this.playClick();
         _cancelPanel.visible = false;
         _outputPanel.visible = true;
         var _loc3_:String = _cancelPanel["passwordConfirm"].text;
         if(_loc3_ == "")
         {
            waitHideOutputMessage("You must re-enter your password");
            return;
         }
         _outputText.text = "processing...";
         var _loc2_:URLVariables = new URLVariables();
         _loc2_.login = this.shellApi.profileManager.active.login;
         _loc2_.pass_hash = MD5.hash(_loc3_.toLowerCase());
         serverRequest("/store/cancel.php",_loc2_,cancelSuccess,cancelError);
      }
      
      private function cancelSuccess(param1:Event) : void
      {
         trace("Cancel data: " + param1.currentTarget.data);
         var _loc2_:URLVariables = new URLVariables(param1.currentTarget.data);
         if(_loc2_.message)
         {
            waitHideOutputMessage("ERROR: " + _loc2_.message);
         }
         else if(this.screen)
         {
            _outputText.text = "Your membership auto-renewal is successfully cancelled";
            _cancelButton.get(Display).visible = false;
            this.screen["memberStatus"].text = "Cancelled";
            this.screen["renewMessage"].text = "Expires On";
         }
      }
      
      private function cancelError(param1:IOErrorEvent) : void
      {
         waitHideOutputMessage("Renewal cancellation failed");
      }
      
      private function closeCancelPanel(param1:Entity) : void
      {
         this.playClick();
         _cancelPanel.visible = false;
      }
      
      private function waitHideOutputMessage(param1:String) : void
      {
         if(this.screen)
         {
            _outputText.text = param1;
            SceneUtil.delay(this,4,hideOutputMessage);
         }
      }
      
      private function hideOutputMessage() : void
      {
         if(this.screen)
         {
            _outputPanel.visible = false;
         }
      }
      
      private function serverRequest(param1:String, param2:URLVariables, param3:Function, param4:Function) : void
      {
         var _loc5_:URLRequest = new URLRequest(this.shellApi.siteProxy.secureHost + param1);
         var _loc6_:URLLoader = new URLLoader();
         _loc6_.addEventListener("complete",param3);
         _loc6_.addEventListener("ioError",param4);
         _loc5_.method = "POST";
         _loc5_.data = param2;
         _loc6_.load(_loc5_);
      }
      
      private function showAuthButton() : void
      {
         if(this.screen)
         {
            _authorizeButton.get(Display).visible = true;
         }
      }
      
      private function undimEmailButton() : void
      {
         if(this.screen)
         {
            _emailButton.get(Display).alpha = 1;
         }
      }
      
      private function isHere(param1:String, param2:String) : Boolean
      {
         param2 = getTrimmedString(param2);
         if(param1.indexOf(param2) != -1 || param1.indexOf(param2.split("").reverse().join("")) != -1)
         {
            return true;
         }
         return false;
      }
      
      private function getTrimmedString(param1:String) : String
      {
         var _loc2_:int = param1.length;
         while(param1.charCodeAt(_loc2_ - 1) > 47 && param1.charCodeAt(_loc2_ - 1) < 58 && _loc2_ > 0)
         {
            _loc2_--;
         }
         param1 = param1.substr(0,_loc2_);
         var _loc3_:int = 0;
         while(param1.charCodeAt(_loc3_) > 47 && param1.charCodeAt(_loc3_) < 58 && _loc3_ <= param1.length)
         {
            _loc3_++;
         }
         return param1.substr(_loc3_,param1.length - _loc3_);
      }
      
      private function checkEmailString(param1:String) : Boolean
      {
         var _loc2_:String = "^[^@ ]+\\@[-\\d\\w]+(\\.[-\\d\\w]+)+$";
         var _loc3_:String = "gim";
         var _loc4_:RegExp = new RegExp(_loc2_,_loc3_);
         return _loc4_.test(param1);
      }
      
      private function formatDate(param1:String) : String
      {
         var _loc4_:Array = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
         var _loc2_:Array = param1.split(" ");
         var _loc5_:Array = _loc2_[0].split("-");
         var _loc3_:String = _loc4_[parseInt(_loc5_[1]) - 1];
         _loc3_ += " " + _loc5_[2];
         return _loc3_ + (", " + _loc5_[0]);
      }
   }
}

