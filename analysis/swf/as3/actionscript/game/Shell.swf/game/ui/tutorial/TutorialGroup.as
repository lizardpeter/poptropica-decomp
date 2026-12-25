package game.ui.tutorial
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.filters.BlurFilter;
   import flash.text.TextField;
   import game.components.render.Shadow;
   import game.components.ui.Gesture;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.text.TextStyleData;
   import game.data.tutorials.ImageData;
   import game.data.tutorials.ShapeData;
   import game.data.tutorials.StepData;
   import game.data.tutorials.TextData;
   import game.data.ui.GestureData;
   import game.managers.TextManager;
   import game.particles.emitter.Ripple;
   import game.systems.render.ShadowSystem;
   import game.util.EntityUtils;
   import game.util.GestureUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import org.osflash.signals.Signal;
   
   public class TutorialGroup extends DisplayGroup
   {
      
      public static const GROUP_ID:String = "tutorialGroup";
      
      public var gesture:Entity;
      
      public var complete:Signal;
      
      private var _container:DisplayObjectContainer;
      
      private var _stepDatas:Vector.<StepData>;
      
      private var _overlay:Sprite;
      
      private var _currentTextfields:Array;
      
      private var _currentImages:Array;
      
      private var _currentCloses:Array;
      
      private const BLUR:Number = 20;
      
      private const OFFSET:Number = 50;
      
      public function TutorialGroup(param1:DisplayObjectContainer, param2:Vector.<StepData> = null)
      {
         super();
         _container = param1;
         this._stepDatas = param2;
         complete = new Signal(DisplayGroup);
         this.id = "tutorialGroup";
      }
      
      public function createGesture(param1:* = null, param2:Function = null) : void
      {
         gesture = GestureUtils.createGesture(param1,this,_container.parent,Command.create(gestureCreated,param2));
      }
      
      private function gestureCreated(param1:Entity, param2:Function = null) : void
      {
         var _loc5_:Gesture = param1.get(Gesture);
         _loc5_.up.spatialData.rotation = 5;
         _loc5_.up.spatialData.x = 50;
         _loc5_.up.spatialData.y = -25;
         _loc5_.up.spatialData.positionSpatial(_loc5_.animation.get(Spatial));
         _loc5_.down.spatialData.rotation = -20;
         _loc5_.down.spatialData.scaleY = 0.85;
         _loc5_.down.spatialData.x = 0;
         _loc5_.down.spatialData.y = 0;
         addSystem(new ShadowSystem());
         var _loc3_:Shadow = new Shadow();
         _loc3_.offSetX = -30;
         _loc3_.offSetY = 30;
         _loc3_.minAlpha = 0.1;
         _loc3_.maxAlpha = 0.9;
         _loc3_.scaleGrowth = 0.5;
         _loc5_.animation.add(_loc3_);
         var _loc4_:Ripple = new Ripple();
         _loc4_.init(2,0.66,16,8,2,16777215,false);
         _loc5_.ripple = EmitterCreator.create(this,EntityUtils.getDisplayObject(param1),_loc4_,0,0,_loc5_.animation,"ripple",null,false);
         if(Boolean(param2))
         {
            param2();
         }
      }
      
      public function start() : void
      {
         this.parent.pause(false);
         var _loc1_:StepData = _stepDatas.shift();
         _overlay = new Sprite();
         _container.addChild(_overlay);
         SceneUtil.getTimer(this);
         getEntityById("timer").ignoreGroupPause = true;
         drawStep(_loc1_);
      }
      
      public function addStep(param1:StepData) : void
      {
         if(_stepDatas == null)
         {
            _stepDatas = new Vector.<StepData>();
         }
         _stepDatas.push(param1);
      }
      
      private function drawStep(param1:StepData) : void
      {
         var _loc4_:TextField = null;
         var _loc5_:TextStyleData = null;
         var _loc7_:int = 0;
         var _loc3_:GestureData = null;
         SceneUtil.lockInput(this,false,false);
         _currentTextfields = [];
         _currentImages = [];
         _overlay.graphics.clear();
         _overlay.graphics.beginFill(param1.color,param1.alpha);
         _overlay.graphics.drawRect(-50,-50,shellApi.viewportWidth + 50 * 2,shellApi.viewportHeight + 50 * 2);
         if(param1.shapeData)
         {
            for each(var _loc6_:ShapeData in param1.shapeData)
            {
               if(_loc6_.shapeType == "circle")
               {
                  drawCircle(_loc6_,param1);
               }
               else if(_loc6_.shapeType == "rectangle")
               {
                  drawRectangle(_loc6_,param1);
               }
               else if(_loc6_.shapeType == "ellipse")
               {
                  drawEllipse(_loc6_,param1);
               }
               else if(_loc6_.shapeType == "close")
               {
                  ButtonCreator.loadCloseButton(this,_container,closeButtonClicked,"rightCenter",50,50,true,Command.create(closeButtonLoaded,_loc6_));
               }
               if(_loc6_.interaction)
               {
                  _loc6_.interaction.click.addOnce(Command.create(shapeClicked,param1,_loc6_));
               }
               else if(_loc6_.signal)
               {
                  _loc6_.signal.addOnce(Command.create(shapeClicked,param1,_loc6_));
               }
            }
         }
         _overlay.graphics.endFill();
         if(PlatformUtils.isDesktop && param1.useBlur)
         {
            _overlay.filters = [new BlurFilter(20,20)];
         }
         if(param1.imageData)
         {
            for each(var _loc2_:ImageData in param1.imageData)
            {
               _container.addChild(_loc2_.display);
               _loc2_.display.x = _loc2_.xLoc;
               _loc2_.display.y = _loc2_.yLoc;
               _currentImages.push(_loc2_.display);
            }
         }
         if(param1.textData)
         {
            for each(var _loc8_:TextData in param1.textData)
            {
               _loc4_ = new TextField();
               _loc4_.x = _loc8_.location.x;
               _loc4_.y = _loc8_.location.y;
               _loc4_.width = _loc8_.width;
               _loc4_.autoSize = "center";
               _loc4_.embedFonts = true;
               _loc4_.wordWrap = true;
               _loc4_.antiAliasType = "normal";
               _loc4_.mouseEnabled = false;
               _loc4_.htmlText = _loc8_.text;
               _loc5_ = (shellApi.getManager(TextManager) as TextManager).getStyleData("ui",_loc8_.styleId);
               TextUtils.applyStyle(_loc5_,_loc4_);
               _container.addChild(_loc4_);
               _currentTextfields.push(_loc4_);
            }
         }
         if(param1.gestureData)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.gestureData.length)
            {
               _loc3_ = param1.gestureData[_loc7_];
               if(_loc7_ < param1.gestureData.length - 1 && _loc3_.onComplete == null)
               {
                  _loc3_.onComplete = param1.gestureData[_loc7_ + 1];
               }
               _loc7_++;
            }
            GestureUtils.performGesture(gesture,_loc3_);
         }
      }
      
      private function shapeClicked(... rest) : void
      {
         var _loc4_:StepData = null;
         var _loc3_:StepData = rest[rest.length - 2];
         var _loc2_:ShapeData = rest[rest.length - 1];
         clearScreen();
         if(_loc2_.removeLink)
         {
            _loc4_ = getStepById(_loc2_.removeLink);
            if(_loc4_)
            {
               _stepDatas.splice(_stepDatas.indexOf(_loc4_),1);
            }
         }
         if(Boolean(_loc2_.handler))
         {
            _loc2_.handler();
         }
         if(_loc3_.delay > 0)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(_loc3_.delay,1,Command.create(delayDone,_loc2_.clickLink)));
            SceneUtil.lockInput(this);
         }
         else
         {
            delayDone(_loc2_.clickLink);
         }
      }
      
      private function clearScreen() : void
      {
         _overlay.graphics.clear();
         for each(var _loc1_:TextField in _currentTextfields)
         {
            _container.removeChild(_loc1_);
         }
         for each(var _loc2_:DisplayObject in _currentImages)
         {
            _container.removeChild(_loc2_);
         }
         if(_currentCloses)
         {
            for each(var _loc3_:Entity in _currentCloses)
            {
               this.removeEntity(_loc3_);
            }
         }
      }
      
      private function closeButtonLoaded(param1:Entity, param2:ShapeData) : void
      {
         if(_currentCloses == null)
         {
            _currentCloses = [];
         }
         _currentCloses.push(param1);
         param1.get(Display).isStatic = false;
         EntityUtils.position(param1,param2.location.x,param2.location.y - param2.height * 1.5);
      }
      
      private function closeButtonClicked(... rest) : void
      {
         clearScreen();
         onComplete();
      }
      
      private function getStepById(param1:String) : StepData
      {
         for each(var _loc2_:StepData in _stepDatas)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function delayDone(param1:String = null) : void
      {
         var _loc2_:StepData = null;
         if(param1)
         {
            _loc2_ = getStepById(param1);
            if(_loc2_)
            {
               _stepDatas.splice(_stepDatas.indexOf(_loc2_),1);
            }
         }
         else if(_stepDatas.length > 0)
         {
            _loc2_ = _stepDatas.shift();
         }
         if(_loc2_)
         {
            drawStep(_loc2_);
         }
         else
         {
            onComplete();
         }
      }
      
      private function drawRectangle(param1:ShapeData, param2:StepData) : void
      {
         var _loc5_:Sprite = null;
         var _loc4_:Entity = null;
         var _loc3_:Interaction = null;
         _overlay.graphics.drawRect(param1.location.x,param1.location.y,param1.width,param1.height);
         if(!param1.interaction && !param1.signal)
         {
            _loc5_ = new Sprite();
            _loc5_.graphics.beginFill(16777215,0.01);
            _loc5_.graphics.drawRect(param1.location.x,param1.location.y,param1.width,param1.height);
            _loc5_.graphics.endFill();
            _overlay.addChild(_loc5_);
            _loc4_ = EntityUtils.createSpatialEntity(this,_loc5_);
            _loc4_.ignoreGroupPause = true;
            _loc3_ = InteractionCreator.addToEntity(_loc4_,["click"]);
            _loc3_.click.addOnce(Command.create(shapeClicked,param2,param1));
            ToolTipCreator.addToEntity(_loc4_);
         }
      }
      
      private function drawCircle(param1:ShapeData, param2:StepData) : void
      {
         var _loc4_:Sprite = null;
         var _loc3_:Entity = null;
         _overlay.graphics.drawCircle(param1.location.x,param1.location.y,param1.width);
         if(!param1.interaction && !param1.signal)
         {
            _loc4_ = new Sprite();
            _loc4_.graphics.beginFill(16777215,0.01);
            _loc4_.graphics.drawCircle(param1.location.x,param1.location.y,param1.width);
            _loc4_.graphics.endFill();
            _overlay.addChild(_loc4_);
            _loc3_ = EntityUtils.createSpatialEntity(this,_loc4_,_overlay);
            _loc3_.ignoreGroupPause = true;
            InteractionCreator.addToEntity(_loc3_,["click"]);
            _loc3_.get(Interaction).click.addOnce(Command.create(shapeClicked,param2,param1));
            ToolTipCreator.addToEntity(_loc3_);
         }
      }
      
      private function drawEllipse(param1:ShapeData, param2:StepData) : void
      {
         var _loc4_:Sprite = null;
         var _loc3_:Entity = null;
         _overlay.graphics.drawEllipse(param1.location.x,param1.location.y,param1.width,param1.height);
         if(!param1.interaction && !param1.signal)
         {
            _loc4_ = new Sprite();
            _loc4_.graphics.beginFill(16777215,0.01);
            _loc4_.graphics.drawEllipse(param1.location.x,param1.location.y,param1.width,param1.height);
            _loc4_.graphics.endFill();
            _overlay.addChild(_loc4_);
            _loc3_ = EntityUtils.createSpatialEntity(this,_loc4_,_overlay);
            _loc3_.ignoreGroupPause = true;
            InteractionCreator.addToEntity(_loc3_,["click"]);
            _loc3_.get(Interaction).click.addOnce(Command.create(shapeClicked,param2,param1));
            ToolTipCreator.addToEntity(_loc3_);
         }
      }
      
      private function onComplete() : void
      {
         if(gesture)
         {
            GestureUtils.stop(gesture);
         }
         SceneUtil.lockInput(this,false,false);
         _stepDatas = null;
         _container.removeChild(_overlay);
         this.parent.unpause();
         complete.dispatch(this);
      }
   }
}

