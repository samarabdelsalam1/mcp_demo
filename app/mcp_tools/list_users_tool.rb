class ListUsersTool < MCP::Tool
    description "List all users in the system"

    # no arguments are required for this tool
    input_schema(properties: {})

    def self.call(server_context: nil, **args) 
        users = User.all.to_a
        MCP::Tool::Response.new([
            { type: "text", text: users.to_json }
        ])
    end
end