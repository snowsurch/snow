# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


Tag.create([
  { name: '北海道' },
  { name: '東北' },
  { name: '関東' },
  { name: '中部' },
  { name: '近畿' },
  { name: '中国' },
  { name: '四国' },
  { name: '九州' },
  { name: '沖縄' }
])
Tagc.create([
  { name: 'タグ1' },
  { name: 'タグ2' },
  { name: 'タグ3' },
  { name: 'タグ4' },
  { name: 'タグ5' }
])