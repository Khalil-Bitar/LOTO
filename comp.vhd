----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/04/2025 02:27:17 PM
-- Design Name: 
-- Module Name: comp - Behavioral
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


entity comp is
    Port ( nombre_courant : in STD_LOGIC_VECTOR (5 downto 0);
           val1 : in STD_LOGIC_VECTOR (5 downto 0);
           val2 : in STD_LOGIC_VECTOR (5 downto 0);
           val3 : in STD_LOGIC_VECTOR (5 downto 0);
           val4 : in STD_LOGIC_VECTOR (5 downto 0);
           val5 : in STD_LOGIC_VECTOR (5 downto 0);
           val6 : in STD_LOGIC_VECTOR (5 downto 0);
           result_comparaison : out STD_LOGIC);
end comp;

architecture Behavioral of comp is
begin
process(nombre_courant,val1,val2,val3,val4,val5,val6)
begin
   if (unsigned(nombre_courant) = unsigned(val1)) then
        result_comparaison <= '1';
   elsif (unsigned(nombre_courant) = unsigned(val2)) then
        result_comparaison <= '1';
   elsif (unsigned(nombre_courant) = unsigned(val3)) then
        result_comparaison <= '1';
   elsif (unsigned(nombre_courant) = unsigned(val4)) then
        result_comparaison <= '1';
   elsif (unsigned(nombre_courant) = unsigned(val5)) then
        result_comparaison <= '1';
   elsif (unsigned(nombre_courant) = unsigned(val6)) then
        result_comparaison <= '1';
   else
        result_comparaison <= '0';
   end if;
end process;

end Behavioral;
