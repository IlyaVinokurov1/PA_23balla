using System;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using Microsoft.EntityFrameworkCore;
using PA_Demo.Data;
using PA_Demo.Models;

namespace PA_Demo.Views
{
    public partial class LoginPage : Page
    {
        private AppDbContext _context;

        public LoginPage()
        {
            InitializeComponent();
            _context = new AppDbContext();
        }

        private void Login_Click(object sender, RoutedEventArgs e)
        {
            string login = txtLogin.Text;
            string password = txtPassword.Password;

            var user = _context.Users.FirstOrDefault(u => u.Login == login && u.Password == password);

            if (user != null)
            {
                // Переход на страницу товаров
                var mainWindow = (MainWindow)Application.Current.MainWindow;
                mainWindow.CurrentUser = user;
                mainWindow.MainFrame.Navigate(new ProductsPage(user));
            }
            else
            {
                txtError.Text = "Неверный логин или пароль";
                txtError.Visibility = Visibility.Visible;
            }
        }

        private void Guest_Click(object sender, RoutedEventArgs e)
        {
            var guest = new User
            {
                Id = 0,
                Login = "guest",
                FullName = "Гость",
                Role = "Guest"
            };

            var mainWindow = (MainWindow)Application.Current.MainWindow;
            mainWindow.CurrentUser = guest;
            mainWindow.MainFrame.Navigate(new ProductsPage(guest));
        }
    }
}