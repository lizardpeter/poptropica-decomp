package game.scene.template.ui
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.character.Skin;
   import game.components.ui.Button;
   import game.components.ui.CardItem;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.CardItemCreator;
   import game.data.ConditionalData;
   import game.data.ParamData;
   import game.data.character.LookAspectData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.display.AssetData;
   import game.data.print.PrintAvatarPoster;
   import game.data.profile.TribeData;
   import game.data.text.TextData;
   import game.data.text.TextStyleData;
   import game.data.ui.card.CardAction;
   import game.data.ui.card.CardButtonData;
   import game.data.ui.card.CardItemData;
   import game.data.ui.card.CardRadioButtonData;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.ItemGroup;
   import game.scene.template.SceneUIGroup;
   import game.ui.card.CardView;
   import game.ui.elements.MultiStateToggleButton;
   import game.ui.hud.Hud;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.ColorUtil;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.PlatformUtils;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import game.util.TribeUtils;
   import org.osflash.signals.Signal;
   
   public class CardGroup extends Group
   {
      
      public static const GROUP_ID:String = "cardGroup";
      
      private static const CARD_BACK:String = "cardBack";
      
      private static const CARD_CONTENT:String = "cardContent";
      
      protected static const TITLE:String = "title";
      
      protected static const CCG_TITLE:String = "ccgtitle";
      
      protected static const INSTRUCTIONS:String = "instructions";
      
      protected static const TITLE_MEMBER:String = "membertitle";
      
      protected static const INSTRUCTIONS_MEMBER:String = "memberinstructions";
      
      protected static const TITLE_CAMPAIGN:String = "campaigntitle";
      
      protected static const SMALL_AD:String = "ad";
      
      protected static const SUBTITLE:String = "subtitle";
      
      protected static const AD_SUBTITLE:String = "adsubtitle";
      
      protected static const ADTITLE:String = "adtitle";
      
      protected static const LIMITED:String = "limited";
      
      protected static const COPYRIGHT:String = "copyright";
      
      public static const EVENT_TYPE:String = "eventtype";
      
      public static const EVENT_CHOICE:String = "choice";
      
      public static const EVENT_SUBCHOICE:String = "subchoice";
      
      public static const ISLAND:String = "island";
      
      public static const STORE:String = "store";
      
      public static const CUSTOM:String = "custom";
      
      public static const URL:String = "urlId";
      
      private static const CLASS_NAME:String = "className";
      
      private static const TRIGGER:String = "trigger";
      
      private static const ID:String = "id";
      
      private static const ITEM:String = "item";
      
      private static const PERMANENT:String = "permanent";
      
      private static const EVENT:String = "event";
      
      private static const SAVE:String = "save";
      
      private static const SHOW:String = "show";
      
      private static const USERFIELD:String = "userField";
      
      private static const VALUE:String = "value";
      
      private static const PATH:String = "path";
      
      private static const XPOS:String = "xpos";
      
      private static const YPOS:String = "ypos";
      
      private static const XSCALE:String = "xscale";
      
      private static const YSCALE:String = "yscale";
      
      private static const ROTATION:String = "rotation";
      
      private static const EYES_ANGLE:String = "eyesrotation";
      
      private static const EYES_STATE:String = "eyestate";
      
      private static const MOUTH_FRAME:String = "mouthframe";
      
      private static const AVATAR_POSE:String = "pose";
      
      private static const AVATAR_FRAME:String = "frame";
      
      private static const NONE:String = "none";
      
      public static const CARD_USED:String = "CardUsed";
      
      protected static const FORMAT_BUTTON:TextFormat = new TextFormat("Billy Serif",24,0);
      
      public static const CARD_BOUNDS:Rectangle = new Rectangle(-140,-200,280,400);
      
      public static const CARD_CONTENT_BOUNDS:Rectangle = new Rectangle(-120,-180,240,360);
      
      public var cardActivated:Signal;
      
      private var _cardCreator:CardItemCreator;
      
      protected var _blockParentClose:Boolean = false;
      
      private const BACKGROUND:String = "background";
      
      protected const _defaultButtonPath:String = "ui/card/card_btn.swf";
      
      private const _defaultRadioButtonPath:String = "ui/card/radio_btn.swf";
      
      public function CardGroup()
      {
         super();
         super.id = "cardGroup";
         _cardCreator = new CardItemCreator();
         cardActivated = new Signal();
      }
      
      override public function destroy() : void
      {
         _cardCreator = null;
         cardActivated.removeAll();
         cardActivated = null;
         super.destroy();
      }
      
      public function createCardView(param1:DisplayGroup) : CardView
      {
         return param1.addChildGroup(new CardView()) as CardView;
      }
      
      public function createCardViewByItem(param1:DisplayGroup, param2:DisplayObjectContainer, param3:String, param4:String, param5:CardView = null, param6:Function = null, param7:Boolean = true, param8:Boolean = true) : CardView
      {
         var _loc9_:CardItem = null;
         if(param5 == null)
         {
            param5 = createCardView(param1);
         }
         if(param8)
         {
            _loc9_ = createCardItem(param3,param4,param7,Command.create(completeCardView,param5,param6));
         }
         else
         {
            _loc9_ = createCardItem(param3,param4,param7,param6);
         }
         param5.createCardEntity(_loc9_,param2);
         return param5;
      }
      
      private function completeCardView(param1:CardItem, param2:CardView, param3:Function = null) : void
      {
         param2.loadCardContent(param3);
      }
      
      private function onCardButtonClicked(param1:Entity, param2:CardItem, param3:Vector.<CardAction>) : void
      {
         var _loc4_:CardAction = null;
         var _loc5_:int = 0;
         if(!DataUtils.validString(param2.cardData.campaignId))
         {
            trace("CardGroup :: track : event: CardUsed, choice: " + param2.cardData.type + ", subchoice: " + param2.cardData.id);
            super.shellApi.track("CardUsed",param2.cardData.type,param2.cardData.id);
         }
         _blockParentClose = false;
         if(param3)
         {
            _loc5_ = 0;
            while(_loc5_ < param3.length)
            {
               _loc4_ = param3[_loc5_];
               if(_loc4_.blockInventoryClose)
               {
                  _blockParentClose = true;
               }
               handleAction(param2,_loc4_);
               _loc5_++;
            }
         }
         param2.buttonPress.dispatch();
         cardActivated.dispatch(param3,_blockParentClose);
      }
      
      public function createCardItem(param1:String, param2:String, param3:Boolean = true, param4:Function = null) : CardItem
      {
         var _loc5_:CardItem = new CardItem();
         _loc5_.itemId = param1;
         if(param2 == "custom")
         {
            _loc5_.pathPrefix = "items/limited/" + param1;
         }
         else
         {
            _loc5_.pathPrefix = "items/" + param2 + "/" + param1;
         }
         loadCardItem(_loc5_,param3,param4);
         return _loc5_;
      }
      
      public function loadCardItem(param1:CardItem, param2:Boolean, param3:Function = null) : void
      {
         if(!param1.isLoading)
         {
            param1.isLoading = true;
            super.shellApi.loadFile(super.shellApi.dataPrefix + param1.pathPrefix + ".xml",onCardDataXmlLoaded,param1,param2,param3);
            trace("CardGroup :: loadCardItem : " + super.shellApi.dataPrefix + param1.pathPrefix + ".xml");
         }
      }
      
      public function onCardDataXmlLoaded(param1:XML, param2:CardItem, param3:Boolean, param4:Function = null) : void
      {
         var _loc5_:String = null;
         try
         {
            if(param1 == null)
            {
               _loc5_ = " CardGroup :: Card XML not found.";
               throw new Error(_loc5_);
            }
            if(param2.cardData == null)
            {
               param2.cardData = new CardItemData();
            }
            param2.cardData.parse(param1);
            onCardDataLoaded(param2,param3,param4);
         }
         catch(e:Error)
         {
            trace("Error :: CardGroup : " + e);
            if(param4 != null)
            {
               param4(param2);
            }
         }
      }
      
      protected function onCardDataLoaded(param1:CardItem, param2:Boolean, param3:Function = null) : void
      {
         trace("CardGroup :: onCardDataLoaded");
         if(param2)
         {
            loadCardBase(param1,param3);
         }
         else if(param3 != null)
         {
            param3(param1);
         }
      }
      
      private function loadCardBase(param1:CardItem, param2:Function = null) : void
      {
         if(param1)
         {
            if(param1.cardData)
            {
               param1.resetSpriteHolder();
               if(param2 != null)
               {
                  param1.loadComplete.add(Command.create(param2,param1));
               }
               if(param1.cardData.value)
               {
                  param1.value = param1.cardData.value;
               }
               determineConditionals(param1);
               checkValue(param1);
               param1.currentElement = 0;
               loadAssets(param1);
            }
         }
      }
      
      protected function cardItemLoaded(param1:CardItem) : void
      {
         param1.displayLoaded = true;
         param1.isLoading = false;
         param1.loadComplete.dispatch();
      }
      
      private function checkValue(param1:CardItem) : void
      {
         if(param1.cardData.value != null)
         {
            if(param1.cardData.value is ConditionalData)
            {
               param1.value = ConditionalData(param1.cardData.value).value;
            }
            else
            {
               param1.value = param1.cardData.value;
            }
         }
         else
         {
            param1.value = "0";
         }
      }
      
      public function updateValue(param1:CardItem, param2:*) : void
      {
         var _loc4_:CardButtonData = null;
         var _loc3_:int = 0;
         if(param1.value != param2)
         {
            param1.value = param2;
            determineConditionals(param1);
            _loc3_ = 0;
            while(_loc3_ < param1.cardData.buttonData.length)
            {
               _loc4_ = param1.cardData.buttonData[_loc3_];
               if(_loc4_.entity)
               {
                  if(_loc4_.conditional)
                  {
                     if(!checkCondition(param1.cardData,_loc4_.conditional))
                     {
                        _loc4_.entity.get(Display).visible = false;
                     }
                     else
                     {
                        _loc4_.entity.get(Display).visible = true;
                     }
                  }
               }
               _loc3_++;
            }
         }
      }
      
      public function determineConditionals(param1:CardItem) : void
      {
         var _loc2_:int = 0;
         if(param1.cardData.conditionals)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.cardData.conditionals.length)
            {
               determineConditional(param1,param1.cardData.conditionals[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      private function checkCondition(param1:CardItemData, param2:ConditionalData) : Boolean
      {
         var _loc3_:ConditionalData = null;
         var _loc4_:int = 0;
         if(param1.conditionals)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.conditionals.length)
            {
               _loc3_ = param1.conditionals[_loc4_];
               if(param2.id == _loc3_.id)
               {
                  return _loc3_.isTrue == param2.isTrue;
               }
               _loc4_++;
            }
         }
         return false;
      }
      
      private function determineConditional(param1:CardItem, param2:ConditionalData) : void
      {
         switch(param2.type)
         {
            case "hasAbility":
               determineHasAbility(param1,param2);
               break;
            case "inIsland":
               determineInIsland(param2);
               break;
            case "inScene":
               determineInScene(param2);
               break;
            case "hasPart":
               determineHasPart(param2);
               break;
            case "hasLook":
               determineHasLook(param1,param2);
               break;
            case "checkEvents":
               determineCheckEvents(param1.cardData,param2);
               break;
            case "checkTribe":
               determineCheckTribe(param1.cardData,param2);
               break;
            case "checkUserField":
               determineCheckUserField(param1.cardData,param2);
               break;
            case "checkIfMobile":
               determineIfMobile(param1.cardData,param2);
               break;
            case "checkGender":
               checkGender(param1.cardData,param2);
               break;
            case "usedItem":
               checkIfUsedItem(param1.cardData,param2);
               break;
            case "checkLanguage":
               checkLanguage(param1.cardData,param2);
         }
      }
      
      private function checkLanguage(param1:CardItemData, param2:ConditionalData) : void
      {
         var _loc3_:int = 0;
         if(param2.paramList)
         {
            _loc3_ = param2.paramList.byIndex(0);
         }
         if(_loc3_ == shellApi.profileManager.active.preferredLanguage)
         {
            param2.isTrue = true;
         }
         else
         {
            param2.isTrue = false;
         }
      }
      
      private function checkGender(param1:CardItemData, param2:ConditionalData) : void
      {
         var _loc3_:LookData = SkinUtils.getLook(this.shellApi.player,true);
         if(_loc3_ == null)
         {
            _loc3_ = new LookConverter().lookDataFromPlayerLook(super.shellApi.profileManager.active.look);
         }
         param2.value = _loc3_.getValue("gender");
      }
      
      private function checkIfUsedItem(param1:CardItemData, param2:ConditionalData) : void
      {
         param2.isTrue = shellApi.checkItemUsedUp(param2.paramList.params[0].value);
      }
      
      private function determineHasAbility(param1:CardItem, param2:ConditionalData) : void
      {
         var _loc3_:String = null;
         if(param1.cardData.specialIds)
         {
            _loc3_ = param1.value;
            if(!_loc3_)
            {
               if(param1.cardData.specialIds)
               {
                  _loc3_ = param1.cardData.specialIds[0];
               }
               else
               {
                  _loc3_ = "";
                  trace("CardGroup :: Could not find a special ability to determine has ability.");
               }
            }
            param2.isTrue = CharUtils.hasSpecialAbility(super.shellApi.player,_loc3_);
         }
      }
      
      private function determineInIsland(param1:ConditionalData) : void
      {
         var _loc3_:String = super.shellApi.island;
         var _loc2_:String = DataUtils.getString(param1.paramList.byIndex(0));
         if(_loc3_ == _loc2_)
         {
            param1.isTrue = true;
            return;
         }
         param1.isTrue = false;
      }
      
      private function determineInScene(param1:ConditionalData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Class = ClassUtils.getClassByObject(shellApi.sceneManager.currentScene);
         var _loc2_:Array = DataUtils.getArray(param1.paramList.byIndex(0));
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc4_ == ClassUtils.getClassByName(_loc2_[_loc3_]))
            {
               param1.isTrue = true;
               return;
            }
            _loc3_++;
         }
         param1.isTrue = false;
      }
      
      private function determineHasPart(param1:ConditionalData) : void
      {
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:LookData = SkinUtils.getLook(this.shellApi.player,false);
         if(_loc2_ == null)
         {
            _loc2_ = new LookConverter().lookDataFromPlayerLook(super.shellApi.profileManager.active.look);
         }
         var _loc4_:String = param1.paramList.byIndex(0);
         var _loc6_:String = _loc2_.getValue(_loc4_);
         _loc3_ = 1;
         while(_loc3_ < param1.paramList.length)
         {
            _loc5_ = DataUtils.getString(param1.paramList.byIndex(_loc3_));
            if(_loc6_ == _loc5_)
            {
               param1.isTrue = true;
               return;
            }
            _loc3_++;
         }
         param1.isTrue = false;
      }
      
      private function determineHasLook(param1:CardItem, param2:ConditionalData) : void
      {
         var _loc4_:LookData = null;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc3_:Vector.<LookData> = new Vector.<LookData>();
         if(param1.cardData.looks)
         {
            if(param1.value == "anyLook")
            {
               _loc3_ = param1.cardData.looks;
            }
            else
            {
               _loc3_.push(param1.cardData.getLook(param1.value));
            }
         }
         if(_loc3_.length != 0)
         {
            _loc4_ = SkinUtils.getLook(this.shellApi.player,true);
            if(_loc4_ == null)
            {
               _loc4_ = new LookConverter().lookDataFromPlayerLook(super.shellApi.profileManager.active.look);
            }
            _loc6_ = 0;
            for each(var _loc5_:LookData in _loc3_)
            {
               _loc7_ = true;
               for each(var _loc8_:LookAspectData in _loc5_.lookAspects)
               {
                  if(_loc4_.getValue(_loc8_.id) != _loc8_.value)
                  {
                     _loc7_ = false;
                     break;
                  }
               }
               if(_loc7_)
               {
                  _loc6_++;
               }
            }
            if(_loc3_.length == 1)
            {
               param2.isTrue = _loc7_;
            }
            else
            {
               param2.isTrue = _loc6_ != 0;
            }
         }
         else
         {
            param2.isTrue = false;
         }
      }
      
      private function determineCheckEvents(param1:CardItemData, param2:ConditionalData) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(param2.paramList)
         {
            _loc3_ = String(param2.paramList.byIndex(0));
         }
         if(super.shellApi.gameEventManager.check(_loc3_,param1.subType))
         {
            param2.isTrue = true;
            _loc4_ = param2.paramList.byId("true");
            if(DataUtils.validString(_loc4_))
            {
               param1.value = _loc4_;
            }
         }
         else
         {
            param2.isTrue = false;
            _loc4_ = param2.paramList.byId("false");
            if(DataUtils.validString(_loc4_))
            {
               param1.value = _loc4_;
            }
         }
      }
      
      private function determineCheckUserField(param1:CardItemData, param2:ConditionalData) : void
      {
         var _loc3_:String = DataUtils.useString(param2.paramList.byId("island"),super.shellApi.island);
         if(_loc3_ == "none")
         {
            _loc3_ = "";
         }
         var _loc4_:String = DataUtils.getString(param2.paramList.byId("userField"));
         var _loc5_:* = shellApi.getUserField(_loc4_,_loc3_);
         if(_loc5_ is Array)
         {
            _loc5_ = (_loc5_ as Array).length;
         }
         param2.value = _loc5_;
      }
      
      private function determineIfMobile(param1:CardItemData, param2:ConditionalData) : void
      {
         if(PlatformUtils.isMobileOS)
         {
            param2.isTrue = true;
         }
         else
         {
            param2.isTrue = false;
         }
      }
      
      private function determineCheckTribe(param1:CardItemData, param2:ConditionalData) : void
      {
         var _loc3_:TribeData = TribeUtils.getTribeOfPlayer(super.shellApi);
         if(_loc3_)
         {
            param2.value = _loc3_.id;
         }
         else
         {
            trace("Error :: CardGroup :: tribe value not found for player, being set to default");
            param2.value = TribeUtils.getTribeDataByIndex(0).id;
         }
      }
      
      protected function handleAction(param1:CardItem, param2:CardAction) : void
      {
         if(param2.conditional)
         {
            if(!checkCondition(param1.cardData,param2.conditional))
            {
               return;
            }
         }
         switch(param2.type)
         {
            case "track":
               track(param1,param2);
               break;
            case "triggerEvent":
               triggerEvent(param1,param2);
               break;
            case "removeEvent":
               removeEvent(param1,param2);
               break;
            case "openPopup":
            case "openVideoPopup":
               openPopup(param1,param2);
               break;
            case "loadScene":
               openScene(param1,param2);
               break;
            case "costumize":
               costumize(param1,param2);
               break;
            case "applyLook":
               applyLook(param1,param2);
               break;
            case "applyLookNPC":
               applyLookNPC(param1,param2);
               break;
            case "removeLook":
               removeLook(param1,param2);
               break;
            case "activatePower":
               activatePower(param1,param2);
               break;
            case "deactivatePower":
               deactivatePower(param1,param2);
               break;
            case "addGroup":
               addGroup(param1,param2);
               break;
            case "removeItem":
               removeItem(param1,param2);
               break;
            case "getItem":
               getItem(param1,param2);
               break;
            case "showItem":
               showItem(param1,param2);
               break;
            case "setUserField":
               setUserField(param1,param2);
               break;
            case "printPoster":
               printPoster(param1,param2);
               break;
            case "playSound":
               playAudio(param1,param2);
            default:
               trace("CardGroup : handleAction : action type not found: " + param2.type);
         }
      }
      
      private function removeEvent(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:String = String(param2.params.byId("event"));
         if(!DataUtils.validString(_loc3_))
         {
            _loc3_ = String(param2.params.byIndex(0));
            if(!DataUtils.validString(_loc3_))
            {
               _loc3_ = param1.value;
            }
         }
         shellApi.removeEvent(_loc3_);
      }
      
      protected function track(param1:CardItem, param2:CardAction, param3:String = null) : void
      {
         var _loc6_:String = param2.params.byId("eventtype");
         if(param3 != null)
         {
            _loc6_ = param3;
         }
         var _loc7_:String = DataUtils.useString(param2.params.byId("choice"),"");
         var _loc4_:String = DataUtils.useString(param2.params.byId("subchoice"),"");
         var _loc5_:String = param1.cardData.campaignId;
         if(_loc5_ && param1.cardData.type == "custom")
         {
            super.shellApi.adManager.track(_loc5_,_loc6_,_loc7_,_loc4_);
         }
         else
         {
            trace("CardGroup :: track : event: " + _loc6_ + ", choice: " + _loc7_ + ", subchoice: " + _loc4_ + ", campaign: " + _loc5_);
            super.shellApi.track(_loc6_,_loc7_,_loc4_,_loc5_);
         }
      }
      
      private function triggerEvent(param1:CardItem, param2:CardAction) : void
      {
         var _loc4_:String = String(param2.params.byId("event"));
         if(!DataUtils.validString(_loc4_))
         {
            _loc4_ = String(param2.params.byIndex(0));
            if(!DataUtils.validString(_loc4_))
            {
               _loc4_ = param1.value;
            }
         }
         var _loc3_:Boolean = false;
         if(param2.params.byIndex(1) != null)
         {
            _loc3_ = DataUtils.getBoolean(param2.params.byIndex(1));
         }
         super.shellApi.triggerEvent(_loc4_,_loc3_);
      }
      
      private function removeItem(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:String = String(param2.params.byId("item"));
         if(!DataUtils.validString(_loc3_))
         {
            _loc3_ = String(param2.params.byIndex(0));
         }
         super.shellApi.removeItem(_loc3_);
      }
      
      private function getItem(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:String = String(param2.params.byId("item"));
         if(!DataUtils.validString(_loc3_))
         {
            _loc3_ = String(param2.params.byIndex(0));
         }
         var _loc4_:Boolean = true;
         if(param2.params.byIndex(1) != null)
         {
            _loc4_ = DataUtils.getBoolean(param2.params.byIndex(1));
         }
         super.shellApi.getItem(_loc3_,null,_loc4_);
      }
      
      private function showItem(param1:CardItem, param2:CardAction) : void
      {
         var _loc4_:String = String(param2.params.byId("item"));
         if(!DataUtils.validString(_loc4_))
         {
            _loc4_ = String(param2.params.byIndex(0));
         }
         var _loc3_:ItemGroup = super.shellApi.currentScene.getGroupById("itemGroup") as ItemGroup;
         if(_loc3_)
         {
            _loc3_.showItem(_loc4_);
         }
         else
         {
            trace("Error :: CardGroup : showItem : ItemGroup has not been added to current scene.");
         }
      }
      
      private function costumize(param1:CardItem, param2:CardAction) : void
      {
         var _loc4_:LookData = param1.cardData.getLook(param1.value);
         var _loc3_:SceneUIGroup = super.parent.getGroupById("ui") as SceneUIGroup;
         _loc3_.hud.openCostumizer(_loc4_,true,false,null,false);
      }
      
      private function openPopup(param1:CardItem, param2:CardAction) : void
      {
         var _loc6_:Class = null;
         var _loc3_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = String(param2.params.byId("className"));
         if(DataUtils.validString(_loc8_))
         {
            _loc6_ = ClassUtils.getClassByName(_loc8_);
            if(!_loc6_)
            {
               trace("Error :: CardGroup : " + _loc8_ + " is not a valid class name.");
               _loc6_ = ClassUtils.getClassByName(param2.params.byIndex(0));
            }
         }
         else
         {
            trace("Error :: CardGroup : " + _loc8_ + " is not a valid class name.");
         }
         var _loc4_:Popup = super.shellApi.sceneManager.currentScene.addChildGroup(new _loc6_()) as Popup;
         _loc4_.setParams(param2.params);
         var _loc5_:Hud = super.getGroupById("hud") as Hud;
         if(_loc5_)
         {
            _loc5_.popupTransfer(_loc4_);
         }
         _loc4_.campaignData = param1.cardData.campaignData;
         if(_loc4_.campaignData)
         {
            _loc4_.campaignData.clickURL = param1.cardData.campaignData.clickUrls.byId("game");
            _loc3_ = String(param2.params.byId("gameID"));
            if(_loc3_)
            {
               _loc4_.campaignData.gameID = _loc3_;
            }
            _loc7_ = String(param2.params.byId("gameClass"));
            if(_loc7_)
            {
               _loc4_.campaignData.gameClass = _loc7_;
            }
         }
         _loc4_.init(super.shellApi.sceneManager.currentScene.overlayContainer);
      }
      
      private function openScene(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:Class = ClassUtils.getClassByName(param2.params.byId("className"));
         if(!_loc3_)
         {
            _loc3_ = ClassUtils.getClassByName(param2.params.byIndex(0));
         }
         super.shellApi.loadScene(_loc3_);
         _blockParentClose = true;
      }
      
      private function addGroup(param1:CardItem, param2:CardAction) : void
      {
         var _loc4_:Class = null;
         var _loc5_:Group = null;
         var _loc3_:ParamData = param2.params.getParamId("className");
         if(!_loc3_)
         {
            _loc3_ = param2.params.getParamByIndex(0);
         }
         if(_loc3_)
         {
            _loc4_ = ClassUtils.getClassByName(_loc3_.value);
            _loc5_ = super.parent.parent.addChildGroup(new _loc4_());
            if(_loc5_["init"])
            {
               param2.params.removeParam(_loc3_);
               (_loc5_["init"] as Function).apply(null,param2.params.convertToArray());
            }
         }
      }
      
      private function applyLook(param1:CardItem, param2:CardAction) : void
      {
         var _loc5_:String = null;
         var _loc7_:LookData = null;
         var _loc4_:LookConverter = null;
         var _loc6_:LookData = null;
         var _loc3_:Boolean = true;
         if(param2.params)
         {
            if(param2.params.length > 0)
            {
               _loc3_ = DataUtils.getBoolean(param2.params.byId("perm"));
               _loc5_ = getParamValue("useLook",param1.cardData,param2);
            }
         }
         _loc7_ = _loc5_ ? param1.cardData.getLook(_loc5_) : param1.cardData.getLook(param1.value);
         if(_loc7_ == null)
         {
            _loc7_ = param1.cardData.getLook();
         }
         if(this.shellApi.player.has(Skin))
         {
            SkinUtils.applyLook(super.shellApi.player,_loc7_,_loc3_);
            if(_loc3_)
            {
               super.shellApi.saveLook();
            }
         }
         else
         {
            _loc4_ = new LookConverter();
            _loc6_ = _loc4_.lookDataFromPlayerLook(super.shellApi.profileManager.active.look);
            _loc6_.merge(_loc7_);
            super.shellApi.profileManager.active.look = _loc4_.playerLookFromLookData(_loc6_);
            if(_loc3_)
            {
               super.shellApi.saveLook(_loc6_);
            }
         }
      }
      
      private function applyLookNPC(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:NpcNode = null;
         var _loc4_:LookData = param1.cardData.getLook(String(param1.value));
         var _loc5_:NodeList = super.systemManager.getNodeList(NpcNode);
         _loc3_ = _loc5_.head;
         while(_loc3_)
         {
            SkinUtils.applyLook(_loc3_.entity,_loc4_);
            _loc3_ = _loc3_.next;
         }
      }
      
      private function removeLook(param1:CardItem, param2:CardAction) : void
      {
         var _loc4_:String = null;
         var _loc5_:LookData = null;
         var _loc3_:Boolean = true;
         if(param2.params)
         {
            if(param2.params.length > 0)
            {
               _loc3_ = DataUtils.getBoolean(param2.params.byIndex(0));
               _loc4_ = getParamValue("useLook",param1.cardData,param2);
            }
         }
         _loc5_ = _loc4_ ? param1.cardData.getLook(_loc4_) : param1.cardData.getLook(param1.value);
         if(_loc5_ == null)
         {
            _loc5_ = param1.cardData.getLook();
         }
         if(this.shellApi.player.has(Skin))
         {
            SkinUtils.removeLook(super.shellApi.player,_loc5_,_loc3_);
            if(_loc3_)
            {
               super.shellApi.saveLook();
            }
         }
      }
      
      private function activatePower(param1:CardItem, param2:CardAction) : void
      {
         var _loc4_:String = null;
         var _loc3_:Boolean = false;
         if(param2.params)
         {
            _loc4_ = DataUtils.getString(param2.params.byId("id"));
            _loc3_ = DataUtils.getBoolean(param2.params.byId("trigger"));
         }
         if(DataUtils.isValidStringOrNumber(param1.value) && param1.value != "0")
         {
            shellApi.specialAbilityManager.addSpecialAbilityById(shellApi.player,param1.value,_loc3_);
         }
         else
         {
            if(!_loc4_)
            {
               _loc4_ = param1.cardData.specialIds[0];
            }
            shellApi.specialAbilityManager.addSpecialAbilityById(shellApi.player,_loc4_,_loc3_);
         }
      }
      
      private function deactivatePower(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:String = null;
         if(param2.params)
         {
            _loc3_ = String(param2.params.getParamId("id"));
         }
         if(!_loc3_)
         {
            _loc3_ = param1.value;
            if(!_loc3_ || _loc3_ == "0")
            {
               if(!param1.cardData.specialIds)
               {
                  trace("CardGroup :: deactivatePower : Couldn\'t find a special ability id to deactivate.");
                  return;
               }
               _loc3_ = param1.cardData.specialIds[0];
            }
         }
         super.shellApi.specialAbilityManager.removeSpecialAbility(super.shellApi.player,_loc3_);
      }
      
      private function setUserField(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:String = DataUtils.useString(param2.params.byId("island"),super.shellApi.island);
         var _loc4_:String = DataUtils.getString(param2.params.byId("userField"));
         var _loc5_:String = DataUtils.getString(param2.params.byId("value"));
         if(DataUtils.validString(_loc4_) && DataUtils.validString(_loc5_))
         {
            shellApi.setUserField(_loc4_,_loc5_,_loc3_,true);
         }
      }
      
      private function printPoster(param1:CardItem, param2:CardAction) : void
      {
         var _loc9_:String = DataUtils.getString(param2.params.byId("path"));
         var _loc7_:Number = DataUtils.getNumber(param2.params.byId("xpos"));
         var _loc3_:Number = DataUtils.getNumber(param2.params.byId("ypos"));
         var _loc12_:Number = DataUtils.getNumber(param2.params.byId("xscale"));
         var _loc8_:Number = DataUtils.getNumber(param2.params.byId("yscale"));
         var _loc5_:Number = DataUtils.getNumber(param2.params.byId("rotation"));
         var _loc4_:String = DataUtils.getString(param2.params.byId("pose"));
         var _loc13_:uint = DataUtils.getUint(param2.params.byId("frame"));
         var _loc6_:String = DataUtils.getString(param2.params.byId("eyestate"));
         var _loc11_:Number = DataUtils.getNumber(param2.params.byId("eyesrotation"));
         var _loc10_:String = DataUtils.getString(param2.params.byId("mouthframe"));
         new PrintAvatarPoster(super.shellApi,_loc9_,_loc7_,_loc3_,_loc12_,_loc8_,_loc5_,_loc4_,_loc13_,_loc6_,_loc11_,_loc10_);
      }
      
      private function playAudio(param1:CardItem, param2:CardAction) : void
      {
         var _loc3_:String = DataUtils.getString(param2.params.byId("urlId"));
         AudioUtils.play(this.shellApi.currentScene,_loc3_);
      }
      
      private function loadAssets(param1:CardItem) : void
      {
         var _loc3_:AssetData = null;
         var _loc2_:String = null;
         if(param1.currentElement < param1.cardData.assetsData.length)
         {
            _loc3_ = param1.cardData.assetsData[param1.currentElement];
            if(_loc3_.conditional)
            {
               if(!checkCondition(param1.cardData,_loc3_.conditional))
               {
                  param1.currentElement++;
                  loadAssets(param1);
                  return;
               }
            }
            _loc2_ = _loc3_.assetPath;
            if(DataUtils.validString(_loc2_))
            {
               super.shellApi.loadFile(shellApi.assetPrefix + _loc2_,assetLoaded,param1,_loc3_);
            }
            else if(_loc3_.id == "cardContent")
            {
               super.shellApi.loadFile(shellApi.assetPrefix + param1.pathPrefix + ".swf",assetLoaded,param1,_loc3_);
            }
            else if(_loc3_.id == "cardBack")
            {
               super.shellApi.loadFile(shellApi.assetPrefix + param1.pathPrefix.replace(param1.itemId,"background") + ".swf",assetLoaded,param1,_loc3_);
            }
         }
         else
         {
            createText(param1);
         }
      }
      
      private function assetLoaded(param1:DisplayObjectContainer, param2:CardItem, param3:AssetData) : void
      {
         if(param3.effectData)
         {
            if(param3.effectData.filters.length > 0)
            {
               param1.filters = param3.effectData.filters;
            }
         }
         if(param3.id == "cardBack")
         {
            param2.bounds = DisplayUtils.getBounds(param1,"center");
            param1.x = -param2.bounds.width / 2;
            param1.y = -param2.bounds.height / 2;
         }
         param2.bitmapHolder.addChild(param1);
         param2.currentElement++;
         loadAssets(param2);
      }
      
      public function createText(param1:CardItem) : void
      {
         var _loc2_:TextData = null;
         var _loc3_:TextField = null;
         var _loc8_:* = null;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc6_:TextStyleData = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         for(; _loc7_ < param1.cardData.textData.length; _loc7_++)
         {
            _loc2_ = param1.cardData.textData[_loc7_];
            if(_loc2_.conditional)
            {
               if(!checkCondition(param1.cardData,_loc2_.conditional))
               {
                  continue;
               }
            }
            if(!_loc2_.id)
            {
               _loc2_.id = _loc7_ == 0 ? "title" : "instructions";
            }
            _loc5_ = DataUtils.validString(_loc2_.styleFamily) ? _loc2_.styleFamily : "card";
            _loc4_ = DataUtils.validString(_loc2_.styleId) ? _loc2_.styleId : _loc2_.id;
            _loc6_ = super.shellApi.textManager.getStyleData(_loc5_,_loc4_);
            _loc3_ = new TextField();
            _loc3_.embedFonts = true;
            _loc3_.wordWrap = true;
            _loc3_.antiAliasType = "normal";
            _loc3_.text = _loc2_.value;
            _loc3_.mouseEnabled = false;
            if(_loc2_.effectData != null)
            {
               _loc3_.filters = _loc2_.effectData.filters;
            }
            _loc3_.width = !isNaN(_loc2_.width) ? _loc2_.width : param1.bounds.width * 0.9;
            _loc3_.height = !isNaN(_loc2_.height) ? _loc2_.height : param1.bounds.height * 0.2;
            param1.bitmapHolder.addChild(_loc3_);
            _loc3_.x = !isNaN(_loc2_.xPos) ? _loc2_.xPos : -_loc3_.width / 2;
            if(!isNaN(_loc2_.yPos))
            {
               _loc3_.y = _loc2_.yPos;
            }
            else if(_loc5_ == "card")
            {
               switch(_loc2_.id)
               {
                  case "title":
                  case "campaigntitle":
                  case "membertitle":
                     _loc3_.y = param1.bounds.top * 0.99;
                     break;
                  case "instructions":
                  case "memberinstructions":
                     _loc3_.y = param1.bounds.bottom * 0.4;
                     break;
                  case "limited":
                     _loc3_.y = param1.bounds.top * 1.16;
                     break;
                  case "subtitle":
                  case "adsubtitle":
                     _loc3_.y = param1.bounds.top * 1.02;
                     break;
                  case "adtitle":
                     _loc3_.y = param1.bounds.top * 0.92;
                     break;
                  case "ad":
                     _loc3_.y = param1.bounds.top * 0.8;
                     break;
                  case "copyright":
                     _loc3_.y = param1.bounds.bottom * 0.73;
               }
            }
            if(_loc6_ != null)
            {
               TextUtils.applyStyle(_loc6_,_loc3_);
            }
         }
         cardBaseLoadingComplete(param1);
      }
      
      private function cardBaseLoadingComplete(param1:CardItem) : void
      {
         param1.currentElement = 0;
         if(param1.cardData.radioButtonData.length > 0)
         {
            loadRadioButton(param1);
         }
         else
         {
            loadButton(param1);
         }
      }
      
      protected function loadRadioButton(param1:CardItem) : void
      {
         var _loc3_:CardRadioButtonData = null;
         var _loc2_:String = null;
         if(!param1.radioButtonHolder)
         {
            param1.radioButtonHolder = new Sprite();
            param1.spriteHolder.addChild(param1.radioButtonHolder);
            param1.radioButtonHolder.y = CARD_CONTENT_BOUNDS.top * 0.575;
         }
         if(param1.currentElement < param1.cardData.radioButtonData.length)
         {
            _loc3_ = param1.cardData.radioButtonData[param1.currentElement];
            if(param1.currentElement == 0)
            {
               param1.currentRadioBtnValue = _loc3_.value;
            }
            _loc2_ = DataUtils.validString(_loc3_.assetPath) ? _loc3_.assetPath : "ui/card/radio_btn.swf";
            super.shellApi.loadFile(shellApi.assetPrefix + _loc2_,radioButtonLoaded,param1,_loc3_);
         }
         else
         {
            param1.currentElement = 0;
            loadButton(param1);
         }
      }
      
      private function radioButtonLoaded(param1:DisplayObjectContainer, param2:CardItem, param3:CardRadioButtonData) : void
      {
         var _loc7_:Number = NaN;
         var _loc8_:MovieClip = MovieClip(param1).content;
         if(param3.color)
         {
            ColorUtil.colorize(_loc8_.colorClip,param3.color);
         }
         if(!isNaN(param3.alpha))
         {
            _loc8_.colorClip.alpha = param3.alpha;
         }
         var _loc4_:MultiStateToggleButton = ButtonCreator.createMultiStateToggleButton(_loc8_,null,param2.radioButtonHolder,this);
         _loc4_.value = param3.value;
         _loc4_.click.add(Command.create(onRadioButtonClicked,param2,_loc4_));
         param2.addRadioButton(_loc4_);
         var _loc6_:int = param2.cardData.radioButtonData[param2.currentElement].xPos;
         if(!isNaN(_loc6_))
         {
            _loc8_.x = _loc6_;
         }
         if(isNaN(_loc6_) || _loc6_ == 0)
         {
            _loc7_ = CARD_CONTENT_BOUNDS.width / param2.cardData.radioButtonData.length;
            _loc8_.x = CARD_CONTENT_BOUNDS.left + param2.currentElement * _loc7_ + _loc7_ / 2;
         }
         var _loc5_:int = param2.cardData.radioButtonData[param2.currentElement].yPos;
         if(!isNaN(_loc5_))
         {
            _loc8_.y = _loc5_;
         }
         param2.currentElement++;
         loadRadioButton(param2);
      }
      
      private function onRadioButtonClicked(param1:Event, param2:CardItem, param3:MultiStateToggleButton) : void
      {
         trace("onRadioButtonClicked: value: " + param3.value);
         param2.currentRadioBtnValue = param3.value;
         this.updateValue(param2,param3.value);
         param2.selectRadioButton(param3);
      }
      
      protected function loadButton(param1:CardItem) : void
      {
         var _loc3_:CardButtonData = null;
         var _loc2_:Boolean = false;
         if(param1.currentElement < param1.cardData.buttonData.length)
         {
            _loc3_ = param1.cardData.buttonData[param1.currentElement];
            _loc2_ = true;
            if(_loc3_.conditional)
            {
               if(!checkCondition(param1.cardData,_loc3_.conditional))
               {
                  _loc2_ = false;
               }
            }
            super.shellApi.loadFile(shellApi.assetPrefix + "ui/card/card_btn.swf",buttonLoaded,param1,_loc3_,_loc2_);
         }
         else
         {
            cardItemLoaded(param1);
         }
      }
      
      protected function buttonLoaded(param1:DisplayObjectContainer, param2:CardItem, param3:CardButtonData, param4:Boolean = true) : void
      {
         var _loc6_:MovieClip = MovieClip(param1).content;
         if(param3.y)
         {
            _loc6_.y = param3.y;
         }
         else
         {
            _loc6_.y = param2.bounds.bottom * 0.69;
            if(param3.index > 0)
            {
               _loc6_.y -= _loc6_.height * 1.05 * param3.index;
            }
         }
         ButtonCreator.addLabel(_loc6_.textContainer,param3.labelText,FORMAT_BUTTON,"centered");
         if(param3.effectData)
         {
            if(param3.effectData.filters)
            {
               _loc6_.filters = param3.effectData.filters;
            }
         }
         var _loc5_:Entity = ButtonCreator.createButtonEntity(_loc6_,this,Command.create(onCardButtonClicked,param2,param3.actions),param2.spriteHolder,null,null,false);
         param3.entity = _loc5_;
         _loc5_.get(Display).visible = param4;
         if(param4)
         {
            DisplayUtils.moveToTop(_loc6_);
         }
         if(param3.disabled || param2.disableButtons)
         {
            _loc5_.get(Button).isDisabled = true;
            _loc5_.get(Interaction).lock = true;
         }
         param2.currentElement++;
         loadButton(param2);
      }
      
      private function getParamValue(param1:String, param2:CardItemData, param3:CardAction) : String
      {
         var _loc5_:XMLList = null;
         var _loc6_:String = null;
         var _loc7_:String = "";
         var _loc4_:XML = param3.params.byId(param1);
         if(_loc4_ != null)
         {
            _loc5_ = _loc4_.child("conditional");
            if(_loc5_ != null)
            {
               _loc6_ = DataUtils.getString(_loc5_.attribute("id"));
               _loc7_ = param2.getConditionalValue(_loc6_);
            }
            else
            {
               _loc7_ = DataUtils.getString(_loc4_);
            }
         }
         return _loc7_;
      }
   }
}

