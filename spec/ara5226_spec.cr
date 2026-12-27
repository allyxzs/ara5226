require "spec"
require "../src/ara5226"

describe Ara5226 do
  it "identifies itself in three languages" do
    Ara5226.summary("en").should contain("ARA 5226")
    Ara5226.summary("pt").should contain("ARA 5226")
    Ara5226.summary("es").should contain("ARA 5226")
  end

  it "has ideas in EN, PT and ES" do
    Ara5226::IDEAS.size.should eq(4)
    Ara5226::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5226.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5226::Task.new("a", true), Ara5226::Task.new("b")]
    Ara5226.tasks_done(tasks).should eq(1)
    guests = [Ara5226::Guest.new("Ana", 1, true), Ara5226::Guest.new("Bob", 2)]
    Ara5226.confirmed_count(guests).should eq(1)
    Ara5226.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5226.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5226::Moment.new("20:00", "toast"), Ara5226::Moment.new("19:00", "arrival")]
    Ara5226.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5226.search_ideas("", "en").size.should eq(4)
    Ara5226.privacy_note("en").should contain("device")
    Ara5226.privacy_note("pt").should contain("aparelho")
    Ara5226.privacy_note("es").should contain("dispositivo")
  end
end
