class code.clockGears.Gear extends MovieClip
{
   var affixed;
   var clip;
   var driverClip;
   var driverRadius;
   var followers;
   var gearClip;
   var gearName;
   var gearNum;
   var grab;
   var grabClip;
   var grabRadius;
   var hit;
   var hitClip;
   var path;
   var rust;
   var rustAmount;
   var rustClip;
   var sparkle;
   var sparkleClip;
   var tf;
   var touchingGears;
   var isDriver = false;
   var isGear = true;
   function Gear()
   {
      super();
      this.tf = this.rustAmount;
      this.rustClip = this.rustClip;
      this.clip = this.gearClip;
      this.hit = this.hitClip;
      this.grab = this.grabClip;
      this.driverClip = this.driverClip;
      this.sparkleClip = this.sparkle;
      this.grabRadius = this.grab._width / 2;
      this.driverRadius = this.driverClip._width / 2;
      this.affixed = true;
      this.followers = new Array();
      this.touchingGears = new Array();
      this.rust = 10;
      this.gearName = this._name;
      this.gearNum = Number(this.gearName.charAt(3));
   }
   function setPath(pathParam)
   {
      this.path = pathParam;
   }
   function removeRust()
   {
      if(this.rust > 0)
      {
         this.rust = this.rust - 1;
         this.rustClip._alpha = Math.ceil(this.rust * 10);
         this.path.updateTotal();
         this.tf.text = String(this.rust);
         if(this.rust == 0)
         {
            this.showNoRust();
         }
      }
   }
   function setRust(rustParam)
   {
      this.rust = rustParam;
      this.rustClip._alpha = Math.ceil(this.rust * 10);
      this.tf.text = String(this.rust);
   }
   function showNoRust()
   {
      this.sparkleClip.play();
   }
   function setRotation(rot)
   {
      if(this.rust == 0)
      {
         if(String(this.gearNum / 2).length > 2)
         {
            this._rotation = rot;
         }
         else
         {
            this._rotation = - rot;
         }
         this.rotateNextGear(rot);
      }
      else if(this.affixed)
      {
         this.affixed = false;
         this.breakOff();
      }
   }
   function rotateNextGear(rot)
   {
      var _loc2_ = this._parent["p" + this.path.pathNum + "g" + Number(this.gearNum + 1)];
      if(_loc2_)
      {
         _loc2_.setRotation(rot);
      }
   }
   function breakOff()
   {
      caurina.transitions.Tweener.addTween(this,{time:2,_rotation:-720,_y:700,transition:"linear"});
   }
}
