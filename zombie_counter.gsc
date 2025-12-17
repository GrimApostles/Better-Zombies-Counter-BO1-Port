#include maps\_utility;
#include maps\_hud_util;

init()
{
    level thread onPlayerConnect();
}

onPlayerConnect()
{
    for(;;)
    {
        level waittill("connected", player);
        player thread drawZombiesCounter();
    }
}

drawZombiesCounter()
{
    self endon("disconnect");
    level endon("end_game");
    level waittill("start_of_round");
    
    self.zombiesCounter = self maps\_hud_util::createFontString("hudsmall", 1.9);
    self.zombiesCounter maps\_hud_util::setPoint("CENTER", "CENTER", "CENTER", 190);
    self.zombiesCounter.alpha = 0;
    
    while(1)
    {
        zombieCount = get_enemy_count() + level.zombie_total;
        
        if(zombieCount != 0)
        {
            self.zombiesCounter setText("Zombies: ^1" + zombieCount);
            if(self.zombiesCounter.alpha != 1)
            {
                self.zombiesCounter fadeOverTime(0.5);
                self.zombiesCounter.alpha = 1;
            }
        }
        else
        {
            self.zombiesCounter setText("Zombies: ^6" + zombieCount);
            for(i = 0; i < 15; i++)
            {
                if(self.zombiesCounter.alpha == 1)
                {
                    self.zombiesCounter fadeOverTime(0.5);
                    self.zombiesCounter.alpha = 0;
                }
                else
                {
                    self.zombiesCounter fadeOverTime(0.5);
                    self.zombiesCounter.alpha = 1;
                }
                wait 0.5;
            }
            level waittill("start_of_round");
        }
        wait 0.05;
    }
}

get_enemy_count()
{
    enemies = [];
    valid_enemies = [];
    
    enemies = GetAiSpeciesArray("axis", "all");
    
    for(i = 0; i < enemies.size; i++)
    {
        if(isDefined(enemies[i].ignore_enemy_count) && enemies[i].ignore_enemy_count)
        {
            continue;
        }
        valid_enemies[valid_enemies.size] = enemies[i];
    }
    
    return valid_enemies.size;
}