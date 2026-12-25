w = 640;
step = w / 12;
amp = 8;
freq = 12.566370614359172 / w;
t = 0;
speed = 0.1;
tSpeed = Math.random() * 0.3 + 0.1;
mix = 1;
mixDir = 1;
onEnterFrame = function()
{
   t += speed;
   clear();
   lineStyle(0,7719915,0);
   beginFill(7719915);
   moveTo(0,600);
   i = 0;
   while(i <= w)
   {
      lineTo(i,(amp * Math.sin(freq * i + t) + amp * Math.sin(freq * i * mix + t)) / 2);
      i += step;
   }
   lineTo(w,600);
   endFill();
   mix += mixDir * 0.005;
   if(mix > 1.8 || mix < 0.2)
   {
      mixDir *= -1;
   }
};
