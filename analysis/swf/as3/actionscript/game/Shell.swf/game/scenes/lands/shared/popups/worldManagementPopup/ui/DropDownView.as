package game.scenes.lands.shared.popups.worldManagementPopup.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.ui.panes.LandPane;
   import game.util.TweenUtils;
   
   public class DropDownView extends LandPane
   {
      
      protected var fldTitle:TextField;
      
      protected var btnToggle:MovieClip;
      
      protected var listClip:MovieClip;
      
      protected var listStartY:Number;
      
      protected var listIsDisplayed:Boolean;
      
      public var onItemClicked:Function;
      
      public function DropDownView(pane:DisplayObjectContainer, group:LandUIGroup)
      {
         super(pane,group);
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.fldTitle = this.myPane["fldTitle"];
         this.fldTitle.mouseEnabled = false;
         this.listClip = this.myPane["list"];
         this.listStartY = this.listClip.y;
         this.listClip.y = this.listStartY - this.listClip.height / 2;
         this.listClip.visible = false;
         this.listIsDisplayed = false;
         this.initListButtons();
         this.btnToggle = this.myPane["btnToggle"];
         this.makeButton(this.btnToggle,this.onToggleClicked);
      }
      
      public function setItemNames(names:Array) : void
      {
         var btn:MovieClip = null;
         var fld:TextField = null;
         var i:int = 0;
         for(i = 0; i < names.length; )
         {
            btn = this.listClip["btn" + i];
            if(btn)
            {
               fld = btn.fldName;
               fld.mouseEnabled = false;
               btn.fldName.text = names[i];
            }
            i++;
         }
      }
      
      private function initListButtons() : void
      {
         var i:int = 0;
         var btn:MovieClip = this.listClip["btn" + i];
         while(btn != null)
         {
            btn.gotoAndStop(1);
            btn.index = i;
            this.makeButton(btn,this.onListItemClicked,2);
            i++;
            btn = this.listClip["btn" + i];
         }
      }
      
      private function onListItemClicked(e:MouseEvent) : void
      {
         var btn:MovieClip = e.currentTarget as MovieClip;
         if(!btn || btn.index == null)
         {
            return;
         }
         this.fldTitle.text = btn.fldName.text;
         this.toggleList();
         if(Boolean(this.onItemClicked))
         {
            this.onItemClicked(btn.index);
         }
      }
      
      private function onToggleClicked(e:MouseEvent) : void
      {
         this.toggleList();
      }
      
      public function toggleList() : void
      {
         if(this.listIsDisplayed)
         {
            TweenUtils.globalTo(this.myGroup,this.listClip,0.2,{
               "y":this.listStartY - this.listClip.height / 2,
               "alpha":0,
               "onComplete":this.hideList
            });
         }
         else
         {
            this.listClip.alpha = 0;
            this.listClip.visible = true;
            TweenUtils.globalTo(this.myGroup,this.listClip,0.2,{
               "y":this.listStartY,
               "alpha":1
            });
         }
         this.listIsDisplayed = !this.listIsDisplayed;
      }
      
      private function hideList() : void
      {
         this.listClip.visible = false;
      }
      
      public function selectItem(itemNum:int) : void
      {
         var btn:MovieClip = this.listClip["btn" + itemNum];
         if(!btn)
         {
            return;
         }
         this.fldTitle.text = btn.fldName.text;
         if(this.listIsDisplayed)
         {
            this.toggleList();
         }
      }
   }
}

