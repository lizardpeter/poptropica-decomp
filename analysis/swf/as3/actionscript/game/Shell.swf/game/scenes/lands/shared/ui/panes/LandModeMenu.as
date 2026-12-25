package game.scenes.lands.shared.ui.panes
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.scenes.lands.LandsEvents;
   import game.scenes.lands.shared.groups.LandUIGroup;
   
   public class LandModeMenu extends LandPane
   {
      
      private var selectedBtn:MovieClip;
      
      public function LandModeMenu(pane:MovieClip, group:LandUIGroup)
      {
         super(pane,group);
         this.init();
      }
      
      private function init() : void
      {
         this.makeButton(this.clipPane.btnExplore,this.onClickMode,2,"Explore");
         this.makeButton(this.clipPane.btnMine,this.onClickMode,2,"Mine");
         this.makeButton(this.clipPane.btnCreate,this.onClickMode,2,"Create");
         this.makeButton(this.clipPane.btnRealms,this.onRealmsClicked,2,"Realms");
         this.selectedBtn = this.clipPane.btnExplore;
         this.selectedBtn.hilite.visible = true;
         this.myGroup.onUIModeChanged.add(this.onUIModeChanged);
      }
      
      public function setPublicMode() : void
      {
         this.lockButton(this.clipPane.btnCreate);
         this.lockButton(this.clipPane.btnMine);
      }
      
      public function setPrivateMode() : void
      {
         this.unlockButton(this.clipPane.btnCreate);
         this.unlockButton(this.clipPane.btnMine);
      }
      
      private function lockButton(btn:MovieClip) : void
      {
         var bitmap:Bitmap = null;
         btn.mouseEnabled = false;
         if(btn.getChildByName("lockIcon") == null)
         {
            bitmap = new Bitmap(this.myGroup.lockBitmap);
            bitmap.name = "lockIcon";
            bitmap.x = -bitmap.width / 2;
            bitmap.y = -bitmap.height / 2 - 4;
            btn.addChild(bitmap);
         }
      }
      
      private function unlockButton(btn:MovieClip) : void
      {
         var lock:DisplayObject = btn.getChildByName("lockIcon");
         if(lock != null)
         {
            btn.removeChild(lock);
         }
         btn.mouseEnabled = true;
      }
      
      public function onUIModeChanged(mode:uint) : void
      {
         this.selectedBtn.hilite.visible = false;
         if(mode == 4)
         {
            this.selectedBtn = this.clipPane.btnCreate;
         }
         else if(mode == 2)
         {
            this.selectedBtn = this.clipPane.btnMine;
         }
         else
         {
            if(mode != 1)
            {
               return;
            }
            this.selectedBtn = this.clipPane.btnExplore;
         }
         this.selectedBtn.hilite.visible = true;
      }
      
      public function deselectCurMode() : void
      {
         this.selectedBtn.hilite.visible = false;
      }
      
      public function getEditButton() : MovieClip
      {
         return this.clipPane.btnCreate;
      }
      
      private function onRealmsClicked(e:MouseEvent) : void
      {
         this.myGroup.shellApi.track("Clicked","RealmsMenu",null,"Realms");
         this.myGroup.landGroup.showWorldManagementScreen();
         this.myGroup.hideHintArrow();
         var evts:LandsEvents = this.myGroup.landGroup.curScene.events as LandsEvents;
         if(!this.myGroup.shellApi.checkEvent("got_realms_hint"))
         {
            this.myGroup.shellApi.completeEvent("got_realms_hint");
         }
      }
      
      private function onClickMode(e:MouseEvent) : void
      {
         if(e.target == this.clipPane.btnExplore)
         {
            this.myGroup.shellApi.track("Clicked","PlayMode",null,"Realms");
            this.myGroup.uiMode = 1;
         }
         else if(e.target == this.clipPane.btnMine)
         {
            this.myGroup.shellApi.track("Clicked","MineMode",null,"Realms");
            this.myGroup.uiMode = 2;
         }
         else
         {
            if(e.target != this.clipPane.btnCreate)
            {
               return;
            }
            this.myGroup.shellApi.track("Clicked","EditMode",null,"Realms");
            this.myGroup.uiMode = 4;
         }
      }
   }
}

