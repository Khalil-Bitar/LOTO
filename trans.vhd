----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 10:21:11 AM
-- Design Name: 
-- Module Name: trans - Behavioral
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
use IEEE.Numeric_Std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity trans is
    Port ( nbre_binaire : in STD_LOGIC_VECTOR (5 downto 0);
           S_diz : out STD_LOGIC_VECTOR (6 downto 0);
           S_uni : out STD_LOGIC_VECTOR (6 downto 0));
end trans;

architecture Behavioral of trans is
signal signaldiz : unsigned(6 downto 0) ;
signal signaluni : unsigned(6 downto 0);
begin
process(nbre_binaire)
begin
case nbre_binaire is


    when "000000" =>
        signaldiz <= "0000001";
        signaluni <= "1001111";
    when "000001" =>
        signaldiz <= "0000001";
        signaluni <= "0010010";
    when "000010" =>
        signaldiz <= "0000001";
        signaluni <= "0000110";
    when "000011" =>
        signaldiz <= "0000001";
        signaluni <= "1001100";
    when "000100" =>
        signaldiz <= "0000001";
        signaluni <= "0100100";
    when "000101" =>
        signaldiz <= "0000001";
        signaluni <= "0100000";
    when "000110" =>
        signaldiz <= "0000001";
        signaluni <= "0001111";
    when "000111" =>
        signaldiz <= "0000001";
        signaluni <= "0000000";
    when "001000" =>
        signaldiz <= "0000001";
        signaluni <= "0000100";
        
    when "001001" =>
        signaldiz <= "1001111";
        signaluni <= "0000001";    
    when "001010" =>
        signaldiz <= "1001111";
        signaluni <= "1001111";
    when "001011" =>
        signaldiz <= "1001111";
        signaluni <= "0010010";
    when "001100" =>
        signaldiz <= "1001111";
        signaluni <= "0000110";
    when "001101" =>
        signaldiz <= "1001111";
        signaluni <= "1001100";
    when "001110" =>
        signaldiz <= "1001111";
        signaluni <= "0100100";
    when "001111" =>
        signaldiz <= "1001111";
        signaluni <= "0100000";
    when "010000" =>
        signaldiz <= "1001111";
        signaluni <= "0001111";
    when "010001" =>
        signaldiz <= "1001111";
        signaluni <= "0000000";
    when "010010" =>
        signaldiz <= "1001111";
        signaluni <= "0000100";
        
    when "010011" =>
        signaldiz <= "0010010";
        signaluni <= "0000001";    
    when "010100" =>
        signaldiz <= "0010010";
        signaluni <= "1001111";
    when "010101" =>
        signaldiz <= "0010010";
        signaluni <= "0010010";
    when "010110" =>
        signaldiz <= "0010010";
        signaluni <= "0000110";
    when "010111" =>
        signaldiz <= "0010010";
        signaluni <= "1001100";
    when "011000" =>
        signaldiz <= "0010010";
        signaluni <= "0100100";
    when "011001" =>
        signaldiz <= "0010010";
        signaluni <= "0100000";
    when "011010" =>
        signaldiz <= "0010010";
        signaluni <= "0001111";
    when "011011" =>
        signaldiz <= "0010010";
        signaluni <= "0000000";
    when "011100" =>
        signaldiz <= "0010010";
        signaluni <= "0000100";
        
    
    when "011101" =>
        signaldiz <= "0000110";
        signaluni <= "0000001";    
    when "011111" =>
        signaldiz <= "0000110";
        signaluni <= "1001111";
    when "100000" =>
        signaldiz <= "0000110";
        signaluni <= "0010010";
    when "100001" =>
        signaldiz <= "0000110";
        signaluni <= "0000110";
    when "100010" =>
        signaldiz <= "0000110";
        signaluni <= "1001100";
    when "100011" =>
        signaldiz <= "0000110";
        signaluni <= "0100100";
    when "100100" =>
        signaldiz <= "0000110";
        signaluni <= "0100000";
    when "100101" =>
        signaldiz <= "0000110";
        signaluni <= "0001111";
    when "100111" =>
        signaldiz <= "0000110";
        signaluni <= "0000000";
    when "101000" =>
        signaldiz <= "0000110";
        signaluni <= "0000100";
   

    when "101001" =>
        signaldiz <= "1001100";
        signaluni <= "0000001";    
    when "101010" =>
        signaldiz <= "1001100";
        signaluni <= "1001111";
    when "101011" =>
        signaldiz <= "1001100";
        signaluni <= "0010010";
    when "101100" =>
        signaldiz <= "1001100";
        signaluni <= "0000110";
    when "101101" =>
        signaldiz <= "1001100";
        signaluni <= "1001100";
    when "101110" =>
        signaldiz <= "1001100";
        signaluni <= "0100100";
    when "101111" =>
        signaldiz <= "1001100";
        signaluni <= "0100000";
    when "110000" =>
        signaldiz <= "1001100";
        signaluni <= "0001111";
    when "110001" =>
        signaldiz <= "1001100";
        signaluni <= "0000000";
    when "110010" =>
        signaldiz <= "1001100";
        signaluni <= "0000100";
   when others =>
        signaldiz <= "1111111";
        signaluni <= "1111111";
end case;
end process;


end Behavioral;
