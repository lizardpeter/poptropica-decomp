class code.BiggestPumpkin.Scale extends MovieClip
{
   var arm;
   var lastPosition;
   var leftPlatform;
   var leftPumpkin;
   var leftWeight;
   var position;
   var positionObject;
   var rightPlatform;
   var rightPumpkin;
   var rightWeight;
   function Scale()
   {
      super();
      this.positionObject = new Object();
      this.positionObject.left = new Array(60,-12,-20,335,255);
      this.positionObject.center = new Array(20,0,20,295,295);
      this.positionObject.right = new Array(-20,12,60,255,335);
      this.leftWeight = 0;
      this.rightWeight = 0;
   }
   function reset()
   {
      this.leftPumpkin = null;
      this.rightPumpkin = null;
      this.calcWeight();
   }
   function addPumpkin(pumpkin)
   {
      var _loc3_ = false;
      if(pumpkin.onScale == "left")
      {
         if(this.leftPumpkin != pumpkin)
         {
            caurina.transitions.Tweener.removeTweens(this.leftPumpkin);
            this.leftPumpkin.enabled = true;
            this.leftPumpkin.fall();
            this.leftPumpkin = pumpkin;
         }
         else
         {
            _loc3_ = true;
         }
         this.leftPumpkin._x = 80;
         this.leftPumpkin._y = Number(this.positionObject[this.position][3]);
      }
      if(pumpkin.onScale == "right")
      {
         if(this.rightPumpkin != pumpkin)
         {
            caurina.transitions.Tweener.removeTweens(this.rightPumpkin);
            this.rightPumpkin.enabled = true;
            this.rightPumpkin.fall();
            this.rightPumpkin = pumpkin;
         }
         else
         {
            _loc3_ = true;
         }
         this.rightPumpkin._x = 450;
         this.rightPumpkin._y = Number(this.positionObject[this.position][4]);
      }
      if(!_loc3_)
      {
         this.calcWeight();
      }
   }
   function removePumpkin(pumpkin)
   {
      if(this.leftPumpkin == pumpkin)
      {
         this.leftPumpkin = null;
      }
      if(this.rightPumpkin == pumpkin)
      {
         this.rightPumpkin = null;
      }
      this.calcWeight();
   }
   function calcWeight()
   {
      this.leftWeight = 0;
      this.rightWeight = 0;
      if(this.leftPumpkin != null)
      {
         this.leftWeight = this.leftPumpkin.weight;
      }
      else
      {
         this.leftWeight = 0;
      }
      if(this.rightPumpkin != null)
      {
         this.rightWeight = this.rightPumpkin.weight;
      }
      else
      {
         this.rightWeight = 0;
      }
      if(this.leftWeight > this.rightWeight)
      {
         this.position = "left";
      }
      else if(this.leftWeight < this.rightWeight)
      {
         this.position = "right";
      }
      else
      {
         this.position = "center";
      }
      if(this.position != this.lastPosition)
      {
         this.showWeight();
      }
      this.lastPosition = this.position;
   }
   function showWeight()
   {
      caurina.transitions.Tweener.addTween(this.leftPlatform,{time:1.5,_y:this.positionObject[this.position][0]});
      caurina.transitions.Tweener.addTween(this.arm,{time:1.5,_rotation:this.positionObject[this.position][1]});
      caurina.transitions.Tweener.addTween(this.rightPlatform,{time:1.5,_y:this.positionObject[this.position][2]});
      if(this.leftPumpkin != null)
      {
         this.leftPumpkin.enabled = false;
         _root.takeClick._visible = true;
         caurina.transitions.Tweener.addTween(this.leftPumpkin,{time:1.5,_y:this.positionObject[this.position][3],onComplete:function()
         {
            this.enabled = true;
            _root.takeClick._visible = false;
         }});
      }
      if(this.rightPumpkin != null)
      {
         this.rightPumpkin.enabled = false;
         _root.takeClick._visible = true;
         caurina.transitions.Tweener.addTween(this.rightPumpkin,{time:1.5,_y:this.positionObject[this.position][4],onComplete:function()
         {
            this.enabled = true;
            _root.takeClick._visible = false;
         }});
      }
   }
}
