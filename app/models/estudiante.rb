class Estudiante < ApplicationRecord
  validates :nombres, :apellidos, :carrera, :carnet, :fecha_nacimiento, :edad, :celular, presence: true
  validates :celular, format: { with: /\A[0-9]+\z/, message: "solo debe contener números" }
  validates :edad, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 999 }
end
