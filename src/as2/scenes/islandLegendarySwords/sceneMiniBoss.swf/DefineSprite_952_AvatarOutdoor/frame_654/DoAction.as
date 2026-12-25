var angryHit = _root.camera.scene.attachMovie("AngryStrike", String("angryHit" + random(999999)), _root.camera.scene.getNextHighestDepth());
angryHit.hitType = "rock";
angryHit._x = _parent._x;
angryHit._y = _parent._y;
if(angryHit.hitTest(game.entities.EntityManager.player.char))
{
   game.entities.EntityManager.player.Stun(angryHit);
}
