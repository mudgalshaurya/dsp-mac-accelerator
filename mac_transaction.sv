`timescale 1ns / 1ps
class mac_transaction;

rand logic signed[15:0] data_a,data_b;
rand logic en,clear,rst;

logic signed [39:0] acc_out;
endclass 