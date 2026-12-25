class TrashSwitch extends MovieClip
{
   var current;
   var hole;
   var onRelease;
   var onRollOver;
   var sqrl;
   var targetFunction;
   var disabled = false;
   function TrashSwitch()
   {
      super();
   }
   function init(s, h, c)
   {
      this.sqrl = s;
      this.hole = h;
      this.current = c;
      s.mySwitch = this;
      c.init(136);
      this.doEnable();
   }
   function turnOff()
   {
      this._parent.char.action("throw");
      this.doDisable();
      this.play();
      this.current.turnOff();
   }
   function turnOn()
   {
      this.play();
      this.current.turnOn();
   }
   function switchOff()
   {
      if(this.hole.blocked == true)
      {
         this.hole.doShake();
         this._parent.killPower(this);
      }
      else
      {
         this.sqrl._visible = true;
         this.sqrl.gotoAndPlay("switch");
      }
   }
   function switchOn()
   {
      this.current.turnOn();
   }
   function doEnable()
   {
      this.sqrl._visible = false;
      this.onRelease = this._parent.doClick;
      this.onRollOver = _root.useArrow;
      this.targetFunction = this.turnOff;
   }
   function doDisable()
   {
      this.disabled = true;
      delete this.onRollOver;
      delete this.onRelease;
      delete this.targetFunction;
   }
}
