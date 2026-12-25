package game.scenes.lands.shared.ui.panes
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.scenes.lands.shared.classes.SharedTipTarget;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.components.SharedToolTip;
   import game.scenes.lands.shared.groups.LandUIGroup;
   
   public class LandPane
   {
      
      protected var myPane:DisplayObjectContainer;
      
      protected var myGroup:LandUIGroup;
      
      protected var autoControlPane:Boolean;
      
      protected var buttons:Vector.<DisplayObjectContainer>;
      
      public function LandPane(pane:DisplayObjectContainer, group:LandUIGroup, autoPane:Boolean = true)
      {
         super();
         this.myPane = pane;
         this.myGroup = group;
         this.autoControlPane = autoPane;
         if(autoPane)
         {
            this.myPane.mouseEnabled = false;
            this.myPane.mouseChildren = false;
            this.myPane.visible = false;
         }
         this.buttons = new Vector.<DisplayObjectContainer>();
      }
      
      public function get pane() : DisplayObjectContainer
      {
         return this.myPane;
      }
      
      protected function get clipPane() : MovieClip
      {
         return this.myPane as MovieClip;
      }
      
      public function get visible() : Boolean
      {
         return this.myPane.visible;
      }
      
      public function makeButton(btn:DisplayObjectContainer, func:Function, rollOver:int = 0, rollOverText:String = null) : void
      {
         var mc:MovieClip = null;
         this.myGroup.inputManager.addEventListener(btn,"click",func);
         var tipTarget:SharedTipTarget = this.myGroup.sharedTip.addClipTip(btn,"click",rollOverText,this.myPane.visible);
         if(btn is MovieClip)
         {
            btn.mouseChildren = false;
            mc = btn as MovieClip;
            mc.gotoAndStop(1);
            if(mc.hilite)
            {
               mc.hilite.mouseEnabled = false;
               mc.hilite.visible = false;
            }
         }
         if(rollOver != 0)
         {
            tipTarget.rollOverFrame = rollOver;
         }
         this.buttons.push(btn);
      }
      
      public function makeUpDownButton(btn:DisplayObjectContainer, down:Function, up:Function, rollOver:int = 0) : void
      {
         this.myGroup.inputManager.addEventListener(btn,"mouseDown",down);
         this.myGroup.inputManager.addEventListener(btn,"mouseUp",up);
         this.myGroup.inputManager.addEventListener(btn,"releaseOutside",up);
         var tipTarget:SharedTipTarget = this.myGroup.sharedTip.addClipTip(btn,"click",null,this.myPane.visible);
         if(rollOver != 0)
         {
            tipTarget.rollOverFrame = rollOver;
         }
         if(btn is MovieClip)
         {
            (btn as MovieClip).gotoAndStop(1);
         }
         this.buttons.push(btn);
      }
      
      public function addKeyListener(keyDownFunc:Function = null, keyUpFunc:Function = null) : void
      {
         if(Boolean(keyDownFunc))
         {
            this.myGroup.inputManager.addEventListener(this.myPane.stage,"keyDown",keyDownFunc);
         }
         if(Boolean(keyUpFunc))
         {
            this.myGroup.inputManager.addEventListener(this.myPane.stage,"keyUp",keyUpFunc);
         }
      }
      
      public function removeKeyListener(keyDownFunc:Function = null, keyUpFunc:Function = null) : void
      {
         if(Boolean(keyDownFunc))
         {
            this.myGroup.inputManager.removeEventListener(this.myPane.stage,"keyDown",keyDownFunc);
         }
         if(Boolean(keyUpFunc))
         {
            this.myGroup.inputManager.removeEventListener(this.myPane.stage,"keyUp",keyUpFunc);
         }
      }
      
      public function closeClick(e:MouseEvent) : void
      {
         this.hide();
      }
      
      public function hide() : void
      {
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.pauseListeners(this.buttons[i]);
            tips.deactivate(this.buttons[i]);
            i--;
         }
         if(this.autoControlPane)
         {
            this.myPane.mouseEnabled = false;
            this.myPane.visible = false;
            this.myPane.mouseChildren = false;
         }
      }
      
      public function show() : void
      {
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.unpauseListeners(this.buttons[i]);
            tips.reactivate(this.buttons[i]);
            i--;
         }
         if(this.autoControlPane)
         {
            this.myPane.mouseEnabled = true;
            this.myPane.visible = true;
            this.myPane.mouseChildren = true;
         }
      }
      
      public function pause() : void
      {
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.pauseListeners(this.buttons[i]);
            tips.deactivate(this.buttons[i]);
            i--;
         }
         if(this.autoControlPane)
         {
            this.myPane.mouseEnabled = false;
            this.myPane.mouseChildren = false;
         }
      }
      
      public function unpause() : void
      {
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.unpauseListeners(this.buttons[i]);
            tips.reactivate(this.buttons[i]);
            i--;
         }
         if(this.autoControlPane)
         {
            this.myPane.mouseEnabled = true;
            this.myPane.mouseChildren = true;
         }
      }
      
      public function destroy() : void
      {
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         if(input)
         {
            for(i = this.buttons.length - 1; i >= 0; )
            {
               input.removeListeners(this.buttons[i]);
               i--;
            }
         }
         if(tips)
         {
            for(i = this.buttons.length - 1; i >= 0; )
            {
               tips.removeToolTip(this.buttons[i]);
               i--;
            }
         }
         if(this.autoControlPane && this.myPane && this.myPane.parent)
         {
            this.myPane.parent.removeChild(this.myPane);
         }
         this.buttons.length = 0;
         this.myGroup = null;
         this.myPane = null;
      }
      
      protected function get inputManager() : InputManager
      {
         return this.myGroup.inputManager;
      }
      
      protected function get sharedToolTip() : SharedToolTip
      {
         return this.myGroup.sharedTip;
      }
   }
}

