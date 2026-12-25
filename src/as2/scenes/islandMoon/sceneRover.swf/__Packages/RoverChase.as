class RoverChase
{
   function RoverChase(s, pMgr, sMgr, g1, g2, g3) /*: 10 6 5 7 4 9 8 */
   {
      this.scene = s;
      this.human = pMgr;
      this.salerno = sMgr;
      var _loc3_ = this.human.getPlayer();
      _loc3_.__set__x(_loc3_.__get__mover().__set__x(706));
      _loc3_.__set__y(_loc3_.__get__mover().__set__y(4220));
      _root.takeClick._visible = true;
      this.charStops = this.salernoStops = 0;
      this.goal1 = g1;
      this.goal2 = g2;
      this.goal3 = g3;
      g1.__get__container().onEnterFrame = mx.utils.Delegate.create(this, this.waitStart);
      this.salerno.addEventListener("PlayerReachedLocation", mx.utils.Delegate.create(this, this.salernoDone));
      this.human.addEventListener("PlayerReachedLocation", mx.utils.Delegate.create(this, this.playerDone));
      this.salerno.movePlayerToPosition(new flash.geom.Point(g1.__get__x(), g1.__get__y()), g1);
   }
   function waitStart()
   {
      this.charStops++;
      if(this.charStops > 20)
      {
         this.charStops = 0;
         delete this.goal1.__get__container().onEnterFrame;
         this.human.movePlayerToPosition(new flash.geom.Point(this.goal1.__get__x(), this.goal1.__get__y()), this.goal1);
      }
   }
   function salernoDone()
   {
      if(this.salernoStops == 0)
      {
         this.salernoStops++;
         this.salerno.movePlayerToPosition(new flash.geom.Point(this.goal3.__get__x(), this.goal3.__get__y()), this.goal3);
      }
   }
   function playerDone()
   {
      if(this.charStops == 0)
      {
         _root.trace(this.charStops);
         this.charStops++;
         this.human.movePlayerToPosition(new flash.geom.Point(this.goal2.__get__x(), this.goal2.__get__y()), this.goal2);
      }
      else
      {
         this.scene.__get__avatar().completeEvent("moon_salernoChased", "Moon");
         this.charStops = 0;
         this.goal2.__get__container().onEnterFrame = mx.utils.Delegate.create(this, this.waitEnd);
      }
   }
   function waitEnd()
   {
      if(this.charStops++ == 20)
      {
         this.scene.__get__char().loadScene("RockLab", 82, 752);
      }
   }
}
