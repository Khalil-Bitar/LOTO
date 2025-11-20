----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 10:05:06 AM
-- Design Name: 
-- Module Name: mux6 - Behavioral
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


entity mux6 is
    Port ( commande : in STD_LOGIC_VECTOR (2 downto 0);
           R1 : in STD_LOGIC_VECTOR (5 downto 0);
           R2 : in STD_LOGIC_VECTOR (5 downto 0);
           R3 : in STD_LOGIC_VECTOR (5 downto 0);
           R4 : in STD_LOGIC_VECTOR (5 downto 0);
           R5 : in STD_LOGIC_VECTOR (5 downto 0);
           R6 : in STD_LOGIC_VECTOR (5 downto 0);
           S : out STD_LOGIC_VECTOR (5 downto 0));
end mux6;

architecture Behavioral of mux6 is

begin
process(commande)
begin
    if commande = "000" then
        S <= R1;
    elsif commande = "001" then
        S <= R2;
    elsif commande = "010" then
        S <= R3;
    elsif commande = "011" then
        S <= R4;
    elsif commande = "100" then
        S <= R5;
    elsif commande = "101" then
        S <= R6;
    end if;
end process;
end Behavioral;
