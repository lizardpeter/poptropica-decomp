class SineAnim
{
   function SineAnim()
   {
   }
   static function PropSine(mc, prop, begin, end, inc)
   {
      mc.pi = begin;
      mc.pf = end;
      mc.sProp = prop;
      mc.inc = inc;
      mc.t = 0;
      mc.onEnterFrame = SineAnim.GetPropSine();
   }
   static function DoAngleSine(mc, amp, inc, base, begin) /*: 6 1 4 5 3 2 */
   {
      mc.amp = amp;
      mc.inc = inc;
      if(base != null)
      {
         mc.rbase = base;
      }
      else
      {
         mc.rbase = 0;
      }
      if(begin != null)
      {
         mc.t = begin;
      }
      else
      {
         mc.t = 0;
      }
      mc.onEnterFrame = SineAnim.GetSway();
   }
   static function DoHorSine(mc, amp, inc, base, begin) /*: 6 1 4 5 3 2 */
   {
      mc.amp = amp;
      mc.inc = inc;
      if(base != null)
      {
         mc.xbase = base;
      }
      else
      {
         mc.xbase = 0;
      }
      if(begin != null)
      {
         mc.t = begin;
      }
      else
      {
         mc.t = 0;
      }
      mc.onEnterFrame = SineAnim.GetHor();
   }
   static function DoVerSine(mc, amp, inc, base, begin) /*: 6 1 4 5 3 2 */
   {
      mc.amp = amp;
      mc.inc = inc;
      if(base != null)
      {
         mc.ybase = base;
      }
      else
      {
         mc.ybase = 0;
      }
      if(begin != null)
      {
         mc.t = begin;
      }
      else
      {
         mc.t = 0;
      }
      mc.onEnterFrame = SineAnim.GetVer();
   }
   static function GetPropSine()
   {
      return function()
      {
         this.t += this.inc;
         if(this.t >= 1.5707963267948966)
         {
            delete this.onEnterFrame;
            this[this.sProp] = this.pf;
         }
         else
         {
            this[this.sProp] = this.pi + (this.pf - this.pi) * Math.sin(this.t);
         }
      };
   }
   static function GetSway()
   {
      return function()
      {
         this.t += this.inc;
         this._rotation = this.rbase + this.amp * Math.sin(this.t);
      };
   }
   static function GetHor()
   {
      return function()
      {
         this.t += this.inc;
         this._x = this.xbase + this.amp * Math.sin(this.t);
      };
   }
   static function GetVer()
   {
      return function()
      {
         this.t += this.inc;
         this._y = this.ybase + this.amp * Math.sin(this.t);
      };
   }
   static function DoStop(mc)
   {
      mc.sineOEF = mc.onEnterFrame;
      delete mc.onEnterFrame;
   }
   static function DoStart(mc)
   {
      mc.onEnterFrame = mc.sineOEF;
   }
}
