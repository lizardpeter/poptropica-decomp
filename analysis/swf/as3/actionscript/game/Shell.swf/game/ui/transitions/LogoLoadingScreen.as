package game.ui.transitions
{
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.DropShadowFilter;
   import flash.text.TextField;
   import game.data.TimedEvent;
   import game.ui.transitions.components.LoadingScreenLetterComponent;
   import game.ui.transitions.systems.LoadingScreenLetterSystem;
   import game.util.ArrayUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   
   public class LogoLoadingScreen extends DisplayGroup implements ITransition
   {
      
      public var fadeInTime:Number = 0.5;
      
      public var fadeOutTime:Number = 3.5;
      
      private var _displayed:Boolean = false;
      
      private var _tween:TweenLite;
      
      private var _callback:Function;
      
      private var _screen:MovieClip;
      
      private var _hintText:TextField;
      
      private var _hintIndex:int = 0;
      
      private var _hints:Array;
      
      public function LogoLoadingScreen(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "ui/transitions/";
         super.init(param1);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(new Array("logoLoadingScreen.swf","hints.xml"),false,true,loaded);
      }
      
      override public function loaded() : void
      {
         if(super.groupContainer == null)
         {
            return;
         }
         _screen = super.getAsset("logoLoadingScreen.swf",true) as MovieClip;
         super.groupContainer.addChild(_screen);
         if(!PlatformUtils.isMobileOS)
         {
            _screen.alpha = 0;
            this.addSystem(new LoadingScreenLetterSystem());
            _screen.removeChild(_screen.simpleProgress);
         }
         else
         {
            _screen.x += super.shellApi.viewportDeltaX * 0.5;
            _screen.y += super.shellApi.viewportDeltaY * 0.5;
         }
         _screen.mouseChildren = false;
         _screen.mouseEnabled = false;
         super.shellApi.defaultCursor = "arrow";
         setupHints();
         super.loaded();
      }
      
      public function transitionIn(param1:Function = null) : void
      {
         if(!PlatformUtils.isMobileOS)
         {
            setupPoptropicaLogo();
         }
      }
      
      public function transitionOut(param1:Function = null) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:LoadingScreenLetterComponent = null;
         _callback = param1;
         if(_displayed)
         {
            _loc2_ = 1;
            while(_loc2_ <= 16)
            {
               _loc4_ = getEntityById("letter" + _loc2_);
               _loc3_ = _loc4_.get(LoadingScreenLetterComponent);
               _loc3_.startY = -100;
               _loc3_.baseY = -100;
               _loc2_++;
            }
            SceneUtil.addTimedEvent(this,new TimedEvent(0.75,1,allDone));
         }
         else
         {
            super.stopFileLoad(new Array("logoLoadingScreen.swf","hints.xml"));
            allDone();
         }
         if(_hintText != null)
         {
            _hintText.parent.removeChild(_hintText);
         }
      }
      
      public function transitionReady() : void
      {
      }
      
      private function setupHints() : void
      {
         var _loc4_:String = null;
         var _loc5_:DropShadowFilter = null;
         var _loc3_:Sprite = null;
         var _loc1_:XML = super.getData("hints.xml");
         if(_loc1_)
         {
            _hints = [];
            for each(var _loc2_:XML in _loc1_.hint)
            {
               if(DataUtils.isNull(_loc2_.attribute("platform")) || _loc2_.attribute("platform") == PlatformUtils.platformDescription)
               {
                  _hints.push(_loc2_.toString());
               }
            }
            if(_hints.length > 0)
            {
               ArrayUtils.shuffleArray(_hints);
               _hintText = new TextField();
               _loc4_ = "loadinghintsmobile";
               if(PlatformUtils.isDesktop)
               {
                  _loc4_ = "loadinghints";
               }
               TextUtils.applyStyle(super.shellApi.textManager.getStyleData("ui",_loc4_),_hintText);
               _hintText.embedFonts = true;
               _hintText.antiAliasType = "normal";
               _hintText.autoSize = "center";
               _hintText.multiline = true;
               _hintText.height = super.shellApi.viewportHeight * 0.5;
               _loc5_ = new DropShadowFilter(0,0,33778,1,2,2,12,3);
               _hintText.filters = [_loc5_];
               _loc3_ = new Sprite();
               _loc3_.addChild(_hintText);
               super.groupContainer.addChild(_loc3_);
               super.groupEntity.add(new Display(_loc3_));
               super.groupEntity.add(new Spatial(0,0));
               SceneUtil.addTimedEvent(this,new TimedEvent(2.5,1,loadNextHint));
            }
         }
      }
      
      private function loadNextHint() : void
      {
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         if(!super.removalPending)
         {
            _loc6_ = _hints[_hintIndex];
            _hintText.text = _loc6_;
            _loc5_ = 145;
            _loc1_ = 40;
            if(PlatformUtils.isDesktop)
            {
               _loc5_ = 90;
               _loc1_ = 24;
            }
            _loc4_ = Math.ceil(_hintText.width / super.shellApi.viewportWidth);
            if(_loc4_ > 1)
            {
               _hintText.text = TextUtils.formatAsBlock(_loc6_,_loc6_.length / _loc4_);
            }
            _hintText.x = super.shellApi.viewportWidth * 0.5 - _hintText.width * 0.5;
            _hintText.y = super.shellApi.viewportHeight - _loc5_ - _loc1_ * (_loc4_ - 1);
            _hintIndex = _hintIndex + 1;
            if(_hintIndex >= _hints.length)
            {
               _hintIndex = 0;
            }
            Display(super.getGroupEntityComponent(Display)).alpha = 0;
            _loc3_ = 2;
            _loc2_ = 0.05;
            _loc7_ = _loc3_ + super.shellApi.profileManager.active.dialogSpeed * _loc2_ * _hintText.text.length;
            TweenUtils.entityTo(super.groupEntity,Display,0.5,{"alpha":1});
            SceneUtil.addTimedEvent(this,new TimedEvent(_loc7_,1,fadeHint));
         }
      }
      
      private function fadeHint() : void
      {
         if(!super.removalPending)
         {
            TweenUtils.entityTo(super.groupEntity,Display,0.5,{
               "alpha":0,
               "onComplete":loadNextHint
            });
         }
      }
      
      private function allDone() : void
      {
         if(Boolean(_callback))
         {
            _callback();
         }
         super.remove();
      }
      
      private function setupPoptropicaLogo() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Entity = null;
         _loc2_ = 1;
         while(_loc2_ <= 16)
         {
            _loc1_ = false;
            if(_loc2_ < 11)
            {
               _loc1_ = true;
            }
            _loc3_ = true;
            if(_loc2_ > 11)
            {
               _loc3_ = false;
            }
            _loc4_ = EntityUtils.createSpatialEntity(this,_screen["l" + _loc2_]);
            _loc4_.add(new Id("letter" + _loc2_));
            Spatial(_loc4_.get(Spatial)).x = Spatial(_loc4_.get(Spatial)).x + super.shellApi.viewportDeltaX * 0.5;
            Spatial(_loc4_.get(Spatial)).y = Spatial(_loc4_.get(Spatial)).y + super.shellApi.viewportDeltaY * 0.5;
            _loc4_.add(new LoadingScreenLetterComponent(_loc4_.get(Spatial),_loc2_,_loc3_,_loc1_,_loc1_));
            Spatial(_loc4_.get(Spatial)).y = -50 - _loc2_ * (50 + super.shellApi.viewportDeltaY * 0.5);
            _loc2_++;
         }
         super.systemManager.updateComplete.addOnce(showScreen);
         _displayed = true;
      }
      
      private function showScreen() : void
      {
         _screen.alpha = 1;
      }
      
      public function get manualClose() : Boolean
      {
         return false;
      }
   }
}

