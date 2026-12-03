const std = @import("std");


pub fn Day2(allocator: std.mem.Allocator, io: std.Io) !void
{
    const cwd = std.Io.Dir.cwd();
    const inputs = try cwd.openFile(io, "inputs/day2.txt", .{});
    defer inputs.close(io);
    
    const buffer: []u8 = try allocator.alloc(u8, 1024);
    defer allocator.free(buffer);

    const bytesRead = try inputs.readPositionalAll(io, buffer, 0);
    const numChars = bytesRead / @sizeOf(u8);

    var hashMap: std.AutoHashMap(u8, u32) = .init(allocator); // char -> count
    defer hashMap.deinit();

    for (waypoints) |char|
    {
        try hashMap.put(char, 0);
    }

    var currentWaypoint: u8 = 'r';
    var totalDistance: u32 = 0;

    for (0..numChars) |index|
    {
        totalDistance += _CalculateDistance(currentWaypoint, buffer[index]);
        currentWaypoint = buffer[index];

        const count = hashMap.get(buffer[index]);
        try hashMap.put(buffer[index], count.? + 1);
    }

    std.debug.print("Answer for part 1: {d}\n", .{ totalDistance });
    
    totalDistance = 0;

    // r's first
    const rCount = hashMap.get('r').?;
    totalDistance = rCount * 6;

    // r -> v
    totalDistance += 5;
    const vCount = hashMap.get('v').? - 1;
    totalDistance += vCount * 6;

    // v -> b
    totalDistance += 5;
    const bCount = hashMap.get('b').? - 1;
    totalDistance += bCount * 6;
    
    // we skip g since there are no g's in the input

    // b -> y
    totalDistance += 4;
    const yCount = hashMap.get('y').? - 1;
    totalDistance += yCount * 6;

    // y -> o
    totalDistance += 5;
    const oCount = hashMap.get('o').? - 1;
    totalDistance += oCount * 6;

    std.debug.print("Answer for part 2: {d}\n", .{ totalDistance });
}   


fn _CalculateDistance(currentChar: u8, targetChar: u8) u32
{
    if (currentChar == targetChar)
        return 6;

    var currentCharIndex = _GetCharIndex(currentChar);
    const targetCharIndex = _GetCharIndex(targetChar);
    
    if (currentCharIndex == 100 or targetCharIndex == 100)
        @panic("100, something has gone wrong.");

    if (targetCharIndex > currentChar)
        return targetCharIndex - currentCharIndex;

    var steps: u32 = 0;
    
    while (currentCharIndex != targetCharIndex)
    {
        currentCharIndex = (currentCharIndex + 1) % 6;
        steps += 1;
    }

    return steps;
}

fn _GetCharIndex(char: u8) u32
{
    return switch (char)
    {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => 100,
    };
}


const waypoints: [6]u8 = .{ 'r', 'o', 'y', 'g', 'b', 'v' };
