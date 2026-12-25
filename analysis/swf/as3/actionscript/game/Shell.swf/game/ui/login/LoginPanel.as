package game.ui.login
{
   import ash.core.Entity;
   import com.adobe.crypto.MD5;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.FocusEvent;
   import flash.geom.Rectangle;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.proxy.DataStoreRequest;
   import game.proxy.PopDataStoreRequest;
   import game.util.DataUtils;
   import game.util.DisplayAlignment;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class LoginPanel extends DisplayGroup
   {
      
      public static var GROUP_ID:String = "loginGroup";
      
      public var loggedIn:Signal = new Signal(LoginData);
      
      private var _badUsernames:Vector.<String>;
      
      private var _badLogins:Vector.<Object>;
      
      private var _display:MovieClip;
      
      private var _tween:Tween;
      
      private var _usernameEntry:MovieClip;
      
      private var _passwordEntry:MovieClip;
      
      private var _usernameEntryText:TextField;
      
      private var _passwordEntryText:TextField;
      
      private var _activeText:TextField;
      
      private var _okButton:Entity;
      
      public function LoginPanel(container:DisplayObjectContainer = null)
      {
         super(container);
         super.id = GROUP_ID;
         super.groupPrefix = "ui/login/";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         load();
         _badUsernames = new Vector.<String>();
         _badLogins = new Vector.<Object>();
      }
      
      override public function destroy() : void
      {
         _usernameEntryText.removeEventListener("focusIn",onUsernameFocusIn);
         _usernameEntryText.removeEventListener("focusOut",onUsernameFocusOut);
         _passwordEntryText.removeEventListener("focusIn",onPasswordFocusIn);
         _passwordEntryText.removeEventListener("focusOut",onPasswordFocusOut);
         this.loggedIn.removeAll();
         super.destroy();
      }
      
      override public function load() : void
      {
         this.loadFiles(["login.swf"],false,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         _display = super.getAsset("login.swf",true) as MovieClip;
         super.groupContainer.addChild(_display);
         _tween = super.getGroupEntityComponent(Tween);
         DisplayAlignment.alignToArea(_display,new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight / 2));
         _usernameEntry = _display.username;
         _usernameEntryText = _usernameEntry.entry;
         _usernameEntryText = TextUtils.refreshText(_usernameEntryText);
         _usernameEntryText.text = "Username";
         _usernameEntryText.needsSoftKeyboard = true;
         _usernameEntryText.addEventListener("focusIn",onUsernameFocusIn);
         _usernameEntryText.addEventListener("focusOut",onUsernameFocusOut);
         _passwordEntry = _display.password;
         _passwordEntryText = _passwordEntry.entry;
         _passwordEntryText = TextUtils.refreshText(_passwordEntryText);
         _passwordEntryText.text = "Password";
         _passwordEntryText.needsSoftKeyboard = true;
         _passwordEntryText.addEventListener("focusIn",onPasswordFocusIn);
         _passwordEntryText.addEventListener("focusOut",onPasswordFocusOut);
         setupButtons();
         var screenEffects:ScreenEffects = new ScreenEffects();
         var box:Sprite = screenEffects.createBox(shellApi.viewportWidth,shellApi.viewportHeight,0);
         box.alpha = 0.4;
         super.groupContainer.addChildAt(box,0);
         super.loaded();
      }
      
      private function onUsernameFocusIn(event:FocusEvent) : void
      {
         var textField:TextField = event.target as TextField;
         textField.stage.softKeyboardInputAreaOfInterest = textField.getBounds(textField.stage);
         if(textField.text.toLowerCase() == "username")
         {
            textField.text = "";
         }
      }
      
      private function onUsernameFocusOut(event:FocusEvent) : void
      {
         var textField:TextField = event.target as TextField;
         textField.stage.softKeyboardInputAreaOfInterest = null;
         if(textField.text == "")
         {
            textField.text = "username";
         }
      }
      
      private function onPasswordFocusIn(event:FocusEvent) : void
      {
         var textField:TextField = event.target as TextField;
         textField.stage.softKeyboardInputAreaOfInterest = textField.getBounds(textField.stage);
         if(textField.text.toLowerCase() == "password")
         {
            textField.text = "";
         }
      }
      
      private function onPasswordFocusOut(event:FocusEvent) : void
      {
         var textField:TextField = event.target as TextField;
         textField.stage.softKeyboardInputAreaOfInterest = null;
         if(textField.text == "")
         {
            textField.text = "Password";
         }
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,16777215);
         ButtonCreator.addLabel(_display.buttonOk,"Import Look",labelFormat,"centered");
         _okButton = ButtonCreator.createButtonEntity(_display.buttonOk,this,handleOkClicked);
         ButtonCreator.loadCloseButton(this,this.groupContainer,handleCloseClicked,"center",0,0,false,positionCloseButtonCorrectly);
      }
      
      private function positionCloseButtonCorrectly(entity:Entity) : void
      {
         var bounds:Rectangle = _display.getBounds(_display.parent);
         Display(entity.get(Display)).isStatic = false;
         var spatial:Spatial = entity.get(Spatial);
         spatial.x = bounds.right;
         spatial.y = bounds.top;
      }
      
      private function handleCloseClicked(entity:Entity) : void
      {
         remove();
      }
      
      private function handleUsernameClicked(entity:Entity) : void
      {
         switchEntry("username");
      }
      
      private function handlePasswordClicked(entity:Entity) : void
      {
         switchEntry("password");
      }
      
      private function hideOkButton(hide:Boolean = true) : void
      {
         Display(_okButton.get(Display)).visible = !hide;
      }
      
      private function handleOkClicked(entity:Entity) : void
      {
         var request:DataStoreRequest = null;
         showResult("Loading character...",false);
         var emptyUsername:Boolean = DataUtils.isNull(_usernameEntryText.text) || _usernameEntryText.text.toLowerCase() == "username";
         var emptyPassword:Boolean = DataUtils.isNull(_passwordEntryText.text) || _passwordEntryText.text.toLowerCase() == "password";
         if(emptyUsername || emptyPassword)
         {
            if(emptyUsername)
            {
               showResult("Please enter a username.");
            }
            else
            {
               showResult("Please enter a password.");
            }
         }
         else if(!checkBadUsername(_usernameEntryText.text))
         {
            if(!checkBadLogin(_usernameEntryText.text,_passwordEntryText.text))
            {
               request = PopDataStoreRequest.loginRequest();
               request.requestData = new URLVariables();
               request.requestData.login = _usernameEntryText.text;
               request.requestData.pass_hash = MD5.hash(_passwordEntryText.text.toLowerCase());
               shellApi.siteProxy.retrieve(request,onLogin);
            }
            else
            {
               showDelayedResult("Incorrect password.");
            }
         }
         else
         {
            showDelayedResult("User not found.");
         }
      }
      
      private function showDelayedResult(message:String) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(showResult,message)));
      }
      
      private function onLogin(response:PopResponse) : void
      {
         var message:String = null;
         var data:Object = null;
         var login:String = null;
         var exists:Boolean = false;
         var gender:String = null;
         var loginData:LoginData = null;
         if(super.removalPending)
         {
            return;
         }
         var loginError:Boolean = false;
         if(response.data == null || response.data.answer != "ok" || response.error || !response.data.hasOwnProperty("json"))
         {
            message = "Login Error.";
            if(response.data != null)
            {
               if(response.data.answer == "wrongpass")
               {
                  addBadLogin(_usernameEntryText.text,_passwordEntryText.text);
                  message = "Incorrect password.";
               }
               else if(response.data.answer == "nologin")
               {
                  addBadUsername(_usernameEntryText.text);
                  message = "User not found.";
               }
            }
            else if(response.status == 22)
            {
               message = "No network connection.";
            }
            loginError = true;
         }
         else
         {
            data = JSON.parse(response.data.json);
            login = String(data.login);
            exists = false;
            for each(var profile:ProfileData in shellApi.profileManager.profiles)
            {
               if(profile.login == login)
               {
                  exists = true;
                  break;
               }
            }
            if(exists)
            {
               loginError = true;
               message = "Login exists for " + data.firstname + " " + data.lastname + ".";
            }
            else
            {
               message = "Login succeeded for " + data.firstname + " " + data.lastname + ".";
               shellApi.profileManager.updateLogin(shellApi.profileManager.active.login,login);
               shellApi.profileManager.active.pass_hash = data.pass_hash;
               gender = String(data.look).split(",")[0] == "1" ? "male" : "female";
               shellApi.profileManager.active.gender = gender;
               loginData = new LoginData();
               loginData.look = data.look;
               loginData.firstName = data.firstname;
               loginData.lastName = data.lastname;
               this.loggedIn.dispatch(loginData);
            }
         }
         showResult(message,loginError);
      }
      
      private function showResult(message:String, enableOk:Boolean = true) : void
      {
         _display.result.text = message;
         hideOkButton(!enableOk);
      }
      
      private function switchEntry(type:String) : void
      {
         var clip:MovieClip = null;
         var oldClip:MovieClip = null;
         if(type == "password")
         {
            clip = _passwordEntry;
            oldClip = _usernameEntry;
            _activeText = _passwordEntryText;
         }
         else
         {
            clip = _usernameEntry;
            oldClip = _passwordEntry;
            _activeText = _usernameEntryText;
         }
         _activeText.text = "";
         clip.gotoAndStop("on");
         oldClip.gotoAndStop("off");
      }
      
      private function addBadLogin(username:String, pass:String) : void
      {
         if(!checkBadLogin(username,pass))
         {
            _badLogins.push({
               "username":username,
               "pass":pass
            });
         }
      }
      
      private function addBadUsername(username:String) : void
      {
         if(!checkBadUsername(username))
         {
            _badUsernames.push(username);
         }
      }
      
      private function checkBadLogin(username:String, pass:String) : Boolean
      {
         var n:Number = NaN;
         var nextLogin:Object = null;
         for(n = 0; n < _badLogins.length; )
         {
            nextLogin = _badLogins[n];
            if(nextLogin.username == username)
            {
               if(nextLogin.pass == pass)
               {
                  return true;
               }
            }
            n++;
         }
         return false;
      }
      
      private function checkBadUsername(username:String) : Boolean
      {
         var n:Number = NaN;
         for(n = 0; n < _badUsernames.length; )
         {
            if(_badUsernames[n] == username)
            {
               return true;
            }
            n++;
         }
         return false;
      }
   }
}

