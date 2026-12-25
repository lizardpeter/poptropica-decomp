i = 1;
while(i <= 12)
{
   dust = this.attachMovie("Dust","dust" + i,i);
   dust.xVel = Math.random() * 20 - 10;
   dust.yVel = Math.random() * 20 - 10;
   dust._x = Math.random() * 8 - 4;
   dust._y = Math.random() * 8 - 4;
   dust._xscale = dust._yscale = Math.random() * 50 + 150;
   i++;
}
i = 100;
while(i <= 106)
{
   dust = this.attachMovie("Dust","dust" + i,i);
   dust.xVel = Math.random() * 10 - 5;
   dust.yVel = Math.random() * 10 - 5;
   dust._x = Math.random() * 8 - 4;
   dust._y = Math.random() * 8 - 4;
   dust._xscale = dust._yscale = Math.random() * 50 + 30;
   setColor = new Color(dust);
   silver = "0x333333";
   setColor.setRGB(silver);
   i++;
}
