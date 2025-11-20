----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/04/2025 02:18:11 PM
-- Design Name: 
-- Module Name: cpt_valeurs - Behavioral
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

entity cpt_valeurs is
    Port ( CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           increment : in STD_LOGIC;
           raz : in STD_LOGIC;
           sortie : out STD_LOGIC_VECTOR (2 downto 0));
end cpt_valeurs;

architecture Behavioral of cpt_valeurs is

signal counter_valeur : unsigned(2 downto 0) := (others => '0');
begin
process (horloge, raz)
begin
   if raz = '1' then
      counter_valeur <= (others => '0');
   elsif horloge='0' and horloge'event then
    if (CE = '1') then
        if (increment='1') then
            if (counter_valeur = to_unsigned(6,3)) then
                counter_valeur <= to_unsigned(6,3);
            else
                counter_valeur <= counter_valeur + to_unsigned(1,3);
            end if;
        end if;
    end if; 
   end if;
sortie <= std_logic_vector(counter_valeur) ;
end process;

end Behavioral;
