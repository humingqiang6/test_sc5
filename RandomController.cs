using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Value = $"Random value for ID {id}",
                RandomNumber = new Random().Next(1, 1000)
            };

            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new {
                OriginalInput = input,
                ProcessedValue = $"Processed: {input?.Data}",
                GeneratedId = new Random().Next(1000, 9999)
            };

            return CreatedAtAction(nameof(Get), new { id = result.GeneratedId }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new {
                Id = id,
                UpdatedValue = $"Updated with: {input.Data}",
                Timestamp = DateTime.UtcNow
            };

            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new {
                Id = id,
                Message = "Random item deleted successfully",
                DeletedAt = DateTime.UtcNow
            };

            return Ok(result);
        }
    }

    public class RandomInputModel
    {
        public string? Data { get; set; }
        public int? Number { get; set; }
        public bool? Flag { get; set; }
    }
}