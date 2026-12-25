package game.creators.ui
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.ui.TextDisplay;
   import game.systems.ui.TextDisplaySystem;
   
   public class TextDisplayCreator
   {
      
      public function TextDisplayCreator()
      {
         super();
      }
      
      public static function createInputText(param1:Group, param2:DisplayObjectContainer, param3:String = "", param4:TextFormat = null, param5:Number = 0, param6:Number = 0, param7:String = "none") : Entity
      {
         var _loc12_:Entity = new Entity();
         var _loc11_:Spatial = new Spatial();
         var _loc9_:Number = 1.5;
         _loc11_.scaleX = _loc11_.scaleY = _loc9_;
         _loc11_.x = param5;
         _loc11_.y = param6;
         var _loc10_:Display = new Display(new MovieClip(),param2);
         var _loc8_:TextDisplay = new TextDisplay();
         _loc10_.displayObject.addChild(_loc8_.tf);
         if(param4 == null)
         {
            _loc8_.tf.defaultTextFormat = new TextFormat("CreativeBlock BB",14,14017023);
         }
         else
         {
            _loc8_.tf.defaultTextFormat = param4;
         }
         _loc8_.tf.embedFonts = true;
         _loc8_.tf.type = "dynamic";
         _loc8_.tf.selectable = false;
         _loc8_.tf.autoSize = param7;
         _loc8_.tf.wordWrap = true;
         _loc8_.tf.multiline = true;
         _loc8_.queue += param3;
         _loc12_.add(new Sleep());
         _loc12_.add(_loc10_);
         _loc12_.add(_loc11_);
         _loc12_.add(_loc8_);
         param1.addSystem(new TextDisplaySystem(),2);
         param1.addEntity(_loc12_);
         return _loc12_;
      }
      
      public static function create(param1:Group, param2:DisplayObjectContainer, param3:String = "", param4:TextFormat = null, param5:Number = 0, param6:Number = 0, param7:String = "none") : Entity
      {
         var _loc12_:Entity = new Entity();
         var _loc11_:Spatial = new Spatial();
         var _loc9_:Number = 1.5;
         _loc11_.scaleX = _loc11_.scaleY = _loc9_;
         _loc11_.x = param5;
         _loc11_.y = param6;
         var _loc10_:Display = new Display(new MovieClip(),param2);
         MovieClip(_loc10_.displayObject).mouseEnabled = false;
         MovieClip(_loc10_.displayObject).mouseChildren = false;
         var _loc8_:TextDisplay = new TextDisplay();
         _loc10_.displayObject.addChild(_loc8_.tf);
         if(param4 == null)
         {
            _loc8_.tf.defaultTextFormat = new TextFormat("CreativeBlock BB",14,14017023);
         }
         else
         {
            _loc8_.tf.defaultTextFormat = param4;
         }
         _loc8_.tf.embedFonts = true;
         _loc8_.tf.type = "dynamic";
         _loc8_.tf.selectable = false;
         _loc8_.tf.autoSize = param7;
         _loc8_.tf.wordWrap = true;
         _loc8_.tf.multiline = true;
         _loc8_.queue += param3;
         _loc12_.add(new Sleep());
         _loc12_.add(_loc10_);
         _loc12_.add(_loc11_);
         _loc12_.add(_loc8_);
         param1.addSystem(new TextDisplaySystem(),2);
         param1.addEntity(_loc12_);
         return _loc12_;
      }
   }
}

