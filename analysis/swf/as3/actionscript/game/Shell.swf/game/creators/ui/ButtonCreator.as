package game.creators.ui
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.entity.BitmapTimelineCreator;
   import game.data.ui.ButtonSpec;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.systems.ui.ButtonSystem;
   import game.ui.elements.BasicButton;
   import game.ui.elements.MultiStateButton;
   import game.ui.elements.MultiStateToggleButton;
   import game.ui.elements.StandardButton;
   import game.util.DataUtils;
   import game.util.DisplayPositionUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   import org.osflash.signals.natives.NativeSignal;
   
   public class ButtonCreator
   {
      
      public static const ORIENT_CENTERED:String = "centered";
      
      public static const ORIENT_TOPLEFT:String = "topLeft";
      
      public static const ORIENT_BOTTOM_CENTERED:String = "bottom_centered";
      
      public static const BACK_BUTTON:String = "ui/general/backButton.swf";
      
      public static const CLOSE_BUTTON:String = "ui/general/closeButton.swf";
      
      public static const FONT_DEFAULT:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
      
      public function ButtonCreator()
      {
         super();
      }
      
      public static function createBasicButton(param1:DisplayObjectContainer, param2:Array = null, param3:Group = null, param4:Function = null) : BasicButton
      {
         var _loc6_:String = null;
         var _loc7_:NativeSignal = null;
         var _loc5_:BasicButton = new BasicButton();
         _loc5_.displayObject = param1;
         _loc5_.displayObject.mouseEnabled = true;
         if(!param2)
         {
            param2 = ["click"];
         }
         InteractionCreator.addToUIElement(_loc5_,param2);
         if(param3 != null)
         {
            param3.addElement(_loc5_);
         }
         if(param4 != null)
         {
            _loc6_ = param2[0];
            _loc7_ = _loc5_[_loc6_] as NativeSignal;
            _loc7_.add(Command.create(param4,_loc5_));
         }
         return _loc5_;
      }
      
      public static function createStandardButton(param1:DisplayObjectContainer, param2:Function = null, param3:DisplayObjectContainer = null, param4:Group = null, param5:Array = null) : StandardButton
      {
         var _loc6_:StandardButton = new StandardButton();
         _loc6_.displayObject = param1;
         _loc6_.displayObject.mouseEnabled = true;
         if(null != param3)
         {
            param3.addChild(param1);
         }
         ButtonCreator.configureButton(_loc6_,param4,param2,param5);
         return _loc6_;
      }
      
      public static function createMultiStateButton(param1:DisplayObjectContainer, param2:Function = null, param3:DisplayObjectContainer = null, param4:Group = null, param5:Array = null) : MultiStateButton
      {
         var _loc6_:MultiStateButton = new MultiStateButton(param1 as MovieClip);
         _loc6_.displayObject = param1;
         _loc6_.displayObject.mouseEnabled = true;
         if(null != param3)
         {
            param3.addChild(param1);
         }
         ButtonCreator.configureButton(_loc6_,param4,param2,param5);
         return _loc6_;
      }
      
      public static function createMultiStateToggleButton(param1:DisplayObjectContainer, param2:Function = null, param3:DisplayObjectContainer = null, param4:Group = null, param5:Array = null) : MultiStateToggleButton
      {
         var _loc6_:MultiStateToggleButton = new MultiStateToggleButton(param1 as MovieClip);
         _loc6_.displayObject = param1;
         param1.mouseEnabled = true;
         if(null != param3)
         {
            param3.addChild(param1);
         }
         ButtonCreator.configureButton(_loc6_,param4,param2,param5);
         return _loc6_;
      }
      
      private static function configureButton(param1:StandardButton, param2:Group = null, param3:Function = null, param4:Array = null) : void
      {
         if(param1.displayObject)
         {
            param1.displayObject.mouseChildren = false;
         }
         if(null != param2)
         {
            param2.addElement(param1);
         }
         ButtonCreator.createButtonInteraction(param1,param4);
         if(null != param3)
         {
            param1.click.add(param3);
         }
      }
      
      public static function loadStandardButton(param1:String, param2:Group, param3:ButtonSpec, param4:Function = null) : StandardButton
      {
         var _loc5_:StandardButton = new StandardButton();
         param2.shellApi.loadFile(param2.shellApi.assetPrefix + param1,ButtonCreator.onStandardButtonLoaded,_loc5_,param3,param4);
         param2.addElement(_loc5_);
         return _loc5_;
      }
      
      public static function onStandardButtonLoaded(param1:DisplayObjectContainer, param2:StandardButton, param3:ButtonSpec, param4:Function = null) : void
      {
         param2.displayObject = MovieClip(param1)["content"] ? MovieClip(param1).content : param1;
         param2.displayObject.mouseEnabled = true;
         if(param3.container)
         {
            param3.container.addChild(param2.displayObject);
         }
         if(param3.position)
         {
            param2.setPosition(param3.position.x,param3.position.y);
         }
         ButtonCreator.createButtonInteraction(param2,param3.interactions);
         if(param3.clickHandler != null)
         {
            if(param2.click && !param2.up)
            {
               param2.click.add(param3.clickHandler);
            }
            if(param2.up)
            {
               param2.up.add(param3.clickHandler);
            }
         }
         if(param3.pressAction != null)
         {
            BasicButton.addPressAction(param2,param3.pressAction);
         }
         if(param4 != null)
         {
            param4();
         }
      }
      
      public static function loadMultiStateButton(param1:String, param2:ButtonSpec) : MultiStateButton
      {
         var _loc3_:MultiStateButton = new MultiStateButton();
         param2.parentGroup.shellApi.loadFile(param2.parentGroup.shellApi.assetPrefix + param1,ButtonCreator.onMultiStateButtonLoaded,_loc3_,param2);
         param2.parentGroup.addElement(_loc3_);
         return _loc3_;
      }
      
      private static function onMultiStateButtonLoaded(param1:MovieClip, param2:MultiStateButton, param3:ButtonSpec) : void
      {
         param2.displayObject = param1.content;
         param2.displayObject.mouseEnabled = true;
         param2.faces = param1.content;
         if(param3.container)
         {
            param3.container.addChild(param1);
         }
         if(param3.position)
         {
            param2.setPosition(param3.position.x,param3.position.y);
         }
         ButtonCreator.createButtonInteraction(param2,param3.interactions);
         if(param3.clickHandler != null)
         {
            param2.click.add(param3.clickHandler);
         }
         if(param3.pressAction != null)
         {
            BasicButton.addPressAction(param2,param3.pressAction);
         }
      }
      
      public static function loadCloseButton(param1:DisplayGroup, param2:DisplayObjectContainer = null, param3:Function = null, param4:String = "", param5:int = 50, param6:int = 50, param7:Boolean = true, param8:Function = null) : Entity
      {
         var _loc9_:ButtonSpec = new ButtonSpec();
         if(param4 == "")
         {
            param4 = "topRight";
         }
         if(param7)
         {
            _loc9_.position = DisplayPositionUtils.getPosition(param4,param1.shellApi.viewportWidth,param1.shellApi.viewportHeight,param5,param6);
         }
         else
         {
            _loc9_.position = DisplayPositionUtils.getPosition(param4,param2.width,param2.height,param5,param6);
         }
         _loc9_.clickHandler = param3;
         _loc9_.container = param2;
         return ButtonCreator.loadButtonEntityFromSpec("ui/general/closeButton.swf",param1,_loc9_,param8);
      }
      
      public static function createButtonEntity(param1:DisplayObjectContainer, param2:Group, param3:Function = null, param4:DisplayObjectContainer = null, param5:Array = null, param6:String = null, param7:Boolean = true, param8:Boolean = false, param9:Number = 1) : Entity
      {
         var _loc10_:Entity = new Entity();
         ButtonCreator.assignButtonEntity(_loc10_,param1,param2,param3,param4,param5,param6,param7,param8,param9);
         param2.addEntity(_loc10_);
         param2.addSystem(new ButtonSystem());
         return _loc10_;
      }
      
      public static function loadButtonEntity(param1:String, param2:Group, param3:Function = null, param4:DisplayObjectContainer = null, param5:Array = null, param6:Function = null, param7:String = null, param8:Boolean = true, param9:Boolean = false, param10:Number = 1) : Entity
      {
         var _loc12_:Entity = new Entity();
         var _loc11_:ButtonSpec = new ButtonSpec();
         _loc11_.clickHandler = param3;
         _loc11_.container = param4;
         _loc11_.interactions = param5;
         _loc11_.cursorType = param7;
         _loc11_.isStatic = param8;
         _loc11_.bitmap = param9;
         _loc11_.bitmapScale = param10;
         return ButtonCreator.loadButtonEntityFromSpec(param1,param2,_loc11_,param6);
      }
      
      public static function loadButtonEntityFromSpec(param1:String, param2:Group, param3:ButtonSpec, param4:Function = null) : Entity
      {
         var _loc5_:Entity = new Entity();
         param2.shellApi.loadFile(param2.shellApi.assetPrefix + param1,ButtonCreator.onButtonEntityLoaded,_loc5_,param2,param3,param4);
         param2.addEntity(_loc5_);
         param2.addSystem(new ButtonSystem());
         return _loc5_;
      }
      
      private static function onButtonEntityLoaded(param1:DisplayObjectContainer, param2:Entity, param3:Group, param4:ButtonSpec, param5:Function = null) : void
      {
         if(param1.hasOwnProperty("content"))
         {
            param1 = MovieClip(param1).content;
         }
         param4.displayObject = param1;
         if(param4.position != null)
         {
            param1.x = param4.position.x;
            param1.y = param4.position.y;
         }
         createButtonEntityFromSpec(param4,param3,param2);
         if(param5 != null)
         {
            param5(param2);
         }
      }
      
      public static function createButtonEntityFromSpec(param1:ButtonSpec, param2:Group, param3:Entity = null) : Entity
      {
         if(param3)
         {
            assignButtonEntity(param3,param1.displayObject,param2,param1.clickHandler,param1.container,param1.interactions,param1.cursorType,param1.isStatic,param1.bitmap,param1.bitmapScale);
         }
         else
         {
            param3 = createButtonEntity(param1.displayObject,param2,param1.clickHandler,param1.container,param1.interactions,param1.cursorType,param1.isStatic,param1.bitmap,param1.bitmapScale);
         }
         return param3;
      }
      
      public static function assignButtonEntity(param1:Entity, param2:DisplayObjectContainer, param3:Group = null, param4:Function = null, param5:DisplayObjectContainer = null, param6:Array = null, param7:String = null, param8:Boolean = true, param9:Boolean = false, param10:Number = 1) : Entity
      {
         var _loc14_:Interaction = null;
         var _loc15_:String = null;
         var _loc11_:Display = param1.get(Display);
         if(!_loc11_)
         {
            _loc11_ = new Display(param2,param5);
            param1.add(_loc11_);
         }
         _loc11_.isStatic = param8;
         if(!param1.has(Spatial))
         {
            param1.add(new Spatial());
         }
         if(!param9)
         {
            TimelineUtils.convertClip(MovieClip(param2),param3,param1);
         }
         else
         {
            BitmapTimelineCreator.convertToBitmapTimeline(param1,null,true,null,param10);
            if(param3)
            {
               param3.addSystem(new BitmapSequenceSystem());
            }
         }
         Timeline(param1.get(Timeline)).playing = false;
         _loc11_.displayObject.mouseEnabled = true;
         if(!param6)
         {
            param6 = ["up","over","down","out","click"];
         }
         if(MovieClip(param2).hit)
         {
            _loc14_ = InteractionCreator.addToEntity(param1,param6,MovieClip(param2).hit);
         }
         else
         {
            _loc14_ = InteractionCreator.addToEntity(param1,param6,_loc11_.displayObject);
            _loc11_.displayObject.mouseChildren = false;
         }
         var _loc13_:Button = new Button();
         param1.add(_loc13_);
         var _loc12_:int = 0;
         while(_loc12_ < param6.length)
         {
            _loc15_ = param6[_loc12_];
            Signal(_loc14_[_loc15_]).add(_loc13_[_loc15_ + "Handler"]);
            _loc12_++;
         }
         if(param4 != null)
         {
            _loc14_.click.add(param4);
         }
         param7 = !DataUtils.validString(param7) ? "click" : param7;
         if(param7 != "none")
         {
            ToolTipCreator.addUIRollover(param1,param7);
         }
         if(param3)
         {
            param3.addSystem(new ButtonSystem());
         }
         return param1;
      }
      
      public static function createButtonInteraction(param1:StandardButton, param2:Array = null) : void
      {
         var _loc4_:String = null;
         var _loc5_:NativeSignal = null;
         if(!param2)
         {
            param2 = ["click","up","over","down","out"];
         }
         InteractionCreator.addToUIElement(param1,param2);
         var _loc3_:int = 0;
         _loc3_;
         while(_loc3_ < param2.length)
         {
            _loc4_ = param2[_loc3_];
            _loc5_ = param1[_loc4_];
            _loc5_.add(param1[_loc4_ + "Handler"]);
            _loc3_++;
         }
         param1.state = "up";
      }
      
      public static function addLabel(param1:DisplayObjectContainer, param2:String, param3:TextFormat = null, param4:String = "") : TextField
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:TextField = new TextField();
         _loc7_.embedFonts = true;
         _loc7_.antiAliasType = "normal";
         _loc7_.text = param2;
         param3 = param3 ? param3 : FONT_DEFAULT;
         _loc7_.setTextFormat(param3);
         _loc7_.autoSize = "center";
         param4 = param4 == "" ? "topLeft" : param4;
         _loc7_.x = 0;
         _loc7_.y = 0;
         if(param4 == "topLeft")
         {
            _loc5_ = param1.width / param1.scaleX - _loc7_.width;
            _loc6_ = param1.height / param1.scaleY - _loc7_.height;
            _loc7_.x = _loc5_ * 0.5;
            _loc7_.y = _loc6_ * 0.5;
         }
         else if(param4 == "centered")
         {
            _loc7_.x -= _loc7_.width * 0.5;
            _loc7_.y -= _loc7_.height * 0.5;
         }
         else if(param4 == "bottom_centered")
         {
            _loc7_.x -= _loc7_.width * 0.5;
            _loc7_.y = param1.height / param1.scaleY * 0.5;
         }
         _loc7_.mouseEnabled = false;
         param1.addChild(_loc7_);
         return _loc7_;
      }
   }
}

