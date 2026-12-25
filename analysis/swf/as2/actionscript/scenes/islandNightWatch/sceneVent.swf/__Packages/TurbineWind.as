class TurbineWind extends MovieClip
{
   var char;
   var blowing = true;
   function TurbineWind()
   {
      super();
      this.char = this._parent.char;
   }
   function update()
   {
      if(this.blowing)
      {
         if(this.char.hit.hitTest(this))
         {
            if(this.char._y < this._y)
            {
               this.char.ground = this._parent.baseGround;
               this.char.currentSpecialHit = this;
               this.char.jumping = true;
               if(this.char.charState != "jump")
               {
                  this.char.charState = "jump";
                  if(Math.abs(this.char.spin) > 0)
                  {
                     this.char.avatar.gotoAndStop("spinning");
                  }
                  else
                  {
                     this.char.avatar.gotoAndPlay("falling");
                  }
               }
               if(this.char.vSpeed < 3)
               {
                  this.char.vSpeed = -3;
               }
               else
               {
                  this.char.vSpeed -= 5;
               }
            }
         }
      }
   }
   function startWind()
   {
      this.blowing = true;
   }
   function stopWind()
   {
      this.blowing = false;
   }
}
