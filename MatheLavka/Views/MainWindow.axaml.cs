using Avalonia.Controls;
using MatheLavka.ViewModels;


//Салам_родным
namespace MatheLavka.Views
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
            DataContext = new MainWindowViewModel();
        }
    }
}