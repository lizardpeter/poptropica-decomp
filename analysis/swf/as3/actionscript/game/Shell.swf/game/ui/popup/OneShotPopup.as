package game.ui.popup
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.util.DisplayUtils;
   
   public class OneShotPopup extends Popup
   {
      
      public var content:MovieClip;
      
      public var fill:Boolean;
      
      public function OneShotPopup(param1:DisplayObjectContainer = null, param2:String = null, param3:String = null, param4:Boolean = true)
      {
         this.fill = param4;
         super(param1);
         configData(param2,param3);
      }
      
      public function configData(param1:String = null, param2:String = null) : void
      {
         if(param1 != null)
         {
            screenAsset = param1;
         }
         if(param2 != null)
         {
            groupPrefix = param2;
         }
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         if(data != null)
         {
            if(data.hasOwnProperty("screenAsset"))
            {
               screenAsset = data["screenAsset"];
            }
            if(data.hasOwnProperty("groupPrefix"))
            {
               groupPrefix = data["groupPrefix"];
            }
         }
         super.darkenBackground = true;
         super.darkenAlpha = 0.66;
         super.init(param1);
         load();
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset(screenAsset) as MovieClip;
         content = screen.content as MovieClip;
         if(fill)
         {
            DisplayUtils.fitDisplayToScreen(this,content);
         }
         else
         {
            layout.centerUI(content);
         }
         super.loaded();
         super.loadCloseButton();
      }
   }
}

