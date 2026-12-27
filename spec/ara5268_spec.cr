require "spec"
require "../src/ara5268"

describe Ara5268 do
  it "identifies itself in three languages" do
    Ara5268.summary("en").should contain("ARA 5268")
    Ara5268.summary("pt").should contain("ARA 5268")
    Ara5268.summary("es").should contain("ARA 5268")
  end

  it "has ideas in EN, PT and ES" do
    Ara5268::IDEAS.size.should eq(4)
    Ara5268::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5268.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5268::Task.new("a", true), Ara5268::Task.new("b")]
    Ara5268.tasks_done(tasks).should eq(1)
    guests = [Ara5268::Guest.new("Ana", 1, true), Ara5268::Guest.new("Bob", 2)]
    Ara5268.confirmed_count(guests).should eq(1)
    Ara5268.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5268.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5268::Moment.new("20:00", "toast"), Ara5268::Moment.new("19:00", "arrival")]
    Ara5268.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5268.search_ideas("", "en").size.should eq(4)
    Ara5268.privacy_note("en").should contain("device")
    Ara5268.privacy_note("pt").should contain("aparelho")
    Ara5268.privacy_note("es").should contain("dispositivo")
  end
end
