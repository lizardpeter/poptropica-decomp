class BrainiacsDialog extends MovieClip
{
   var backClip;
   var camSave;
   var maxWager;
   var monitor;
   var onEnterFrame;
   var resumeFunc;
   function BrainiacsDialog()
   {
      super();
      this._visible = false;
      this.monitor.gotoAndStop(1);
   }
   function showRules()
   {
      this.monitor.gotoAndStop(1);
      var me = this;
      this.monitor.btnReady.onRollOver = _root.useArrow;
      this.monitor.btnReady.onRelease = function()
      {
         me.resumeFunc = me.rulesDone;
         me.animateOut();
      };
      this.animateIn();
   }
   function showLose()
   {
      this.monitor.gotoAndStop(4);
      var me = this;
      this.monitor.btnRetry.onRollOver = _root.useArrow;
      this.monitor.btnRetry.onRelease = function()
      {
         me.resumeFunc = me.doReplay;
         me.animateOut();
      };
      this.monitor.btnQuit.onRollOver = _root.useArrow;
      this.monitor.btnQuit.onRelease = function()
      {
         me.resumeFunc = me.loseDone;
         me.animateOut();
      };
      this.animateIn();
   }
   function doFinalLose()
   {
      this.monitor.gotoAndStop(3);
      var me = this;
      this.monitor.btnRetry.onRollOver = _root.useArrow;
      this.monitor.btnRetry.onRelease = function()
      {
         me.resumeFunc = me.doReplay;
         me.animateOut();
      };
      this.monitor.btnQuit.onRollOver = _root.useArrow;
      this.monitor.btnQuit.onRelease = function()
      {
         me.resumeFunc = me.loseDone;
         me.animateOut();
      };
      this.animateIn();
   }
   function showWin(score)
   {
      this.monitor.gotoAndStop(5);
      this.monitor.fldScore.text = "FINAL SCORE: $" + score;
      var me = this;
      this.monitor.btnReplay.onRollOver = _root.useArrow;
      this.monitor.btnReplay.onRelease = function()
      {
         me.resumeFunc = me.doReplay;
         me.animateOut();
      };
      this.monitor.btnDone.onRollOver = _root.useArrow;
      this.monitor.btnDone.onRelease = function()
      {
         me.resumeFunc = me.winDone;
         me.animateOut();
      };
      this.animateIn();
   }
   function showFinal(wagerLimit)
   {
      this.maxWager = wagerLimit;
      this.monitor.gotoAndStop(2);
      this.monitor.fldMaxWager.text = "$ " + wagerLimit;
      this.monitor.fldWager.restrict = "0123456789";
      var me = this;
      this.monitor.btnWager.onRollOver = _root.useArrow;
      this.monitor.btnWager.onRelease = function()
      {
         me.tryWager();
      };
      this.animateIn();
   }
   function rulesDone()
   {
      _root.camera.scene.beginGame();
   }
   function tryWager()
   {
      var wager = Number(this.monitor.fldWager.text);
      if(isNaN(wager) || wager > this.maxWager)
      {
         this.monitor.fldWager.text = "";
      }
      else
      {
         this.resumeFunc = function()
         {
            _root.camera.scene.doWager(wager);
         };
         this.animateOut();
      }
   }
   function doReplay()
   {
      _root.camera.scene.char.loadScene("Brainiacs");
   }
   function winDone()
   {
      _root.camera.scene.char.loadScene("Moscow");
   }
   function loseDone()
   {
      _root.camera.scene.char.loadScene("Moscow");
   }
   function animateIn()
   {
      this.camSave = _root.camera.onEnterFrame;
      delete _root.camera.onEnterFrame;
      this._y = - _root.camera._y;
      this._x = - _root.camera._x + 320;
      this.monitor._y = - this.monitor._height;
      this.monitor.vy = 0;
      this.backClip._alpha = 0;
      this.backClip._visible = true;
      this.backClip.onEnterFrame = this.fadeIn;
      this.onEnterFrame = this.doIn;
      this._visible = true;
   }
   function animateOut()
   {
      this.monitor.vy = 0;
      this.onEnterFrame = this.doOut;
      this.backClip.onEnterFrame = this.fadeOut;
   }
   function doOut()
   {
      this.monitor.vy += (- this.monitor._height - this.monitor._y) / 20;
      this.monitor.vy *= 0.9;
      this.monitor._y += this.monitor.vy;
      if(this.monitor._y + this.monitor._height <= 0)
      {
         this._visible = false;
         delete this.onEnterFrame;
         _root.camera.onEnterFrame = this.camSave;
         this.resumeFunc();
      }
   }
   function doIn()
   {
      this.monitor.vy = 0.84 * (this.monitor.vy - this.monitor._y / 20);
      this.monitor._y += this.monitor.vy;
      if(this.monitor._y > 0)
      {
         this.monitor._y = 0;
         this.monitor.vy *= -0.2;
      }
      if(Math.abs(this.monitor._y) < 1 && Math.abs(this.monitor.vy) < 1)
      {
         delete this.onEnterFrame;
      }
   }
   function fadeIn()
   {
      this._alpha += 2;
      if(this._alpha >= 50)
      {
         delete this.onEnterFrame;
      }
   }
   function fadeOut()
   {
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this._visible = false;
         delete this.onEnterFrame;
      }
   }
}
