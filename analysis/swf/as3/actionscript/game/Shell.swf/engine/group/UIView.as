package engine.group
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.managers.LayoutManager;
   import game.util.AudioUtils;
   import game.util.DataUtils;
   import game.util.DisplayAlignment;
   import game.util.DisplayPositionUtils;
   
   public class UIView extends DisplayGroup
   {
      
      private var _screen:DisplayObjectContainer;
      
      public var screenAsset:String;
      
      private var _previousDefaultCursor:String;
      
      protected var _defaultCursor:String = "arrow";
      
      [Inject]
      public var layout:LayoutManager;
      
      public function UIView(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      override public function load() : void
      {
         if(DataUtils.validString(this.screenAsset))
         {
            super.loadFiles(new Array(this.screenAsset),false,true,this.loaded);
         }
      }
      
      public function letterbox(param1:DisplayObject, param2:Rectangle = null, param3:Boolean = true) : void
      {
         var _loc5_:Shape = null;
         var _loc4_:Rectangle = new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight);
         param2 = DisplayAlignment.fitAndAlign(param1,_loc4_,param2);
         if(param3)
         {
            _loc5_ = new Shape();
            _loc5_.graphics.beginFill(0);
            _loc5_.graphics.drawRect(_loc4_.x,_loc4_.y,_loc4_.width,_loc4_.height);
            _loc5_.graphics.drawRect(param2.x,param2.y,param2.width,param2.height);
            _loc5_.graphics.endFill();
            this.screen.addChild(_loc5_);
         }
      }
      
      override public function loaded() : void
      {
         setupScreen();
         super.loaded();
      }
      
      protected function setupScreen() : void
      {
         if(_screen == null)
         {
            if(DataUtils.validString(this.screenAsset))
            {
               _screen = super.getAsset(this.screenAsset,true) as MovieClip;
               super.groupContainer.addChild(_screen);
            }
         }
      }
      
      override public function destroy() : void
      {
         _screen = null;
         super.destroy();
      }
      
      public function pinToEdge(param1:DisplayObjectContainer = null, param2:String = "", param3:Number = 0, param4:Number = 0) : void
      {
         if(shellApi.viewportWidth && shellApi.viewportHeight)
         {
            param1 = param1 ? param1 : super.groupContainer;
            param2 = DataUtils.validString(param2) ? param2 : "center";
            DisplayPositionUtils.position(param1,param2,super.shellApi.viewportWidth,super.shellApi.viewportHeight,param3,param4);
         }
         else
         {
            trace("Error :: UIView :: pinToEdge :: viewport has not been defined.");
         }
      }
      
      public function pinToEdgeAbsolute(param1:DisplayObjectContainer = null, param2:String = "", param3:Number = 0, param4:Number = 0) : void
      {
         if(shellApi.viewportWidth && shellApi.viewportHeight)
         {
            param1 = param1 ? param1 : super.groupContainer;
            param2 = DataUtils.validString(param2) ? param2 : "center";
            DisplayPositionUtils.positionAbsolute(param1,param2,super.shellApi.viewportWidth,super.shellApi.viewportHeight,param3,param4);
         }
         else
         {
            trace("Error :: UIView :: pinToEdge :: viewport has not been defined.");
         }
      }
      
      public function getEdgePosition(param1:String, param2:Number = 0, param3:Number = 0) : Point
      {
         if(shellApi.viewportWidth && shellApi.viewportHeight)
         {
            return DisplayPositionUtils.getPosition(param1,super.shellApi.viewportWidth,super.shellApi.viewportHeight,param2,param3);
         }
         trace("Error :: UIView :: getEdgePosition :: viewport has not been defined.");
         return null;
      }
      
      public function fitToDimensions(param1:DisplayObject, param2:Boolean = false, param3:Number = NaN, param4:Number = NaN, param5:Boolean = true) : void
      {
         if(isNaN(param3))
         {
            param3 = super.shellApi.viewportWidth;
         }
         if(isNaN(param4))
         {
            param4 = super.shellApi.viewportHeight;
         }
         if(param2)
         {
            param1.width = param3;
            param1.height = param4;
         }
         else
         {
            DisplayPositionUtils.fitToDimensions(param1,param3,param4,param5);
         }
      }
      
      public function fitToSingleDimension(param1:DisplayObject, param2:Boolean = true, param3:Number = NaN) : void
      {
         if(isNaN(param3))
         {
            param3 = param2 ? super.shellApi.viewportWidth : super.shellApi.viewportHeight;
         }
         DisplayPositionUtils.fitToSingleDimension(param1,param3,param2);
      }
      
      public function fillDimensions(param1:DisplayObject, param2:Number = NaN, param3:Number = NaN) : void
      {
         if(isNaN(param2))
         {
            param2 = super.shellApi.viewportWidth;
         }
         if(isNaN(param3))
         {
            param3 = super.shellApi.viewportHeight;
         }
         DisplayPositionUtils.fillDimensions(param1,param2,param3);
      }
      
      public function updateDefaultCursor(param1:Boolean = false) : void
      {
         if(_defaultCursor != null)
         {
            if(param1)
            {
               super.shellApi.defaultCursor = _previousDefaultCursor;
            }
            else
            {
               _previousDefaultCursor = super.shellApi.defaultCursor;
               super.shellApi.defaultCursor = _defaultCursor;
            }
         }
      }
      
      public function centerWithinDimensions(param1:DisplayObject, param2:Number = NaN, param3:Number = NaN) : void
      {
         if(isNaN(param2))
         {
            param2 = super.shellApi.viewportWidth;
         }
         if(isNaN(param3))
         {
            param3 = super.shellApi.viewportHeight;
         }
         DisplayPositionUtils.centerWithinDimensions(param1,param2,param3,param1.width,param1.height);
      }
      
      public function playClick(... rest) : void
      {
         AudioUtils.play(this,"effects/" + "ui_button_click.mp3");
      }
      
      public function playCancel(... rest) : void
      {
         AudioUtils.play(this,"effects/" + "ui_close_cancel.mp3");
      }
      
      public function get screen() : *
      {
         return _screen;
      }
      
      public function set screen(param1:*) : void
      {
         _screen = param1;
      }
   }
}

