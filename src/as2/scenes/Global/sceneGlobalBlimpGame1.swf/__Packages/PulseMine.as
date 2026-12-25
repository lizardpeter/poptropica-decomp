class PulseMine extends Mine
{
   function PulseMine(container, clip) /*: 6 5 4 */
   {
      super(container, clip);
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
   function explode() /*: 4 */
   {
      this.dispatchEvent({type: "Pulse", id: this.mID});
   }
}
