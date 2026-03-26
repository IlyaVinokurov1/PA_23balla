using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using Microsoft.EntityFrameworkCore;
using PA_Demo.Data;
using PA_Demo.Models;

namespace PA_Demo.Views
{
    public partial class ProductsPage : Page
    {
        private AppDbContext _context;
        private User _currentUser;
        
        public ProductsPage(User user)
        {
            InitializeComponent();
            _context = new AppDbContext();
            _currentUser = user;
            
            // Отображаем ФИО пользователя
            txtUserInfo.Text = user.FullName;
        }
        
        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            LoadProducts();
        }
        
        private void LoadProducts()
        {
            // Загружаем товары
            var products = _context.Products
                .Include(p => p.Category)
                .Include(p => p.Manufacturer)
                .Include(p => p.Supplier)
                .ToList();
            
            dgProducts.ItemsSource = products;
            
            // Применяем подсветку строк
            dgProducts.LoadingRow += (s, e) =>
            {
                var product = e.Row.DataContext as Product;
                if (product != null)
                {
                    // Скидка > 15% - фон #2E8B57
                    if (product.Discount > 15)
                    {
                        e.Row.Background = new SolidColorBrush((Color)ColorConverter.ConvertFromString("#2E8B57"));
                    }
                    // Товара нет на складе - голубой
                    else if (product.Quantity <= 0)
                    {
                        e.Row.Background = Brushes.LightBlue;
                    }
                    // Обычный фон
                    else
                    {
                        e.Row.Background = Brushes.White;
                    }
                }
            };
        }
        
        private void Logout_Click(object sender, RoutedEventArgs e)
        {
            var mainWindow = (MainWindow)Application.Current.MainWindow;
            mainWindow.CurrentUser = null;
            mainWindow.MainFrame.Navigate(new LoginPage());
        }
    }
}