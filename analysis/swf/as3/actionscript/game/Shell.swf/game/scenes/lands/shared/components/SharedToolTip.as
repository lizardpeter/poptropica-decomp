package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.SharedTipTarget;
   
   public class SharedToolTip extends Component
   {
      
      public var tipTargets:Vector.<SharedTipTarget>;
      
      public var inactive:Dictionary;
      
      public var curTip:SharedTipTarget;
      
      public function SharedToolTip()
      {
         super();
         this.tipTargets = new Vector.<SharedTipTarget>();
         this.inactive = new Dictionary(true);
      }
      
      private function clearCurTip() : void
      {
         if(this.curTip.rollOverFrame > 0)
         {
            (this.curTip.clip as MovieClip).gotoAndStop(1);
         }
         this.curTip = null;
      }
      
      public function removeToolTip(clip:DisplayObjectContainer) : void
      {
         var target:* = null;
         var i:int = 0;
         if(this.curTip && this.curTip.clip == clip)
         {
            this.clearCurTip();
         }
         if(this.inactive[clip])
         {
            delete this.inactive[clip];
         }
         else
         {
            for(i = this.tipTargets.length - 1; i >= 0; )
            {
               if(tipTargets[i].clip == clip)
               {
                  if(i < tipTargets.length - 1)
                  {
                     tipTargets[i] = tipTargets.pop();
                  }
                  else
                  {
                     tipTargets.pop();
                  }
                  break;
               }
               i--;
            }
         }
      }
      
      public function addToolTip(target:SharedTipTarget, active:Boolean = true) : void
      {
         if(active)
         {
            this.tipTargets.push(target);
         }
         else
         {
            this.inactive[target.clip] = target;
         }
      }
      
      public function deactivate(clip:DisplayObjectContainer) : void
      {
         var target:* = null;
         var i:int = 0;
         if(this.curTip && this.curTip.clip == clip)
         {
            this.clearCurTip();
         }
         for(i = this.tipTargets.length - 1; i >= 0; )
         {
            if(this.tipTargets[i].clip == clip)
            {
               this.inactive[clip] = this.tipTargets[i];
               if(i < this.tipTargets.length - 1)
               {
                  this.tipTargets[i] = this.tipTargets.pop();
               }
               else
               {
                  this.tipTargets.pop();
               }
               return;
            }
            i--;
         }
      }
      
      public function reactivate(clip:DisplayObjectContainer) : void
      {
         var target:SharedTipTarget = this.inactive[clip];
         if(target)
         {
            delete this.inactive[clip];
            this.tipTargets.push(target);
         }
      }
      
      public function addClipTip(clip:DisplayObjectContainer, tipType:String = "click", rollOverText:String = null, active:Boolean = true) : SharedTipTarget
      {
         var target:SharedTipTarget = new SharedTipTarget(clip,tipType,rollOverText);
         if(active)
         {
            this.tipTargets.push(target);
         }
         else
         {
            this.inactive[clip] = target;
         }
         return target;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.tipTargets.length = 0;
         this.curTip = null;
      }
   }
}

