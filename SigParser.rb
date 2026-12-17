class SigParser
  require 'csv'
  require 'ostruct'

  attr_reader :map

  def initialize
    table = CSV.read('./tls-signaturescheme.csv', headers: true, header_converters: :symbol)
    @map = {}
    table.each do |row|
      next if row[:description] =~ /reserved|unassigned/i
      val = Integer(row[:value])
      @map[val] = OpenStruct.new({
        svalue: row[:value],
        description: row[:description], 
        comment: row[:comment]
      })
    end
  end

  def [](val)
    return @map[val]
  end

end
