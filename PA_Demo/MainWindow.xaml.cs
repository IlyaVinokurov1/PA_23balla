using System.Windows;
using PA_Demo.Models;
using PA_Demo.Views;

namespace PA_Demo
{
    public partial class MainWindow : Window
    {
        public User CurrentUser { get; set; }

        public MainWindow()
        {
            InitializeComponent();
            MainFrame.Navigate(new LoginPage());
        }
    }
}