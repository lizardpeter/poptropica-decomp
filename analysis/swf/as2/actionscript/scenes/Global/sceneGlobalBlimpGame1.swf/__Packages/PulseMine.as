class PulseMine extends Mine
{
   var dispatchEvent;
   var mID;
   function PulseMine(container, clip)
   {
      super(container,clip);
      trace("PulseMine :: new PulseMine : " + arguments);
      mx.events.EventDispatcher.initialize(this);
      this.SPIN_ACCELERATION = 2;
      this.POWER_UP_DISTANCE = 200;
      this.SPIN_DISTANCE = 100;
      this.QUICK_SPIN_DISTANCE = 60;
   }
   function toString()
   {
      return "pulseMine";
   }
   function explode()
   {
      this.dispatchEvent({type:"Pulse",id:this.mID});
   }
}
