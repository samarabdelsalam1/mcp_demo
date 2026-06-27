class GetUserInfoTool < MCP::Tool
    description "Get information about a specific user"

    # This tool requires a user ID as an argument
    input_schema(properties: {
        id: {
                type: "integer",
                description: "The ID of the user to retrieve"
            }

        },
        required: ["id"]
    )

    def self.call(server_context: nil, **args) 
        user = User.find(args[:id])
        result = if user
             "User found: #{user.name}, Email: #{user.email}"
        else
                "User not found"
        end
        MCP::Tool::Response.new([
            { type: "text", text: result }
        ])
    end
end