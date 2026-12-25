package game.ui.settings
{
   import ash.core.Entity;
   import com.adobe.crypto.MD5;
   import engine.components.Id;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import game.creators.ui.ButtonCreator;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.ui.popup.Popup;
   import game.util.EntityUtils;
   import game.util.TextUtils;
   
   public class AccountSettings extends Popup
   {
      
      private var lastEmailStatus:String = "expired";
      
      private var lastEmail:String = "foo.bar@gmail.com";
      
      private var testPassword:String = "asdfasdf";
      
      private var oldPass:TextField;
      
      private var newPass:TextField;
      
      private var newPassRe:TextField;
      
      private var passwordError:TextField;
      
      private var parentEmail:TextField;
      
      private var emailError:TextField;
      
      private var memberStatus:TextField;
      
      private var userName:TextField;
      
      private var renewMessage:TextField;
      
      private var renewDate:TextField;
      
      private var output:TextField;
      
      private var passConfirm:TextField;
      
      private var playerProfile:ProfileData;
      
      private var textChecks:Array = ["oldPass","newPass","newPassRe","passwordError","parentEmail","emailError","memberStatus","userName","renewMessage","renewDate","output","passConfirm"];
      
      public function AccountSettings(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         groupPrefix = "ui/settings/";
         screenAsset = "accountSettings.swf";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         playerProfile = shellApi.profileManager.active;
         var content:MovieClip = screen.content;
         refreshAll(content);
         content.tabChildren = true;
         oldPass.tabIndex = 1;
         oldPass.addEventListener("keyUp",updatePassWarning);
         newPass.tabIndex = 2;
         newPass.addEventListener("keyUp",updatePassWarning);
         newPassRe.tabIndex = 3;
         newPassRe.addEventListener("keyUp",updatePassWarning);
         (shellApi.siteProxy as IDataStore2).call(DataStoreRequest.parentalEmailStatusRequest(),checkParentEmail);
         loadCloseButton();
      }
      
      private function checkParentEmail(popResponse:PopResponse) : void
      {
         if(popResponse.succeeded)
         {
            if(popResponse.data.answer == "ok")
            {
               lastEmailStatus = popResponse.data.has_parent_email;
               lastEmail = popResponse.data.parent_email;
               parentEmail.text = lastEmail;
               emailError.text = lastEmailStatus;
            }
         }
      }
      
      private function refreshAll(container:MovieClip) : void
      {
         var disp:DisplayObject = null;
         var tf:TextField = null;
         var format:* = null;
         var i:int = 0;
         var fontStartIndex:int = 0;
         var font:String = null;
         var tfName:String = null;
         var clip:MovieClip = null;
         var prefix:String = null;
         var entity:Entity = null;
         container.gotoAndStop(0);
         for(i = 0; i < container.numChildren; )
         {
            disp = container.getChildAt(i);
            if(disp is TextField)
            {
               fontStartIndex = disp.name.indexOf("_");
               font = "";
               if(fontStartIndex >= 0)
               {
                  font = disp.name.substr(fontStartIndex + 1);
                  font = font.replace("$"," ");
               }
               tf = TextUtils.refreshText(disp as TextField,font);
               if(tf.type != "input")
               {
                  tf.autoSize = "right";
               }
               if(fontStartIndex >= 0)
               {
                  tfName = tf.name.substr(0,fontStartIndex);
                  if(textChecks.indexOf(tfName) >= 0)
                  {
                     this[tfName] = tf;
                  }
               }
            }
            else if(disp is DisplayObjectContainer)
            {
               clip = disp as MovieClip;
               refreshAll(clip);
               if(disp.name.indexOf("Btn") >= 0)
               {
                  prefix = disp.name.substr(0,disp.name.indexOf("Btn"));
                  entity = ButtonCreator.createButtonEntity(disp as DisplayObjectContainer,this,this[prefix]).add(new Id(clip.name));
               }
            }
            i++;
         }
      }
      
      private function updateEmailError(... args) : void
      {
         if(parentEmail.text == "")
         {
            emailError.text = "Please enter a Parent Email Address.";
         }
         else if(!checkEmailString(parentEmail.text))
         {
            emailError.text = "The Parent Email address is not valid.";
         }
         else
         {
            if(parentEmail.text == lastEmail)
            {
               trace("you already have this email set as your parent\'s email");
            }
            emailError.text = "";
         }
      }
      
      private function checkEmailString(email:String) : Boolean
      {
         var emailPattern_str:String = "^[^@ ]+\\@[-\\d\\w]+(\\.[-\\d\\w]+)+$";
         var flags:String = "gim";
         var email_re:RegExp = new RegExp(emailPattern_str,flags);
         return email_re.test(email);
      }
      
      private function updatePassWarning(e:KeyboardEvent = null) : void
      {
         if(e)
         {
            EntityUtils.visible(getEntityById("authorizeBtn"));
            return;
         }
         if(oldPass.text == "" || newPass.text == "")
         {
            passwordError.text = "Enter your password, please.";
         }
         else if(MD5.hash(oldPass.text) != playerProfile.pass_hash)
         {
            passwordError.text = "Current password is incorrect. " + playerProfile.password + " != " + oldPass.text;
         }
         else if(newPass.text.length < 5)
         {
            passwordError.text = "Sorry, that password is too short.";
         }
         else if(newPassRe.text == "")
         {
            passwordError.text = "Retype your password.";
         }
         else if(newPass.text != newPassRe.text)
         {
            passwordError.text = "Sorry, passwords do not match. " + newPass.text + " != " + newPassRe.text;
         }
         else if(newPass.text == oldPass.text)
         {
            passwordError.text = "Your new password matches the old one. Please choose a new password.";
         }
         else if(newPass.text.indexOf(playerProfile.login) >= 0 || newPass.text.indexOf("password") >= 0)
         {
            passwordError.text = "Your new password is too easy to guess. Please pick another.";
         }
         else
         {
            passwordError.text = "";
         }
      }
      
      private function renew(entity:Entity) : void
      {
      }
      
      private function cancel(entity:Entity) : void
      {
      }
      
      private function buy(entity:Entity) : void
      {
      }
      
      private function authorize(entity:Entity) : void
      {
         var request:DataStoreRequest = null;
         EntityUtils.visible(entity,false);
         updatePassWarning();
         if(passwordError.text == "")
         {
            request = DataStoreRequest.passwordChangeStorageRequest(playerProfile.login,oldPass.text,newPass.text);
            (shellApi.siteProxy as IDataStore2).call(request,onPasswordeReset);
         }
      }
      
      private function onPasswordeReset(popResponse:PopResponse) : void
      {
         if(!popResponse.succeeded)
         {
            if(popResponse.error)
            {
               passwordError.text = String(popResponse.error);
            }
            else
            {
               passwordError.text = "Could not connect to server. Try again soon.";
            }
         }
         else
         {
            passwordError.text = "You successfully changed your password!";
            oldPass.text = newPass.text = newPassRe.text = "";
         }
      }
      
      private function email(entity:Entity) : void
      {
         var request:DataStoreRequest = null;
         updateEmailError();
         if(emailError.text == "")
         {
            request = DataStoreRequest.parentalEmailUpdateRequest(parentEmail.text);
            (shellApi.siteProxy as IDataStore2).call(request,onParentEmailSet);
         }
      }
      
      private function onParentEmailSet(popResponse:PopResponse) : void
      {
         if(!popResponse.succeeded)
         {
            if(popResponse.error)
            {
               emailError.text = String(popResponse.error);
            }
            else
            {
               emailError.text = "Could not connect to server. Try again soon.";
            }
         }
         else
         {
            emailError.text = "You successfully set your parents email!";
         }
      }
      
      private function yes(entity:Entity) : void
      {
      }
      
      private function no(entity:Entity) : void
      {
      }
   }
}

