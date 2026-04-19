using Avalonia.Controls;
using MatheLavka.ViewModels;
using System;

namespace MatheLavka.Views
{
    public partial class ServiceDialog : Window
    {
        public ServiceDialog()
        {
            InitializeComponent();
            // DataContext должен быть установлен извне!
            // Обработчики кнопок привязываем после установки DataContext
        }

        protected override void OnDataContextChanged(EventArgs e)
        {
            base.OnDataContextChanged(e);
            if (DataContext is ServiceDialogViewModel vm)
            {
                OkButton.Click += (_, _) => Close(vm.Service);
                CancelButton.Click += (_, _) => Close(null);
            }
        }
    }
}