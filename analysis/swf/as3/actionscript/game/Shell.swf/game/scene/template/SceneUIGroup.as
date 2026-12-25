package game.scene.template
{
   import engine.group.DisplayGroup;
   import engine.managers.SoundManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.systems.ui.ToolTipSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.hud.Hud;
   import game.ui.toolTips.ToolTipView;
   import game.util.PlatformUtils;
   
   public class SceneUIGroup extends DisplayGroup
   {
      
      public static const RETURN_HOME_CONFIRMATION:uint = 0;
      
      public static const OPEN_FRIENDS_CONFIRMATION:uint = 1;
      
      public static const OPEN_MAP_CONFIRMATION:uint = 2;
      
      public static const OPEN_COSTUMIZER_CONFIRMATION:uint = 3;
      
      public static const REGISTRATION_FORM_CONFIRMATION:uint = 4;
      
      public static const MEMBERSHIP_TOUR_CONFIRMATION:uint = 5;
      
      public static const HAVE_ITEM_MESSAGE:String = "You already have that item.";
      
      public static const CONFIRMATION_PREAMBLE:String = "Are you sure you want to ";
      
      public static const GO_TO_MAIN_STREET:String = "go to Main Street?";
      
      public static const REGISTRATION_FORM_MESSAGE:String = "You must save your game to make Friends on Poptropica. Save now?";
      
      public static const COSTUMIZER_NOT_READY_MESSAGE:String = "The Costumizer is unavailable at this time.";
      
      public static const UNIMPLEMENTED_FEATURE_MESSAGE:String = "Sorry, not available during the beta trial.";
      
      public static const VH_MEMBER_MESSAGE:String = "Get this item and play all of Virus Hunter Island with Membership.";
      
      public static const ALREADY_FRIENDS:String = "You are already friends with that user.";
      
      public static const LEAVING_POP:String = "Are you sure you want to leave Poptropica?";
      
      public static const CANT_FRIEND_IF_NOT_SAVED:String = "You must save your game to make Friends on Poptropica.";
      
      public static const CONNECT_TO_INTERNET:String = "You must be connected to the internet to continue.";
      
      public static const UI_EVENT:String = "uiEvent";
      
      public static const OPEN_COSTUMIZER_CONFIRMED:String = "openCostumizerConfirmed";
      
      public static const OPEN_COSTUMIZER_CANCELED:String = "openCostumizerCanceled";
      
      public static const OPEN_COSTUMIZER_SATCHEL_DISMISSED:String = "openCostumizerSatchelDismissed";
      
      public static const OPEN_COSTUMIZER_BG_DISMISSED:String = "openCostumizerBGDismissed";
      
      public static const RETURN_TO_GAME_CONFIRMED:String = "returnToMapConfirmed";
      
      public static const RETURN_TO_GAME_CANCELED:String = "returnToMapCanceled";
      
      public static const RETURN_TO_GAME_BG_DISMISSED:String = "returnToMapBGDismissed";
      
      public static const RETURN_TO_GAME_SATCHEL_DISMISSED:String = "returnToMapSatchelDismissed";
      
      public static const RETURN_HOME_CONFIRMED:String = "returnHomeConfirmed";
      
      public static const RETURN_HOME_CANCELED:String = "returnHomeCanceled";
      
      public static const RETURN_HOME_BG_DISMISSED:String = "returnHomeBGDismissed";
      
      public static const RETURN_HOME_SATCHEL_DISMISSED:String = "returnHomeSatchelDismissed";
      
      public static const GROUP_ID:String = "ui";
      
      [Inject]
      public var soundManager:SoundManager;
      
      protected var _hud:*;
      
      public var hudClass:Class = null;
      
      private var _comfirmer:ConfirmationDialogBox;
      
      private var _confirmationCode:uint;
      
      public var _labels:Dictionary;
      
      private var _cameraLayer:Sprite;
      
      public function SceneUIGroup(param1:DisplayObjectContainer, param2:Sprite = null)
      {
         super(param1);
         super.id = "ui";
         if(param2)
         {
            _cameraLayer = param2;
            _cameraLayer.mouseEnabled = false;
         }
      }
      
      public function get hud() : Hud
      {
         return _hud;
      }
      
      public function get confirmationDialogIsShowing() : Boolean
      {
         return null != _comfirmer;
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         super.groupContainer.mouseEnabled = false;
         if(_cameraLayer && PlatformUtils.isMobileOS)
         {
            setupTooltips();
         }
         if(hudClass == null)
         {
            hudClass = shellApi.islandManager.hudGroupClass;
         }
         _hud = super.addChildGroup(new hudClass(super.groupContainer));
         _hud.ready.addOnce(hudLoaded);
      }
      
      private function hudLoaded(param1:*) : void
      {
         super.loaded();
      }
      
      private function setupTooltips() : void
      {
         var _loc1_:ToolTipView = super.addChildGroup(new ToolTipView(_cameraLayer,super.shellApi.sceneManager.toolTipData)) as ToolTipView;
         _loc1_.id = "toolTipView";
         _loc1_.groupContainer.mouseEnabled = false;
         _loc1_.groupContainer.mouseChildren = false;
         _loc1_.addSystem(new ToolTipSystem(),15);
      }
      
      public function askForConfirmation(param1:String, param2:Function = null, param3:Function = null) : void
      {
         switch(param1)
         {
            case "You already have that item.":
            case "You are already friends with that user.":
            case "You must save your game to make Friends on Poptropica.":
            case "You must be connected to the internet to continue.":
               _confirmationCode = -1;
               break;
            case "Get this item and play all of Virus Hunter Island with Membership.":
               _confirmationCode = 5;
         }
         if(!confirmationDialogIsShowing)
         {
            _comfirmer = addChildGroup(new ConfirmationDialogBox(1,param1,param2,param3,true)) as ConfirmationDialogBox;
            _comfirmer.closeClicked.add(param3);
            _comfirmer.init(super.groupContainer);
         }
      }
      
      public function removeConfirm(param1:Object = null) : void
      {
         _comfirmer = null;
      }
      
      public function showLogoutStatus(param1:String) : void
      {
      }
      
      public function showMessage(param1:String, param2:Function = null) : void
      {
         var _loc3_:ConfirmationDialogBox = null;
         if(getGroupById("statusDialog"))
         {
            trace("SceneUIGroup :: prevented logout dialog pileup");
            return;
         }
         _loc3_ = super.addChildGroup(new ConfirmationDialogBox(1,param1,param2)) as ConfirmationDialogBox;
         _loc3_.id = "messageDialog";
         _loc3_.darkenBackground = true;
         _loc3_.pauseParent = true;
         if(hud)
         {
            hud.show(false);
            if(hud.isOpen)
            {
               _loc3_.darkenBackground = false;
               _loc3_.pauseParent = false;
            }
         }
         _loc3_.init(super.groupContainer);
      }
   }
}

