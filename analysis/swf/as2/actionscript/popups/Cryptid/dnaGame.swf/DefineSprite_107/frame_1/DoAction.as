maxParticles = 30;
muchLarger = 6000;
maxLife = 40;
Particles = new Array();
Colors = new Array();
lastone = 0;
PX = 0;
PY = 0;
i = 0;
while(i < maxParticles)
{
   Particles[i] = new Object();
   Particles[i].age = Math.floor(Math.random() * maxLife);
   Particles[i].vx = Math.random() * 5 - 2.5;
   Particles[i].vy = Math.random() * 5 - 10;
   Particles[i].x = PX + vx * age;
   Particles[i].y = PY + vy * age;
   duplicateMovieClip("Base","P" + i,16384 + (16384 + (muchLarger - i)));
   i++;
}
this._visible = true;
