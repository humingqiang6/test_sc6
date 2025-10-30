using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class NmtrsbvaydController : ControllerBase
    {
        private readonly ILogger<NmtrsbvaydController> _logger;

        public NmtrsbvaydController(ILogger<NmtrsbvaydController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new
            {
                id = new Random().Next(1, 100),
                name = "Random Item",
                timestamp = DateTime.UtcNow
            };
            
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            var randomValue = new
            {
                id = id,
                name = $"Random Item {id}",
                value = new Random().NextDouble() * 100
            };
            
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("Received POST request with data");
            
            // In a real application, you would process the data here
            var response = new
            {
                success = true,
                message = "Data received successfully",
                receivedAt = DateTime.UtcNow
            };
            
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            _logger.LogInformation($"Received PUT request for ID {id}");
            
            var response = new
            {
                success = true,
                message = $"Item {id} updated successfully",
                id = id
            };
            
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            _logger.LogInformation($"Received DELETE request for ID {id}");
            
            var response = new
            {
                success = true,
                message = $"Item {id} deleted successfully"
            };
            
            return Ok(response);
        }
    }
}