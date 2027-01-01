package net.Louissi.Frey.global
{
   import flash.display.MovieClip;
   import net.Louissi.Frey.game.level.World;
   import net.Louissi.Frey.profile.GameProfile;
   
   public class GlobalVariables
   {
      
      public static var assets_game:MovieClip;
      
      public static var assets_sprites:MovieClip;
      
      public static var world:World;
      
      public static var gameProfile:GameProfile;
      
      public static var stats_units:Array = [[40,6,320,55,7,25,true,"Settler","Settlers are the hearth of your people.\nUse them to gather ressources\nand build structures.",""],[50,10,300,62,7,25,false,"Spearman","Peasants with spears.\nGood for a small fight.\nWeak against arrows.",""],[25,4,300,50,7,25,true,"Archer","Can attack from a distance, but very weak in melee.\nSupport Unit","Need Archery"],[120,20,300,55,7,25,false,"Swordman","Stronger and better equipped than the spearmen.\nVery effective in melee combat.","Need Barrack"],[175,30,500,130,12,40,false,"Mounted Swordman","Mounted on a horse, the swordmen is faster and can last longuer in battle.\n50% Chance of 2nd life.","Need Barrack"],[60,8,300,65,7,30,true,"Wizard","Support unit, will heal teammates around him. Extremely vulnerable in combat.","Need Wizard Tower"],[155,25,300,50,7,25,false,"Knight","Knights are the best soldiers we got. They are study and effective.","Need Fortress"],[200,35,500,110,12,40,false,"Mounted Knight","Once mounted on his warhorse, the Mounter Knight is almost unstoppable.\n50% Chance of 2nd life.\nSpecial Charge Attack"
      ,"Need Fortress"],[300,75,300,40,16,30,true,"Catapult","Slow and Steady it goes, but once in position, it unleashes hell. Just make sure to protect it well.","Need Fortress and Blacksmith"],[50,10,300,65,7,25,false,"Spearman"],[25,4,300,50,7,25,true,"Archer"],[80,12,300,55,7,25,false,"Swordman"],[200,30,300,45,10,35,false,"Berzerk"],[60,8,300,65,7,30,true,"Warlock"],[150,25,300,50,7,20,false,"Dark Knight"],[200,35,500,110,12,40,false,"Dark Knight"],[300,50,300,40,16,35,true,"Catapult"],[80,15,300,65,7,25,false,"Troll Spearman"],[30,3,300,45,7,25,true,"Troll Archer"],[150,15,300,55,7,25,false,"Troll Warrior"],[50,8,300,70,7,25,true,"Troll Chaman"],[20,5,300,70,14,25,false,"Spider"],[500,60,300,50,30,25,false,"Alpha Spider"],[5,0,300,90,15,35,false,"Deer"],[5,0,300,50,10,20,false,"Chicken"],[5,0,300,35,13,25,false,"Pig"],[5000,50,400,70,18,40,false,"Lord Vilereck"]];
      
      public static var stats_buildings:Array = [["Hut",150,10,35,65,250,"Recruit Settlers and gather ressources",""],["Chicken Farm",200,15,30,40,150,"Generates chikens for food","Need a Hut"],["Pig Farm",300,20,30,40,150,"Generates pigs for food","Need a Hut"],["Barracks",500,30,55,80,150,"Train the best swordmen in the realm","Need a Hut"],["Archery",500,30,55,80,150,"Train the finest Archers","Need a Hut"],["Blacksmith",650,60,45,85,150,"Upgrade your troops here","Need Barrack or Archery"],["Wizard Tower",650,60,45,150,200,"Recruit Wizards that will help you in battle"," Need Barrack or Archery"],["Watch Tower",750,20,35,115,400,"Mounted with an archer, this tower is great to keep an area safe.","Need Archery"],["Watch Tower",750,20,35,115,400,"",""],["Tent",250,10,40,70,100,"",""],["Cage",20,40,15,40,100,"",""],["Tower",1200,60,35,110,450,"Mounted with two archers, this tower is much more durable and damaging.","Need Archery"],["Tower",1200,60,35,110,450,"",""],["Fortress",3000,120,80,160
      ,400,"Recruit Knights and Catapults.","Need Barrack and Archery"],["Fortress",3000,100,80,160,400,"",""]];
      
      public static var stats_ressources:Array = [["Tree",200],["Rock Mine",150],["Iron Mine",175],["Gold Mine",500],["Deer Meat",500],["Chicken Meat",500],["Pig Meat",500]];
      
      public static var cost_units:Array = [[20,0,0,0,10,1],[40,0,0,0,20,1],[40,5,0,0,20,1],[50,0,10,0,50,1],[75,0,20,5,75,2],[75,0,0,50,50,1],[100,0,15,15,75,1],[125,0,30,25,100,2],[200,25,25,25,100,3]];
      
      public static var cost_buildings:Array = [[50,0,0,0,0,-10],[75,0,0,0,0,0],[150,25,0,0,0,0],[150,0,0,0,0,0],[150,0,0,0,0,0],[200,100,0,0,0,0],[150,150,0,0,0,0],[100,0,0,0,0,0],[100,0,0,0,0,0],[200,0,0,0,0,0],[20,0,0,0,0,0],[50,175,20,0,0,0],[50,200,10,0,0,0],[0,500,25,50,0,-20],[0,500,50,100,0,0]];
      
      public static var cost_upgrades:Array = [[100,0,0,0,0,0],[150,0,50,0,0,0],[100,25,0,0,0,0],[150,50,25,0,0,0],[150,0,50,0,0,0],[300,0,100,50,0,0],[0,0,100,0,0,0],[0,0,150,50,0,0],[150,15,0,0,0,0],[300,50,25,0,0,0],[200,150,50,50,0,0],[50,0,100,50,0,0],[0,0,0,200,0,0],[0,0,0,200,0,0]];
      
      public static var stats_upgrades:Array = [["Sharp Spears","+2 Spearmen damage",2],["Mighty Spears","+5 Spearmen damage",3],["Sharp Arrow Tips","+1 Archers damage",1],["Mighty Arrow Tips","+3 Archers damage",2],["Sharp Swords","+5 Swordmen damage",5],["Mighty Swords","+12 Swordmen damage",7],["Boiled Leather","+10% Infantry Hp",0.1],["Fine Armors","+20% Infantry Hp",0.1],["Stiff Bows","+10% Archers Range",0.1],["War Bows","+20% Archers damage",0.1],["SiegeCraft","+25% Catapult Range",0.25],["Fine Horseshoes","+20% Horse Speed",0.2],["Glory","+25% Mounted Knight Mana",0.25],["Spell Mastery","+15% Wizard Mana",0.15]];
      
      public function GlobalVariables()
      {
         super();
      }
   }
}

