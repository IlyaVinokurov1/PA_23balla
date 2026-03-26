using Microsoft.EntityFrameworkCore;
using PA_Demo.Models;
using System.Collections.Generic;

namespace PA_Demo.Data
{
    public class AppDbContext : DbContext
    {
        public DbSet<User> Users { get; set; }
        public DbSet<Product> Products { get; set; }
        public DbSet<Category> Categories { get; set; }
        public DbSet<Manufacturer> Manufacturers { get; set; }
        public DbSet<Supplier> Suppliers { get; set; }
        public DbSet<Order> Orders { get; set; }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseSqlServer(@"Data Source=DESKTOP-EBMNJB3\SQLEXPRESS;Initial Catalog=ShoeStore2;Integrated Security=True;TrustServerCertificate=True");
        }

        // БЕЗ OnModelCreating - пусть EF сам все делает по соглашениям
    }
}