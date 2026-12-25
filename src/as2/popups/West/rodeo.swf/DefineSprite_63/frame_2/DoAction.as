function throwPlayer()
{
   this._x += -this.vr / 4;
   this.avatar._rotation += this.vr / 5;
   this.vy += 1.5;
   this._y += this.vy;
   if(this._y > shad._y + 50)
   {
      this.onEnterFrame = function()
      {
         this.avatar._rotation += (90 - this.avatar._rotation) / 6;
      };
      lostGame = true;
      _parent.instructions.gotoAndStop(3);
      _parent.slideIn();
   }
}
t = 0;
tSpeed = 0.2;
tMag = 0;
maxMag = 0;
wait = 0;
lostGame = false;
partsArray = [Body, Body.Neck, Body.Neck.Head, Body.Tail, Body.Front_RThigh, Body.Front_RThigh.Front_RCalf, Body.Front_RThigh.Front_RCalf.Front_RHoof, Body.Back_RThigh, Body.Back_RThigh.Back_RCalf, Body.Back_RThigh.Back_RCalf.Back_RHoof, Body.Front_LThigh, Body.Front_LThigh.Front_LCalf, Body.Front_LThigh.Front_LCalf.Front_LHoof, Body.Back_LThigh, Body.Back_LThigh.Back_LCalf, Body.Back_LThigh.Back_LCalf.Back_LHoof];
Body.bx = Body._x;
Body.by = Body._y;
Body.bx = Body._x;
Body.Neck.Head.dir = -1;
Body.Back_LThigh.dir = 1.5;
Body.Back_RThigh.Back_RCalf.dir = 1.5;
Body.Front_LThigh.Front_LCalf.dir = 1.5;
for(i = 0; i < partsArray.length; i++)
{
   part = partsArray[i];
   part.br = part._rotation;
   part.sr = part.br;
   if(!part.dir)
   {
      part.dir = 1;
   }
}
onEnterFrame = function()
{
   wait++;
   if(wait > 930 && !lostGame)
   {
      maxMag -= 0.2;
      if(maxMag < 0)
      {
         delete onEnterFrame;
         delete char.onEnterFrame;
         _parent.instructions.gotoAndStop(2);
         _parent.slideIn();
      }
   }
   else if(maxMag < 30)
   {
      maxMag += 0.05;
   }
   tSpeed = 0.12 + (35 - tMag) / 400;
   t += tSpeed;
   tMag = 5 + Math.abs(maxMag * Math.sin(t / 12));
   if(tMag > 15)
   {
      Body.Neck.Head.gotoAndStop(4);
   }
   else if(tMag > 8)
   {
      Body.Neck.Head.gotoAndStop(3);
   }
   else
   {
      Body.Neck.Head.gotoAndStop(2);
   }
   for(i = 0; i < partsArray.length; i++)
   {
      part = partsArray[i];
      if(part._name.substr(0, 4) == "Back")
      {
         if(part._name.substr(-5, 5) == "Thigh")
         {
            part.br = part.sr + part.dir * tMag;
         }
         if(part._name.substr(-4, 4) == "Hoof")
         {
            part._rotation = part.br + part.dir * Math.abs(5 * tMag * Math.cos(t));
         }
         else
         {
            part._rotation = part.br - part.dir * Math.abs(2 * tMag * Math.cos(t));
         }
      }
      else if(part._name.substr(0, 5) == "Front")
      {
         if(part._name.substr(-5, 5) == "Thigh")
         {
            part.br = part.sr - part.dir * tMag;
            part._rotation = part.br - part.dir * Math.abs(2 * tMag * Math.cos(t));
         }
         else
         {
            part._rotation = part.br + part.dir * Math.abs(4 * tMag * Math.cos(t));
         }
      }
      else
      {
         part._rotation = part.br + part.dir * tMag * Math.sin(t);
      }
   }
   Body._x = shad._x = Body.bx + 5 * tMag * Math.sin(t / 12);
   Body._y = Body.by - Math.abs(2 * tMag * Math.cos(t));
   targ._x = Body._x - 6 * tMag * Math.sin(t);
};
char.onEnterFrame = function()
{
   this._x = Body._x + Body._rotation;
   this._y = Body._y + 10;
   this.avatar.hand1._x = -30 + 30 * Math.sin(t);
   this.avatar.hand1._y = -40 + 40 * Math.sin(t);
   this.avatar.hand2._x = -50;
   this.avatar.hand2._y = 30 * Math.sin(t);
   this.avatar._rotation += (-2 * Body._rotation - 0.25 * (_xmouse - char._x) - this.avatar._rotation) / 4;
   if(Math.abs(this.avatar._rotation) > 70)
   {
      this.avatar.gotoAndPlay("hurt");
      this.avatar.leg2._visible = this.avatar.foot2._visible = true;
      this.vr = this.avatar._rotation;
      this.vy = -20;
      this.onEnterFrame = throwPlayer;
      targ._visible = false;
   }
};
