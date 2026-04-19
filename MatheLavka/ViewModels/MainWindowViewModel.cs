using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using MatheLavka.Models;
using MatheLavka.Services;
using MatheLavka.Views;
using System;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading.Tasks;
using System.Windows.Input;

namespace MatheLavka.ViewModels
{
    public class MainWindowViewModel : ViewModelBase
    {
        private readonly DatabaseService _db = new();
        private int _page = 1;
        private const int PageSize = 10;
        private int _totalPages;

        private ObservableCollection<Service> _services = new();
        public ObservableCollection<Service> Services
        {
            get => _services;
            set => SetField(ref _services, value);
        }

        private Service? _selected;
        public Service? SelectedService
        {
            get => _selected;
            set
            {
                if (SetField(ref _selected, value))
                {
                    ((RelayCommand)EditCommand).RaiseCanExecuteChanged();
                    ((RelayCommand)DeleteCommand).RaiseCanExecuteChanged();
                }
            }
        }

        private string _pageInfo = "";
        public string PageInfo
        {
            get => _pageInfo;
            set => SetField(ref _pageInfo, value);
        }

        public ICommand AddCommand { get; }
        public ICommand EditCommand { get; }
        public ICommand DeleteCommand { get; }
        public ICommand NextCommand { get; }
        public ICommand PrevCommand { get; }
        public ICommand SortCommand { get; }

        public MainWindowViewModel()
        {
            AddCommand = new RelayCommand(async () => await AddAsync());
            EditCommand = new RelayCommand(async () => await EditAsync(), () => SelectedService != null);
            DeleteCommand = new RelayCommand(async () => await DeleteAsync(), () => SelectedService != null);
            NextCommand = new RelayCommand(() => { if (_page < _totalPages) { _page++; Load(); } });
            PrevCommand = new RelayCommand(() => { if (_page > 1) { _page--; Load(); } });
            SortCommand = new RelayCommand(() => Services = new ObservableCollection<Service>(Services.OrderBy(s => s.Name)));

            Load();
        }

        private void Load()
        {
            var list = _db.GetServices(_page, PageSize, out int total);
            _totalPages = (int)Math.Ceiling(total / (double)PageSize);
            Services = new ObservableCollection<Service>(list);
            PageInfo = $"Страница {_page} из {_totalPages}";
        }

        private Window? MainWindow => (App.Current?.ApplicationLifetime as IClassicDesktopStyleApplicationLifetime)?.MainWindow;

        private async Task AddAsync()
        {
            var vm = new ServiceDialogViewModel();
            var dlg = new ServiceDialog { DataContext = vm };
            var res = await dlg.ShowDialog<Service?>(MainWindow!);
            if (res != null)
            {
                _db.AddService(res);
                Load();
            }
        }

        private async Task EditAsync()
        {
            if (SelectedService == null) return;
            // Создаём копию
            var copy = new Service
            {
                Id = SelectedService.Id,
                Name = SelectedService.Name,
                Description = SelectedService.Description,
                Price = SelectedService.Price,
                Collection = SelectedService.Collection
            };
            var vm = new ServiceDialogViewModel(copy);
            var dlg = new ServiceDialog { DataContext = vm };
            var res = await dlg.ShowDialog<Service?>(MainWindow!);
            if (res != null)
            {
                _db.UpdateService(res);
                Load();
            }
        }

        private async Task DeleteAsync()
        {
            if (SelectedService == null) return;
            var confirm = await ShowConfirmDialog($"Удалить '{SelectedService.Name}'?");
            if (confirm)
            {
                _db.DeleteService(SelectedService.Id);
                Load();
            }
        }



        private Task<bool> ShowConfirmDialog(string msg)
        {
            var tcs = new TaskCompletionSource<bool>();
            var wnd = new Window
            {
                Title = "Подтверждение",
                Width = 300,
                Height = 120,
                WindowStartupLocation = WindowStartupLocation.CenterOwner
            };
            var sp = new StackPanel { Margin = new Thickness(10) };
            sp.Children.Add(new TextBlock { Text = msg });
            var btnPanel = new StackPanel
            {
                Orientation = Avalonia.Layout.Orientation.Horizontal,
                HorizontalAlignment = Avalonia.Layout.HorizontalAlignment.Center
            };
            var yes = new Button { Content = "Да", Width = 70 };
            var no = new Button { Content = "Нет", Width = 70, Margin = new Thickness(10, 0, 0, 0) };
            yes.Click += (_, _) => { tcs.SetResult(true); wnd.Close(); };
            no.Click += (_, _) => { tcs.SetResult(false); wnd.Close(); };
            btnPanel.Children.Add(yes);
            btnPanel.Children.Add(no);
            sp.Children.Add(btnPanel);
            wnd.Content = sp;
            wnd.ShowDialog(MainWindow!);
            return tcs.Task;
        }
    }
}