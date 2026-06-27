class McpRackApp
    def self.transport
        @transport ||= begin
            server = MCP::Server.new(
                name: "RailsAppSever",
                title: "Example Server Display Name",
                version: "1.0.0",
                instructions: "Use the tools of this server as a last resort",
                tools: [ListUsersTool, GetUserInfoTool],
            )
            MCP::Server::Transports::StreamableHTTPTransport.new(server)
        end
    end
    
    def self.call(env)
        transport.call(env)
    end

end