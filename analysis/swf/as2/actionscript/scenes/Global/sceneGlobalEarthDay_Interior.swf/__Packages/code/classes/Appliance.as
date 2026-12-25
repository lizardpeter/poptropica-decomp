class code.classes.Appliance
{
   var callBack;
   var id;
   var isOn;
   var mc;
   function Appliance(_id, _mc, _on)
   {
      this.id = _id;
      this.mc = _mc;
      if(!_on)
      {
         this.turnOff();
      }
      else
      {
         this.turnOn();
      }
      this.mc.hit.callBack = this;
      this.mc.hit.onPress = this.press;
      this.mc.hit.onRollOver = function()
      {
         _root.useArrow();
         if(this.callBack.isOn)
         {
            _root.camera.scene.turnOff._alpha = 100;
         }
      };
      this.mc.hit.onRollOut = function()
      {
         _root.camera.scene.turnOff._alpha = 0;
      };
   }
   function turnOn()
   {
      if(!this.isOn)
      {
         this.isOn = true;
         this.mc.gotoAndStop(2);
         _root.camera.scene.updateMeter();
      }
   }
   function turnOff()
   {
      if(this.isOn)
      {
         _root.trc("turnOff isOn");
         this.isOn = false;
         this.mc.gotoAndStop(1);
         _root.camera.scene.updateMeter();
      }
   }
   function press()
   {
      this.callBack.turnOff();
   }
}
