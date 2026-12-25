class topDown.controllers.PlayerCtrl
{
   var clickClip;
   var clickFunc;
   var cur;
   var mouser;
   var onArrive;
   var releaseFunc;
   var seeker;
   var vehicle;
   function PlayerCtrl(v, clicker)
   {
      this.vehicle = v;
      this.clickClip = clicker;
      this.mouser = new topDown.controllers.MouseCtrl(v,clicker);
      this.seeker = new topDown.controllers.SeekEntity(v);
      this.seeker.onArrive = mx.utils.Delegate.create(this,this.playerArrived);
      this.clickFunc = mx.utils.Delegate.create(this,this.doClick);
      this.releaseFunc = mx.utils.Delegate.create(this,this.doRelease);
   }
   function doClick()
   {
      if(this.cur == this.seeker)
      {
         this.cur = this.mouser;
      }
      this.mouser.pedalDown = true;
   }
   function doRelease()
   {
      this.mouser.pedalDown = false;
   }
   function playerArrived(e)
   {
      this.cur = this.mouser;
      this.onArrive(e);
   }
   function getSteering(steering)
   {
      this.cur.getSteering(steering);
   }
   function clickEntity(e, arriveFunc)
   {
      this.onArrive = arriveFunc;
      this.cur = this.seeker;
      this.seeker.target = e;
   }
   function enable()
   {
      this.cur = this.mouser;
      this.clickClip.onPress = this.clickFunc;
      this.clickClip.onRelease = this.clickClip.onReleaseOutside = this.releaseFunc;
   }
   function disable()
   {
      this.mouser.pedalDown = false;
      delete this.clickClip.onPress;
      delete this.clickClip.onRelease;
      delete this.clickClip.onReleaseOutside;
   }
}
