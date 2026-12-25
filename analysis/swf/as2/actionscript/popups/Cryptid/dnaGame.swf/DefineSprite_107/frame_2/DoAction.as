i = 0;
while(i < maxParticles)
{
   Particles[i].age++;
   if(Particles[i].age >= maxLife)
   {
      Particles[i].age = 0;
      Particles[i].x = PX;
      Particles[i].y = PY;
      Particles[i].vx = Math.random() * 3 - 1.5;
      Particles[i].vy = - (Math.random() * 3 + 4);
      eval("P" + i).swapDepths(eval("P" + lastone));
      lastone = i;
   }
   else
   {
      Particles[i].x += Particles[i].vx;
      Particles[i].y += Particles[i].vy;
   }
   relage = Particles[i].age / maxLife;
   eval("P" + i)._xscale = relage * 100;
   eval("P" + i)._yscale = relage * 100;
   eval("P" + i)._x = Particles[i].x;
   eval("P" + i)._y = Particles[i].y;
   eval("P" + i)._alpha = 60 - relage * 100;
   i++;
}
