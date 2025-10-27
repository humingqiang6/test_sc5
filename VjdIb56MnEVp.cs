using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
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
            var randomNumbers = new int[5];
            var random = new Random();
            
            for (int i = 0; i < 5; i++)
            {
                randomNumbers[i] = random.Next(1, 100);
            }
            
            return Ok(randomNumbers);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            
            return Ok(new { Id = id, Value = randomNumber });
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] int count)
        {
            if (count <= 0 || count > 100)
            {
                return BadRequest("Count must be between 1 and 100");
            }
            
            var randomNumbers = new int[count];
            var random = new Random();
            
            for (int i = 0; i < count; i++)
            {
                randomNumbers[i] = random.Next(1, 100);
            }
            
            return Ok(randomNumbers);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] int value)
        {
            return Ok(new { Id = id, Value = value, Message = "Value updated successfully" });
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return Ok(new { Id = id, Message = "Value deleted successfully" });
        }
    }
}