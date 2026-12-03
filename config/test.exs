import Config

# Route every request to a Req.Test stub, so no test reaches the real API.
# Tests stub per process with `req_options: [plug: {Req.Test, ...}]` or
# `Req.Test.stub(ApifyClient.ReqStub, ...)`.
config :apify_client, req_options: [plug: {Req.Test, ApifyClient.ReqStub}]
