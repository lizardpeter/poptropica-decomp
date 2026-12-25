package game.ui.costumizer
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Sine;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.entity.character.Skin;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Walk;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PlayerLook;
   import game.data.comm.PopResponse;
   import game.data.ui.TransitionData;
   import game.managers.LanguageManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.scene.template.CharacterGroup;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.popup.Popup;
   import game.util.*;
   import org.osflash.signals.Signal;
   
   public class Closet extends Popup
   {
      
      public const MAX_LOOKS:int = 30;
      
      public const MODEL_SPACING:int = 300;
      
      public const MODEL_SCALE:Number = 1.2;
      
      public const SCROLL_TIME:Number = 0.6;
      
      private var _shadow:BitmapData;
      
      private var _converter:LookConverter = new LookConverter();
      
      private var _message:TextField;
      
      private var _trashcanButton:Entity;
      
      private var _membershipButton:Entity;
      
      private var _characterGroup:CharacterGroup;
      
      private var _closetLooks:Vector.<ClosetLook> = new Vector.<ClosetLook>();
      
      private var _models:Vector.<Entity> = new Vector.<Entity>();
      
      private var _closetIndex:int = 0;
      
      private var _tween:Tween;
      
      private var _scrollCount:uint = 0;
      
      private var _scrollLeft:Entity;
      
      private var _scrollRight:Entity;
      
      private var _selectLook:Entity;
      
      public var closetLookClicked:Signal = new Signal(LookData);
      
      public function Closet(param1:DisplayObjectContainer = null)
      {
         super(param1);
         this.id = "ClosetPopup";
         this.groupPrefix = "ui/costumizer/";
         this.screenAsset = "closet.swf";
         this.pauseParent = true;
         this.darkenBackground = true;
      }
      
      override public function destroy() : void
      {
         var _loc1_:Vector.<PlayerLook> = undefined;
         this._shadow.dispose();
         this._shadow = null;
         this.closetLookClicked.removeAll();
         if(!PlatformUtils.inBrowser)
         {
            _loc1_ = new Vector.<PlayerLook>();
            for each(var _loc2_:ClosetLook in this._closetLooks)
            {
               _loc1_.push(this._converter.playerLookFromLookData(_loc2_.lookData));
            }
            this.shellApi.profileManager.active.closetLooks = _loc1_;
         }
         this.shellApi.saveGame();
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         this.transitionIn = new TransitionData();
         this.transitionIn.duration = 0.9;
         this.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         this.transitionIn.endPos = new Point(0,0);
         this.transitionIn.ease = Bounce.easeOut;
         this.transitionOut = transitionIn.duplicateSwitch(Sine.easeIn);
         this.transitionOut.duration = 0.3;
         super.init(param1);
         this.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this._tween = this.getGroupEntityComponent(Tween);
         this.setupBackground();
         this.setupCloseButton();
         this.setupHeader();
         this.setupMessage();
         this.setupScrolling();
         this.setupClosetLooks();
         this.setupLookSelection();
         this.setupTrashcan();
         this.setupMembership();
      }
      
      private function setupBackground() : void
      {
         var _loc1_:MovieClip = this.screen.background;
         _loc1_.width = this.shellApi.viewportWidth;
         _loc1_.height = this.shellApi.viewportHeight;
         this.convertToBitmap(_loc1_);
      }
      
      private function setupCloseButton() : void
      {
         var _loc1_:MovieClip = this.screen.close;
         _loc1_.x = this.shellApi.viewportWidth - 40;
         ButtonCreator.createButtonEntity(_loc1_,this,this.onCloseClicked);
      }
      
      private function onCloseClicked(param1:Entity) : void
      {
         this.handleCloseClicked();
      }
      
      private function setupLookSelection() : void
      {
         this._selectLook = ButtonCreator.createButtonEntity(this.screen.selectLook,this,this.onLookSelected);
      }
      
      private function onLookSelected(param1:Entity) : void
      {
         var _loc3_:String = null;
         var _loc2_:ConfirmationDialogBox = null;
         if(PlatformUtils.inBrowser && !this.shellApi.profileManager.active.isMember && this._closetIndex != 0)
         {
            _loc3_ = "Save up to 30 looks in your very own costume closet with membership!";
            _loc3_ = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.costumizer.membership",_loc3_);
            _loc2_ = this.addChildGroup(new ConfirmationDialogBox(1,_loc3_)) as ConfirmationDialogBox;
            _loc2_.darkenBackground = true;
            _loc2_.pauseParent = true;
            _loc2_.init(this.groupContainer);
         }
         else
         {
            param1.get(Interaction).lock = true;
            this.closetLookClicked.dispatch(this._closetLooks[this._closetIndex].lookData);
            this.close();
         }
      }
      
      private function setupClosetLooks() : void
      {
         var _loc1_:Vector.<PlayerLook> = undefined;
         var _loc3_:ClosetLook = null;
         var _loc4_:DataStoreRequest = null;
         if(!PlatformUtils.inBrowser || !AppConfig.storeToExternal)
         {
            _loc1_ = this.shellApi.profileManager.active.closetLooks;
            for each(var _loc2_:PlayerLook in _loc1_)
            {
               _loc3_ = new ClosetLook();
               _loc3_.lookData = this._converter.lookDataFromPlayerLook(_loc2_);
               _loc3_.lookData.fillWithEmpty();
               this._closetLooks.push(_loc3_);
            }
            this.setupCharacters();
         }
         else
         {
            _loc4_ = DataStoreRequest.closetLooksRetrievalRequest();
            _loc4_.requestTimeoutMillis = 1000;
            (shellApi.siteProxy as IDataStore2).call(_loc4_,closetLooksReceived);
         }
      }
      
      private function closetLooksReceived(param1:PopResponse) : void
      {
         var _loc2_:Array = null;
         var _loc5_:LookData = null;
         var _loc6_:ClosetLook = null;
         if(param1.succeeded)
         {
            _loc2_ = param1 && param1.data && param1.data.closetLooks ? param1.data.closetLooks : [];
            for each(var _loc3_:Object in _loc2_)
            {
               for(var _loc4_:String in _loc3_)
               {
                  _loc5_ = _loc3_[_loc4_];
                  _loc6_ = new ClosetLook();
                  _loc6_.lookItemID = _loc4_;
                  _loc6_.lookData = _loc5_;
                  _loc6_.lookData.setValue("eyes","eyes");
                  _loc6_.lookData.fillWithEmpty();
                  this._closetLooks.push(_loc6_);
               }
            }
         }
         else
         {
            trace("Closet::closetLooksReceived() fail:",param1);
         }
         this.setupCharacters();
      }
      
      private function setupCharacters() : void
      {
         var _loc1_:Entity = null;
         var _loc3_:int = 0;
         var _loc4_:LookData = null;
         var _loc2_:Skin = null;
         this._shadow = BitmapUtils.createBitmapData(this.screen.shadow);
         this._characterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         if(!this._characterGroup)
         {
            this._characterGroup = super.addChildGroup(new CharacterGroup()) as CharacterGroup;
         }
         _loc3_ = -1;
         while(_loc3_ < 3)
         {
            _loc4_ = _loc3_ > -1 && _loc3_ < this._closetLooks.length ? this._closetLooks[_loc3_].lookData : new LookData();
            _loc1_ = this._characterGroup.createDummy("closetModel" + (_loc3_ + 2),_loc4_,"left","human",this.screen,this,Command.create(modelLoaded,_loc3_),true,1.2);
            _loc2_ = new Skin();
            _loc2_.allowSpecialAbilities = false;
            _loc1_.add(_loc2_);
            _loc3_++;
         }
      }
      
      private function modelLoaded(param1:Entity, param2:int) : void
      {
         param1.get(Spatial).y = this.shellApi.viewportHeight * 0.5 + 70;
         Alignment.leftAtIndex(param1.get(Spatial),"x",this.shellApi.viewportWidth * 0.5,300,param2);
         var _loc3_:DisplayObjectContainer = param1.get(Display).displayObject;
         _loc3_.parent.setChildIndex(_loc3_,1);
         var _loc4_:Sprite = BitmapUtils.createBitmapSprite(this.screen.shadow,1,null,true,0,this._shadow);
         _loc4_.x = 0;
         _loc4_.y = 105;
         _loc3_.addChildAt(_loc4_,0);
         param1.remove(Sleep);
         param1.sleeping = false;
         param1.get(Display).visible = param2 > -1 && param2 < this._closetLooks.length;
         param1.add(new ClosetIndex(param2));
         this._models.push(param1);
      }
      
      private function setupScrolling() : void
      {
         var _loc1_:Interaction = null;
         this._scrollLeft = EntityUtils.createSpatialEntity(this,this.screen.moveLeft);
         _loc1_ = InteractionCreator.addToEntity(this._scrollLeft,["click"]);
         _loc1_.click.add(this.moveCharactersRight);
         this._scrollRight = EntityUtils.createSpatialEntity(this,this.screen.moveRight);
         _loc1_ = InteractionCreator.addToEntity(this._scrollRight,["click"]);
         _loc1_.click.add(this.moveCharactersLeft);
      }
      
      private function moveCharactersRight(param1:Entity) : void
      {
         var _loc4_:Spatial = null;
         var _loc2_:ClosetIndex = null;
         if(this._scrollCount > 0)
         {
            return;
         }
         if(this._closetIndex - 1 > -1)
         {
            this._scrollLeft.get(Interaction).lock = true;
            this._scrollRight.get(Interaction).lock = true;
            for each(var _loc3_:Entity in this._models)
            {
               CharUtils.setDirection(_loc3_,true);
               CharUtils.setAnim(_loc3_,Walk);
               _loc4_ = _loc3_.get(Spatial);
               if(_loc4_.x + 300 > this.shellApi.viewportWidth * 0.5 + 300 * 2)
               {
                  _loc4_.x = this.shellApi.viewportWidth * 0.5 - 300 * 2;
                  _loc2_ = _loc3_.get(ClosetIndex);
                  _loc2_.index = this._closetIndex - 2;
                  if(_loc2_.index > -1)
                  {
                     SkinUtils.applyLook(_loc3_,this._closetLooks[_loc2_.index].lookData);
                     _loc3_.get(Display).visible = true;
                  }
                  else
                  {
                     _loc3_.get(Display).visible = false;
                  }
               }
               this._scrollCount = 4;
               this._tween.to(_loc4_,0.6,{
                  "x":_loc4_.x + 300,
                  "onComplete":this.stopScroll
               });
            }
            --this._closetIndex;
         }
      }
      
      private function moveCharactersLeft(param1:Entity) : void
      {
         var _loc4_:Spatial = null;
         var _loc2_:ClosetIndex = null;
         if(this._scrollCount > 0)
         {
            return;
         }
         if(this._closetIndex + 1 < this._closetLooks.length)
         {
            this._scrollLeft.get(Interaction).lock = true;
            this._scrollRight.get(Interaction).lock = true;
            for each(var _loc3_:Entity in this._models)
            {
               CharUtils.setDirection(_loc3_,false);
               CharUtils.setAnim(_loc3_,Walk);
               _loc4_ = _loc3_.get(Spatial);
               if(_loc4_.x - 300 < this.shellApi.viewportWidth * 0.5 - 300 * 2)
               {
                  _loc4_.x = this.shellApi.viewportWidth * 0.5 + 300 * 2;
                  _loc2_ = _loc3_.get(ClosetIndex);
                  _loc2_.index = this._closetIndex + 2;
                  if(_loc2_.index < this._closetLooks.length)
                  {
                     SkinUtils.applyLook(_loc3_,this._closetLooks[_loc2_.index].lookData);
                     _loc3_.get(Display).visible = true;
                  }
                  else
                  {
                     _loc3_.get(Display).visible = false;
                  }
               }
               this._scrollCount = 4;
               this._tween.to(_loc4_,0.6,{
                  "x":_loc4_.x - 300,
                  "onComplete":this.stopScroll
               });
            }
            ++this._closetIndex;
         }
      }
      
      private function stopScroll() : void
      {
         --this._scrollCount;
         if(this._scrollCount == 0)
         {
            for each(var _loc1_:Entity in this._models)
            {
               CharUtils.setAnim(_loc1_,Stand);
            }
            this._scrollLeft.get(Interaction).lock = false;
            this._scrollRight.get(Interaction).lock = false;
         }
      }
      
      private function setupHeader() : void
      {
         this.screen.header.x = this.shellApi.viewportWidth * 0.5;
      }
      
      private function setupMessage() : void
      {
         var _loc2_:String = null;
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.align = "center";
         _loc1_.bold = true;
         _loc1_.font = "CreativeBlock BB";
         _loc1_.size = 21;
         _loc1_.color = 16777215;
         this._message = new TextField();
         this._message.setTextFormat(_loc1_);
         this._message.defaultTextFormat = _loc1_;
         this._message.mouseEnabled = false;
         this._message.multiline = true;
         this._message.embedFonts = true;
         this._message.antiAliasType = "normal";
         this._message.width = this.shellApi.viewportWidth;
         this._message.x = 0;
         this._message.y = this.shellApi.viewportHeight - 40;
         if(PlatformUtils.inBrowser && !this.shellApi.profileManager.active.isMember)
         {
            _loc2_ = "Save up to 30 looks in your very own costume closet with membership!";
            this._message.text = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.closetPopup.defaultMessage",_loc2_);
         }
         this.screen.addChild(this._message);
      }
      
      private function setupTrashcan() : void
      {
         var _loc1_:MovieClip = this.screen.trashcan;
         _loc1_.x = this.shellApi.viewportWidth * 0.5;
         _loc1_.y = this.shellApi.viewportHeight - 75;
         this._trashcanButton = ButtonCreator.createButtonEntity(_loc1_,this,this.onTrashcanClicked);
      }
      
      private function onTrashcanClicked(param1:Entity) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:ConfirmationDialogBox = null;
         if(this._closetLooks.length > 0)
         {
            _loc3_ = "Are you sure you want to delete this look?";
            _loc4_ = LanguageManager(shellApi.getManager(LanguageManager)).get("shared.closetPopup.deleteLook",_loc3_);
            _loc2_ = this.addChildGroup(new ConfirmationDialogBox(2,_loc4_,deleteLook)) as ConfirmationDialogBox;
            _loc2_.darkenBackground = true;
            _loc2_.pauseParent = true;
            _loc2_.init(this.groupContainer);
         }
      }
      
      private function deleteLook() : void
      {
         var _loc3_:ClosetIndex = null;
         var _loc4_:LookData = null;
         if(PlatformUtils.inBrowser)
         {
            if(AppConfig.storeToExternal)
            {
               shellApi.siteProxy.store(DataStoreRequest.closetLookDeletionRequest(this._closetLooks[this._closetIndex].lookItemID));
            }
         }
         this._closetLooks.splice(this._closetIndex,1);
         var _loc1_:Boolean = false;
         if(this._closetIndex == this._closetLooks.length)
         {
            --this._closetIndex;
            _loc1_ = true;
         }
         var _loc2_:LookData = SkinUtils.getLook(this.shellApi.player);
         for each(var _loc5_:Entity in this._models)
         {
            _loc3_ = _loc5_.get(ClosetIndex);
            if(_loc1_)
            {
               --_loc3_.index;
            }
            if(_loc3_.index > -1 && _loc3_.index < this._closetLooks.length)
            {
               _loc4_ = this._closetLooks[_loc3_.index].lookData;
               SkinUtils.applyLook(_loc5_,_loc4_);
               _loc5_.get(Display).visible = true;
            }
            else
            {
               _loc5_.get(Display).visible = false;
            }
         }
         this.shellApi.saveGame();
      }
      
      private function setupMembership() : void
      {
         var _loc1_:MovieClip = this.screen.membership;
         _loc1_.x = this.shellApi.viewportWidth * 0.5;
         _loc1_.y = this.shellApi.viewportHeight - 75;
         this._membershipButton = ButtonCreator.createButtonEntity(_loc1_,this,this.onMembershipClicked);
         this._membershipButton.get(Display).visible = false;
      }
      
      private function onMembershipClicked(param1:Entity) : void
      {
      }
   }
}

