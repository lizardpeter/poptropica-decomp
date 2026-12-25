package game.ui.screenCapture
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import game.util.TextUtils;
   
   public class CaptionData extends Sprite
   {
      
      public var alignX:Number;
      
      public var alignY:Number;
      
      public var tf:TextField;
      
      public function CaptionData(param1:String, param2:String, param3:Number = 0.5, param4:Number = 1)
      {
         super();
         this.alignX = param3;
         this.alignY = param4;
         var _loc5_:TextField = new TextField();
         _loc5_.autoSize = "left";
         _loc5_.text = param1;
         _loc5_.x = -_loc5_.width * param3;
         _loc5_.y = -_loc5_.height * param4 + _loc5_.height * 0.3;
         _loc5_ = TextUtils.refreshText(_loc5_,param2);
         addChild(_loc5_);
      }
   }
}

