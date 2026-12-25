class RoverChase
{
   var charStops;
   var goal1;
   var goal2;
   var goal3;
   var human;
   var salerno;
   var salernoStops;
   var scene;
   function RoverChase(s, pMgr, sMgr, g1, g2, g3)
   {
      this.scene = s;
      this.human = pMgr;
      this.salerno = sMgr;
      var _loc3_ = this.human.getPlayer();
      _loc3_.x = _loc3_.mover.x = 706;
      _loc3_.y = _loc3_.mover.y = 4220;
      _root.takeClick._visible = true;
      this.charStops = this.salernoStops = 0;
      this.goal1 = g1;
      this.goal2 = g2;
      this.goal3 = g3;
      g1.container.onEnterFrame = mx.utils.Delegate.create(this,this.waitStart);
      this.salerno.addEventListener("PlayerReachedLocation",mx.utils.Delegate.create(this,this.salernoDone));
      this.human.addEventListener("PlayerReachedLocation",mx.utils.Delegate.create(this,this.playerDone));
      this.salerno.movePlayerToPosition(new flash.geom.Point(g1.x,g1.y),g1);
   }
   function waitStart()
   {
      this.charStops++;
      if(this.charStops > 20)
      {
         this.charStops = 0;
         delete this.goal1.container.onEnterFrame;
         this.human.movePlayerToPosition(new flash.geom.Point(this.goal1.x,this.goal1.y),this.goal1);
      }
   }
   function salernoDone()
   {
      if(this.salernoStops == 0)
      {
         this.salernoStops++;
         this.salerno.movePlayerToPosition(new flash.geom.Point(this.goal3.x,this.goal3.y),this.goal3);
      }
   }
   function playerDone()
   {
      if(this.charStops == 0)
      {
         _root.trace(this.charStops);
         this.charStops++;
         this.human.movePlayerToPosition(new flash.geom.Point(this.goal2.x,this.goal2.y),this.goal2);
      }
      else
      {
         this.scene.avatar.completeEvent("moon_salernoChased","Moon");
         this.charStops = 0;
         this.goal2.container.onEnterFrame = mx.utils.Delegate.create(this,this.waitEnd);
      }
   }
   function waitEnd()
   {
      if(this.charStops++ == 20)
      {
         this.scene.char.loadScene("RockLab",82,752);
      }
   }
}
