package game.scenes.lands.review.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.scenes.lands.shared.components.InputManager;
   
   public class InputPane
   {
      
      protected var inputManager:InputManager;
      
      protected var myPane:MovieClip;
      
      protected var buttons:Vector.<DisplayObjectContainer>;
      
      protected var autoControlPane:Boolean;
      
      public function InputPane(pane:MovieClip, input:InputManager, autoPane:Boolean = true)
      {
         super();
         this.myPane = pane;
         this.inputManager = input;
         this.autoControlPane = autoPane;
         if(autoPane)
         {
            this.myPane.mouseEnabled = false;
            this.myPane.mouseChildren = false;
            this.myPane.visible = false;
         }
         this.buttons = new Vector.<DisplayObjectContainer>();
      }
      
      public function get pane() : MovieClip
      {
         return this.myPane;
      }
      
      public function get visible() : Boolean
      {
         return this.myPane.visible;
      }
      
      public function makeButton(btn:DisplayObjectContainer, func:Function) : void
      {
         var mc:MovieClip = null;
         this.inputManager.addEventListener(btn,"click",func);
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
         this.buttons.push(btn);
      }
      
      public function makeUpDownButton(btn:DisplayObjectContainer, down:Function, up:Function) : void
      {
         this.inputManager.addEventListener(btn,"mouseDown",down);
         this.inputManager.addEventListener(btn,"mouseUp",up);
         this.inputManager.addEventListener(btn,"releaseOutside",up);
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
            this.inputManager.addEventListener(this.myPane.stage,"keyDown",keyDownFunc);
         }
         if(Boolean(keyUpFunc))
         {
            this.inputManager.addEventListener(this.myPane.stage,"keyUp",keyUpFunc);
         }
      }
      
      public function removeKeyListener(keyDownFunc:Function = null, keyUpFunc:Function = null) : void
      {
         if(Boolean(keyDownFunc))
         {
            this.inputManager.removeEventListener(this.myPane.stage,"keyDown",keyDownFunc);
         }
         if(Boolean(keyUpFunc))
         {
            this.inputManager.removeEventListener(this.myPane.stage,"keyUp",keyUpFunc);
         }
      }
      
      public function closeClick(e:MouseEvent) : void
      {
         this.hide();
      }
      
      public function hide() : void
      {
         var i:int = 0;
         var input:InputManager = this.inputManager;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.pauseListeners(this.buttons[i]);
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
         var input:InputManager = this.inputManager;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.unpauseListeners(this.buttons[i]);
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
         var input:InputManager = this.inputManager;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.pauseListeners(this.buttons[i]);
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
         var input:InputManager = this.inputManager;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            input.unpauseListeners(this.buttons[i]);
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
         var input:InputManager = this.inputManager;
         if(input)
         {
            for(i = this.buttons.length - 1; i >= 0; )
            {
               input.removeListeners(this.buttons[i]);
               i--;
            }
         }
         if(this.autoControlPane && this.myPane && this.myPane.parent)
         {
            this.myPane.parent.removeChild(this.myPane);
         }
         this.buttons.length = 0;
         this.myPane = null;
      }
   }
}

