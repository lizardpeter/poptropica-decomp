class BeamRope extends MovieClip
{
   var beam;
   var dyPlat;
   var lever;
   var maxY;
   var minY;
   var onEnterFrame;
   var platform;
   var raising;
   var color = 7051406;
   function BeamRope()
   {
      super();
   }
   function init(myBeam, myLever)
   {
      this.beam = myBeam;
      this.platform = this.beam.getPlatform();
      this.dyPlat = this.platform._y - this.beam._y;
      this.lever = myLever;
      myLever._xscale = -100;
      myLever.init(-20,20,this,Lever.DOWN);
      var _loc4_ = myBeam._y - this._y;
      this.minY = myBeam._y + (this._y - myBeam._y) / 2;
      this.maxY = myBeam._y;
      this.doDraw();
   }
   function turnDone()
   {
      if(this.lever.isDown == true)
      {
         this.raising = false;
      }
      else
      {
         this.raising = true;
      }
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.raising == true)
      {
         this.beam._y--;
         if(this.beam._y <= this.minY)
         {
            delete this.onEnterFrame;
            this.beam._y = this.minY;
         }
      }
      else
      {
         this.beam._y++;
         if(this.beam._y >= this.maxY)
         {
            delete this.onEnterFrame;
            this.beam._y = this.maxY;
         }
      }
      this.platform._y = this.beam._y + this.dyPlat;
      this.doDraw();
   }
   function doDraw()
   {
      var _loc2_ = this.beam._y - this._y;
      this.clear();
      this.lineStyle(6,0);
      this.moveTo(0,0);
      this.lineTo(0,_loc2_);
      this.lineStyle(5,this.color);
      this.moveTo(0,0);
      this.lineTo(0,_loc2_);
   }
}
