package game.scenes.lands.shared.ui.panes
{
   import engine.components.Audio;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import game.scenes.lands.shared.classes.ObjectIconPair;
   import game.scenes.lands.shared.groups.LandUIGroup;
   
   public class LevelUpPane extends LandPane
   {
      
      private var iconSize:int = 64;
      
      private var iconPane:MovieClip;
      
      private var icons:Vector.<Shape>;
      
      public function LevelUpPane(clip:MovieClip, group:LandUIGroup)
      {
         super(clip,group);
         this.iconPane = clip.iconPane;
         this.icons = new Vector.<Shape>();
         this.makeButton(this.clipPane.btnClose,this.onCloseClick,2);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeIcons();
      }
      
      private function onCloseClick(e:MouseEvent) : void
      {
         var i:int = 0;
         super.hide();
         for(i = this.icons.length - 1; i >= 0; )
         {
            this.iconPane.removeChild(this.icons[i]);
            i--;
         }
         this.icons.length = 0;
         this.myGroup.hideHelpfulHint();
      }
      
      private function removeIcons() : void
      {
         var i:int = 0;
         for(i = this.icons.length - 1; i >= 0; )
         {
            this.iconPane.removeChild(this.icons[i]);
            i--;
         }
         this.icons.length = 0;
      }
      
      public function showLevelUp(newLevel:int, unlocked:Vector.<ObjectIconPair>) : void
      {
         var shape:Shape = null;
         var pair:ObjectIconPair = null;
         var i:int = 0;
         (this.myGroup.landGroup.gameEntity.get(Audio) as Audio).playCurrentAction("level_up");
         var fld:TextField = this.clipPane.fldLevel;
         fld.text = newLevel.toString();
         var len:Number = unlocked.length;
         if(len <= 0)
         {
            return;
         }
         if(this.icons.length > 0)
         {
            this.removeIcons();
         }
         var rowIcons:int = Math.floor((this.iconPane.width + 4) / (this.iconSize + 4));
         var x:Number = 0;
         var y:Number = 0;
         for(i = len - 1; i >= 0; )
         {
            shape = new Shape();
            shape.x = x;
            shape.y = y;
            x += this.iconSize + 4;
            if(x >= this.iconPane.width)
            {
               x = 0;
               y += this.iconSize + 4;
            }
            pair = unlocked[i];
            pair.draw(shape,this.iconSize);
            this.iconPane.addChild(shape);
            this.icons.push(shape);
            i--;
         }
         this.myGroup.showHelpfulHint(newLevel);
         this.show();
      }
   }
}

