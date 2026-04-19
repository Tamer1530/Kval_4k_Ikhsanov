using System;

namespace MatheLavka.Models
{
    public class Service
    {
        public int Id { get; set; }
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
        public decimal Price { get; set; }
        public string Collection { get; set; } = string.Empty;
        public DateTime UpdatedAt { get; set; }
    }
}