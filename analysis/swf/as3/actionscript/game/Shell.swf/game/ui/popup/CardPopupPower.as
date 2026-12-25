package game.ui.popup
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.ui.hud.Hud;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class CardPopupPower extends Popup
   {
      
      public function CardPopupPower()
      {
         super();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = false;
         Popup(super.shellApi.groupManager.getGroupById("inventory")).hide(true);
         Hud(super.getGroupById("hud")).hideDarken(true);
         super.groupPrefix = "";
         super.init(param1);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      override public function loaded() : void
      {
         var _loc1_:Number = NaN;
         var _loc3_:Number = NaN;
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         var _loc2_:Entity = TimelineUtils.convertClip(super.screen.content,this);
         TimelineUtils.onLabel(_loc2_,"ending",super.endPopupAnim);
         if(!isNaN(super.data.offsetX) && !isNaN(super.data.offsetY))
         {
            _loc1_ = super.shellApi.offsetX(super.shellApi.player.get(Spatial).x);
            _loc3_ = super.shellApi.offsetY(super.shellApi.player.get(Spatial).y);
            if(super.data.alignDirection)
            {
               if(super.shellApi.player.get(Spatial).scaleX > 0)
               {
                  super.screen.content.x = _loc1_ - super.data.offsetX;
               }
               else
               {
                  super.screen.content.x = _loc1_ + super.data.offsetX;
               }
            }
            else
            {
               super.screen.content.x = _loc1_ + super.data.offsetX;
            }
            super.screen.content.y = _loc3_ + super.data.offsetY;
         }
         SceneUtil.lockInput(this,true);
         super.loaded();
      }
   }
}

