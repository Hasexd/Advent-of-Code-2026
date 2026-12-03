const std = @import("std");

const Day1 = @import("day1.zig").Day1;
const Day2 = @import("day2.zig").Day2;

pub fn main(init: std.process.Init) !void 
{
    std.debug.print("----------------- Day 1 -----------------\n", .{});
    Day1(init.gpa, init.io) catch @panic("Day 1 threw an error.");
    std.debug.print("\n----------------- Day 2 -----------------\n", .{});
    Day2(init.gpa, init.io) catch @panic("Day2 threw an error.");
}
