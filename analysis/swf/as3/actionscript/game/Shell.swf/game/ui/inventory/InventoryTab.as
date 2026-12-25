package game.ui.inventory
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.ui.elements.TabElement;
   import game.util.TextUtils;
   
   public class InventoryTab extends TabElement
   {
      
      public function InventoryTab(param1:String = "", param2:String = "")
      {
         super();
         super.id = param1;
         super.title = param2;
      }
      
      override public function init() : void
      {
         var _loc1_:TextField = MovieClip(super.displayObject).tabText.tf;
         _loc1_ = TextUtils.refreshText(_loc1_);
         _loc1_.embedFonts = true;
         _loc1_.defaultTextFormat = new TextFormat("CreativeBlock BB",37,16777215);
         _loc1_.text = super.title;
         MovieClip(super.displayObject).icon.gotoAndStop(super.id);
      }
   }
}

