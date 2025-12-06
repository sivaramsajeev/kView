const std = @import("std");
const httpz = @import("httpz");
const kafka = @import("kafka");

const handlers = @import("handlers.zig");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
    defer {
        if (gpa.deinit() == .leak) @panic("Memory leaked");
    }

    const bootstrap_servers = try getBootstrapServers(allocator);
    defer {
        const slice = std.mem.span(bootstrap_servers);
        allocator.free(slice);
    }

    var config_builder = kafka.ConfigBuilder.get();
    const conf = config_builder
        .with("bootstrap.servers", bootstrap_servers)
        .build();

    const kafka_client = kafka.AdminApiClient.init(conf);
    defer kafka_client.deinit();

    var app: handlers.App = .{
        .allocator = allocator,
        .kafka_client = kafka_client,
    };

    var server = try httpz.Server(*handlers.App).init(allocator, .{ .port = 1234 }, &app);
    defer {
        server.stop();
        server.deinit();
    }

    var router = try server.router(.{});
    router.get("/api/topics", handlers.getTopics, .{});
    router.get("/api/brokers", handlers.getBrokers, .{});
    try server.listen();
}

fn getBootstrapServers(allocator: std.mem.Allocator) ![*c]const u8 {
    const bootstrap_servers = try std.process.getEnvVarOwned(allocator, "KAFKA_BOOTSTRAP_SERVERS");
    const c_bootstrap_servers = try allocator.dupeZ(u8, bootstrap_servers);
    allocator.free(bootstrap_servers);
    return c_bootstrap_servers;
}
