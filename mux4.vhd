----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 10:17:34 AM
-- Design Name: 
-- Module Name: mux4 - Behavioral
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

entity mux4 is
    Port ( commande : in STD_LOGIC_VECTOR (1 downto 0);
           E0 : in STD_LOGIC_VECTOR (6 downto 0);
           E1 : in STD_LOGIC_VECTOR (6 downto 0) := "1111110";
           E2 : in STD_LOGIC_VECTOR (6 downto 0);
           E3 : in STD_LOGIC_VECTOR (6 downto 0);
           S : out STD_LOGIC_VECTOR (6 downto 0));
end mux4;

architecture Behavioral of mux4 is
begin
process(commande)
begin
    if commande = "00" then
        S <= E0;
    elsif commande = "01" then
        S <= E1;
    elsif commande = "10" then
        S <= E2;
    elsif commande = "11" then
        S <= E3;
    end if;
end process;
end Behavioral;
