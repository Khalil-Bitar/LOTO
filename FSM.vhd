----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2025 10:50:46 AM
-- Design Name: 
-- Module Name: FSM - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM is
    Port ( horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           CE : in STD_LOGIC;
           Bouton : in STD_LOGIC;
           Recommence : in STD_LOGIC;
           Val_cpt : in STD_LOGIC_VECTOR (2 downto 0);
           tempo : in STD_LOGIC;
           enable_cpt : out STD_LOGIC;
           load_reg : out STD_LOGIC;
           led_V : out STD_LOGIC;
           led_R : out STD_LOGIC);
end FSM;

architecture Behavioral of FSM is

 type state_type is (Init, Attente, Comparaison, Retirage, Compte, Sauvegarde, Fin);
   signal state, next_state : state_type;
   
begin
   SYNC_PROC: process (horloge,raz)
   begin
   if (raz = '1') then
        state <= INIT;
   elsif (horloge'event and horloge = '1') then
    if (CE = '1') then
        state <= next_state;
         end if;
    end if;
   end process;


   OUTPUT_DECODE: process (state)
   begin
   case (state) is
      when INIT =>
         enable_cpt <= '0';
         load_reg <= '0';
         led_V <= '1';
         led_R <= '0';
      when Attente => 
         enable_cpt <= '0';
         load_reg <= '0';
         led_V <= '1';
         led_R <= '1';
      when Comparaison => 
         enable_cpt <= '0';
         load_reg <= '0';
         led_V <= '1';
         led_R <= '0';
      when Retirage => 
         enable_cpt <= '0';
         load_reg <= '0';
         led_V <= '0';
         led_R <= '1';
      when Compte => 
         enable_cpt <= '1';
         load_reg <= '0';
         led_V <= '1';
         led_R <= '0';
      when Sauvegarde =>  
         enable_cpt <= '0';
         load_reg <= '1';
         led_V <= '1';
         led_R <= '0';
      when FIN  => 
         enable_cpt <= '0';
         load_reg <= '0';
         led_V <= '1';
         led_R <= '1';
      end case;
   end process;

   NEXT_STATE_DECODE: process (state, Bouton, Recommence, Val_cpt)
   begin
      case (state) is
         when INIT =>
            if Bouton = '1' then
               next_state <= Attente;
            else
               next_state <= INIT;
            end if;
         when Attente =>
            if Bouton = '1' then
               next_state <= Attente;
            else 
               next_state <= Comparaison;
            end if;
         when Comparaison =>
            if Recommence = '1' then
               next_state <= Retirage;
            else
               next_state <= Compte;
            end if;
         when Retirage =>
             if Bouton = '1' then
               next_state <= Attente;
            else 
               next_state <= Retirage;
            end if;
         when Compte =>
            next_state <= Sauvegarde;
         when Sauvegarde =>
             if Val_Cpt = "110" then
               next_state <= Fin;
            else 
               next_state <= INIT;
            end if;
         when Fin => 
            next_state <= Fin ;     
      end case;
   end process;


end Behavioral;
