using MatheLavka.Models;
using System.Collections.Generic;

namespace MatheLavka.ViewModels
{
    public class ServiceDialogViewModel : ViewModelBase
    {
        public Service Service { get; set; }
        public List<string> Collections { get; } = new() { "Аниме", "Новый год", "Хэллоуин", "Киберпанк", "Нуар" };

        public ServiceDialogViewModel(Service? s = null)
        {
            Service = s ?? new Service { Collection = "Аниме" };
        }
    }
}