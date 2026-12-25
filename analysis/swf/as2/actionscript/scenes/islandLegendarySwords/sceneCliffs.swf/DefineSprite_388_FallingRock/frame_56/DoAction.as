var rHit = _root.camera.scene.attachMovie("rockHit",String("rockHit" + random(9999)),_root.camera.scene.getNextHighestDepth());
rHit._x = this._x;
rHit._y = this._y;
rHit.hitType = "rock";
if(rHit.hitTest(game.entities.EntityManager.player.char))
{
   game.entities.EntityManager.player.Stun(rHit);
}
var c = 0;
while(c < game.entities.EntityManager.enemies.length)
{
   if(rHit.hitTest(game.entities.EntityManager.enemies[c].char))
   {
      game.entities.EntityManager.enemies[c].KnockBack();
      game.entities.EntityManager.enemies[c].TakeDamage(20);
   }
   c++;
}
