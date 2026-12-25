package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.ui.hud.Hud;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class CardAnimPower extends Popup
   {
      
      public function CardAnimPower()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = false;
         Popup(super.shellApi.groupManager.getGroupById("inventory")).hide(true);
         Hud(super.getGroupById("hud")).hideDarken(true);
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      override public function loaded() : void
      {
         var playerX:Number = NaN;
         var playerY:Number = NaN;
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         var vTimeline:Entity = TimelineUtils.convertClip(super.screen.content,this);
         TimelineUtils.onLabel(vTimeline,"ending",super.endPopupAnim);
         if(!isNaN(super.data.offsetX) && !isNaN(super.data.offsetY))
         {
            playerX = super.shellApi.offsetX(super.shellApi.player.get(Spatial).x);
            playerY = super.shellApi.offsetY(super.shellApi.player.get(Spatial).y);
            if(super.data.alignDirection)
            {
               if(super.shellApi.player.get(Spatial).scaleX > 0)
               {
                  super.screen.content.x = playerX - super.data.offsetX;
               }
               else
               {
                  super.screen.content.x = playerX + super.data.offsetX;
               }
            }
            else
            {
               super.screen.content.x = playerX + super.data.offsetX;
            }
            super.screen.content.y = playerY + super.data.offsetY;
         }
         SceneUtil.lockInput(this,true);
         super.loaded();
      }
   }
}

