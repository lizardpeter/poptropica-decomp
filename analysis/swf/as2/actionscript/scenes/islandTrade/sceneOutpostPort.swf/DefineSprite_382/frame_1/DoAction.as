function targetFunction()
{
   if(_parent.char.avatar.checkItem(_parent.KIT_NUM))
   {
      init();
   }
   else
   {
      _root.manualSay(_parent.char,"I don\'t have anything\nto start it with.");
   }
}
function init()
{
   spark._visible = true;
   onEnterFrame = moveSpark;
}
function moveSpark()
{
   spark._y += 0.2;
   if(spark._y > spark.by + 5)
   {
      spark._visible = false;
      spark._y = spark.by;
      delete onEnterFrame;
      shoot();
   }
}
function shoot()
{
   i = 1;
   while(i <= 10)
   {
      smoke = attachMovie("Smoke","smoke" + getNextHighestDepth(),getNextHighestDepth());
      smoke._x = Smoke._x;
      smoke._y = Smoke._y;
      smoke.vx = -15 + Math.random() * 20 - 10;
      smoke.vy = -2 + Math.random() * 20 - 10;
      smoke._xscale = smoke._yscale = Math.random() * 100 + 100;
      smoke._rotation = Math.random() * 360;
      smoke.onEnterFrame = _parent.moveSmoke;
      i++;
   }
   _parent.addCannonBall(px,py,vx,vy);
}
Smoke._visible = false;
spark._visible = false;
spark.by = spark._y;
onRollOver = _root.useArrow;
onRelease = function()
{
   _parent.char.clickClipTarget(this);
};
