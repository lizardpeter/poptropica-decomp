package game.ui.popup
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import engine.group.UIView;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.creators.ui.ButtonCreator;
   import game.data.ParamData;
   import game.data.ParamList;
   import game.data.ads.CampaignData;
   import game.data.ui.TransitionData;
   import game.util.AudioUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   import org.osflash.signals.Signal;
   
   public class Popup extends UIView
   {
      
      public var closeClicked:Signal;
      
      public var popupRemoved:Signal;
      
      public var data:Object;
      
      protected var _darkBG:Sprite;
      
      protected var closeButton:Entity;
      
      protected var _isOpen:Boolean = false;
      
      protected var _isRemoved:Boolean = false;
      
      public var darkenAlpha:Number = 0.4;
      
      public var darkenBackground:Boolean = false;
      
      public var autoOpen:Boolean = true;
      
      public var autoRemove:Boolean = true;
      
      public var pauseParent:Boolean = true;
      
      public var transitionIn:TransitionData;
      
      public var transitionOut:TransitionData;
      
      public var campaignData:CampaignData;
      
      public var hideSceneWhenOpen:Boolean = false;
      
      public function Popup(param1:DisplayObjectContainer = null)
      {
         super(param1);
         closeClicked = new Signal(Popup);
         popupRemoved = new Signal();
      }
      
      override public function destroy() : void
      {
         closeClicked.removeAll();
         popupRemoved.removeAll();
         _darkBG = null;
         if(this.shellApi.currentScene && this.hideSceneWhenOpen)
         {
            this.shellApi.currentScene.groupContainer.visible = true;
         }
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         this.shellApi.loadFile(this.shellApi.assetPrefix + "ui/general/load_wheel.swf",this.addLoadWheel);
      }
      
      private function addLoadWheel(param1:MovieClip) : void
      {
         if(this.isReady || this.removalPending)
         {
            return;
         }
         param1.x = this.shellApi.viewportWidth / 2;
         param1.y = this.shellApi.viewportHeight / 2;
         var _loc2_:Entity = EntityUtils.createMovingEntity(this,param1,this.groupContainer);
         Motion(_loc2_.get(Motion)).rotationVelocity = 350;
         _loc2_.add(new Id("popupLoadWheel"));
         this.ready.addOnce(this.removeLoadWheel);
      }
      
      private function removeLoadWheel(... rest) : void
      {
         this.removeEntity(this.getEntityById("popupLoadWheel"));
      }
      
      public function setParams(param1:ParamList) : void
      {
         data = {};
         for each(var _loc2_:ParamData in param1.params)
         {
            if(_loc2_.id == "alignDirection")
            {
               data.alignDirection = DataUtils.getBoolean(_loc2_.value);
            }
            else
            {
               data[_loc2_.id] = String(_loc2_.value);
            }
         }
      }
      
      public function config(param1:TransitionData = null, param2:TransitionData = null, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true, param6:Boolean = true) : void
      {
         if(param1)
         {
            this.transitionIn = param1;
         }
         if(param2)
         {
            this.transitionOut = param2;
         }
         this.darkenBackground = param3;
         this.autoOpen = param4;
         this.autoRemove = param5;
         this.pauseParent = param6;
      }
      
      override public function loaded() : void
      {
         if(!_isRemoved)
         {
            preparePopup();
            super.loaded();
         }
      }
      
      protected function preparePopup() : void
      {
         var _loc2_:ScreenEffects = null;
         var _loc1_:DisplayGroup = null;
         if(DataUtils.validString(super.screenAsset) && screen == null)
         {
            super.screen = super.getAsset(super.screenAsset,true) as MovieClip;
         }
         if(this.autoOpen)
         {
            open();
         }
         else
         {
            hide();
         }
         if(darkenBackground)
         {
            _loc2_ = new ScreenEffects();
            _darkBG = _loc2_.createBox(shellApi.viewportWidth,shellApi.viewportHeight,0);
            _darkBG.alpha = darkenAlpha;
            super.groupContainer.addChildAt(_darkBG,0);
         }
         if(pauseParent)
         {
            super.parent.pause(false);
            _loc1_ = shellApi.groupManager.getGroupById("AdVideoGroup") as DisplayGroup;
            if(_loc1_)
            {
               if(_loc1_.hasOwnProperty("pause"))
               {
                  _loc1_["pause"]();
               }
            }
         }
         if(super.screen)
         {
            super.groupContainer.addChild(super.screen);
            if(super.screen.closeButton)
            {
               createCloseButton();
            }
         }
         if(this.shellApi.currentScene && this.hideSceneWhenOpen)
         {
            this.shellApi.currentScene.groupContainer.visible = false;
         }
      }
      
      protected function createCloseButton(param1:DisplayObjectContainer = null, param2:Boolean = false, param3:Number = 1) : void
      {
         if(!param1)
         {
            param1 = super.screen.closeButton;
         }
         this.closeButton = ButtonCreator.createButtonEntity(param1,this,handleCloseClicked,null,null,null,true,param2,param3);
      }
      
      protected function loadCloseButton(param1:String = "", param2:int = 50, param3:int = 50, param4:Boolean = true, param5:DisplayObjectContainer = null, param6:Function = null) : Entity
      {
         if(!param5)
         {
            param5 = super.screen;
         }
         this.closeButton = ButtonCreator.loadCloseButton(this,param5,handleCloseClicked,param1,param2,param3,param4,param6);
         return this.closeButton;
      }
      
      protected function handleCloseClicked(... rest) : void
      {
         AudioUtils.play(this,"effects/" + "ui_close_cancel.mp3");
         closeClicked.dispatch(this);
         close(autoRemove);
      }
      
      public function open(param1:Function = null) : void
      {
         _isOpen = true;
         hide(false);
         if(transitionIn)
         {
            animate(transitionIn,param1);
         }
         else if(param1 != null)
         {
            param1();
         }
         super.updateDefaultCursor(false);
      }
      
      public function hide(param1:Boolean = true) : void
      {
         if(super.groupContainer)
         {
            super.groupContainer.visible = !param1;
         }
      }
      
      public function close(param1:Boolean = true, param2:Function = null) : void
      {
         super.updateDefaultCursor(true);
         _isOpen = false;
         if(param1)
         {
            if(this.transitionOut)
            {
               animate(this.transitionOut,remove);
            }
            else
            {
               remove();
            }
         }
         else if(this.transitionOut)
         {
            animate(this.transitionOut,param2);
         }
         else
         {
            hide(true);
            if(param2 != null)
            {
               param2();
            }
         }
      }
      
      override public function remove() : void
      {
         if(this.pauseParent)
         {
            super.parent.unpause();
         }
         super.updateDefaultCursor(true);
         this._isRemoved = true;
         popupRemoved.dispatch();
         super.remove();
      }
      
      private function animate(param1:TransitionData, param2:Function = null, ... rest) : void
      {
         var _loc7_:DisplayObjectContainer = super.screen;
         _loc7_.x = param1.startPos.x;
         _loc7_.y = param1.startPos.y;
         _loc7_.scaleX = _loc7_.scaleY = param1.startScale;
         _loc7_.alpha = param1.startAlpha;
         var _loc6_:Object = param1.customTweenObject;
         if(_loc6_ == null)
         {
            _loc6_ = {
               "delay":0.2,
               "ease":param1.ease
            };
            if(param2 != null)
            {
               _loc6_.onComplete = param2;
            }
            if(rest)
            {
               _loc6_.onCompleteParams = rest;
            }
            if(param1.startPos.x != param1.endPos.x)
            {
               _loc6_.x = param1.endPos.x;
            }
            if(param1.startPos.y != param1.endPos.y)
            {
               _loc6_.y = param1.endPos.y;
            }
            if(param1.startScale != param1.endScale)
            {
               _loc6_.scaleX = _loc6_.scaleY = param1.endScale;
            }
            _loc6_.alpha = param1.endAlpha;
         }
         var _loc4_:Number = PerformanceUtils.qualityLevel > 50 ? param1.duration : 0.001;
         var _loc5_:Tween = this.getGroupEntityComponent(Tween);
         _loc5_.to(_loc7_,_loc4_,_loc6_);
      }
      
      public function endPopupAnim() : void
      {
         SceneUtil.lockInput(this,false);
         remove();
      }
      
      public function centerPopupToDevice() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = super.shellApi.viewportWidth / super.shellApi.viewportHeight;
         var _loc3_:Number = 1.5;
         if(_loc3_ >= _loc1_)
         {
            _loc2_ = super.shellApi.viewportWidth / 960;
         }
         else
         {
            _loc2_ = super.shellApi.viewportHeight / 640;
         }
         super.screen.x = super.shellApi.viewportWidth / 2;
         super.screen.y = super.shellApi.viewportHeight / 2;
         super.screen.scaleX = super.screen.scaleY = _loc2_;
      }
      
      public function get isOpened() : Boolean
      {
         return _isOpen;
      }
   }
}

