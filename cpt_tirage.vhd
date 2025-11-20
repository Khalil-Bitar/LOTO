----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/27/2025 12:06:26 PM
-- Design Name: 
-- Module Name: cpt_tirage - Behavioral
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
use ieee.numeric_std.ALL;

entity cpt_tirage is
    Port ( CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           valid : in STD_LOGIC;
           sortie : out STD_LOGIC_VECTOR (5 downto 0));
end cpt_tirage;

architecture Behavioral of cpt_tirage is
signal counter_valeur : unsigned(5 downto 0) := (others => '0');
begin
process (horloge, raz)
begin
   if raz = '1' then
      counter_valeur <= (others => '0');
   elsif horloge='0' and horloge'event then
    if (CE = '1') then
        if (valid='1') then
            if (counter_valeur = to_unsigned(49,6)) then
                counter_valeur <= to_unsigned(1,6);
            else
                counter_valeur <= counter_valeur + to_unsigned(1,6);
            end if;
        end if;
    end if; 
   end if;
sortie <= std_logic_vector(counter_valeur) ;
end process;
end Behavioral;
