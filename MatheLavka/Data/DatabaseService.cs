using Npgsql;
using MatheLavka.Models;
using System;
using System.Collections.Generic;

namespace MatheLavka.Services
{
    public class DatabaseService
    {
        // ЗАМЕНИТЕ ПАРОЛЬ
        private readonly string _conn = "Host=localhost;Port=5432;Database=kval;Username=postgres;Password=local";

        public List<Service> GetServices(int page, int pageSize, out int total)
        {
            var list = new List<Service>();
            using var c = new NpgsqlConnection(_conn);
            c.Open();
            using (var cmd = new NpgsqlCommand("SELECT COUNT(*) FROM services", c))
                total = Convert.ToInt32(cmd.ExecuteScalar());
            var sql = @"SELECT id, name, description, price, collection, updated_at 
                        FROM services ORDER BY name LIMIT @ps OFFSET @off";
            using var cmd2 = new NpgsqlCommand(sql, c);
            cmd2.Parameters.AddWithValue("ps", pageSize);
            cmd2.Parameters.AddWithValue("off", (page - 1) * pageSize);
            using var r = cmd2.ExecuteReader();
            while (r.Read())
                list.Add(new Service
                {
                    Id = r.GetInt32(0),
                    Name = r.GetString(1),
                    Description = r.IsDBNull(2) ? null : r.GetString(2),
                    Price = r.GetDecimal(3),
                    Collection = r.GetString(4),
                    UpdatedAt = r.GetDateTime(5)
                });
            return list;
        }

        public void AddService(Service s)
        {
            using var c = new NpgsqlConnection(_conn);
            c.Open();
            var sql = "INSERT INTO services (name, description, price, collection) VALUES (@n, @d, @p, @c)";
            using var cmd = new NpgsqlCommand(sql, c);
            cmd.Parameters.AddWithValue("n", s.Name);
            cmd.Parameters.AddWithValue("d", s.Description ?? (object)DBNull.Value);
            cmd.Parameters.AddWithValue("p", s.Price);
            cmd.Parameters.AddWithValue("c", s.Collection);
            cmd.ExecuteNonQuery();
        }

        public void UpdateService(Service s)
        {
            using var c = new NpgsqlConnection(_conn);
            c.Open();
            var sql = "UPDATE services SET name=@n, description=@d, price=@p, collection=@c WHERE id=@id";
            using var cmd = new NpgsqlCommand(sql, c);
            cmd.Parameters.AddWithValue("n", s.Name);
            cmd.Parameters.AddWithValue("d", s.Description ?? (object)DBNull.Value);
            cmd.Parameters.AddWithValue("p", s.Price);
            cmd.Parameters.AddWithValue("c", s.Collection);
            cmd.Parameters.AddWithValue("id", s.Id);
            cmd.ExecuteNonQuery();
        }

        public void DeleteService(int id)
        {
            using var c = new NpgsqlConnection(_conn);
            c.Open();
            using var tx = c.BeginTransaction();
            try
            {
                using (var cmd = new NpgsqlCommand("DELETE FROM appointments WHERE service_id=@id", c, tx))
                { cmd.Parameters.AddWithValue("id", id); cmd.ExecuteNonQuery(); }
                using (var cmd = new NpgsqlCommand("DELETE FROM services WHERE id=@id", c, tx))
                { cmd.Parameters.AddWithValue("id", id); cmd.ExecuteNonQuery(); }
                tx.Commit();
            }
            catch { tx.Rollback(); throw; }
        }
    }
}