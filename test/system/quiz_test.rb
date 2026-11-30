require "test_helper"

class QuizTest < ActionDispatch::SystemTestCase
  self.fixture_table_names = []

  driven_by :selenium, using: :headless_chrome, screen_size: [ 390, 844 ] do |options|
    options.add_argument("--no-sandbox") if Process.uid.zero? || ENV["GITHUB_ACTIONS"] == "true"
    options.binary = ENV["SE_BROWSER_PATH"] if ENV["SE_BROWSER_PATH"].present?
    options.browser_version = ENV["SE_BROWSER_VERSION"] if ENV["SE_BROWSER_VERSION"].present?
  end

  test "mostra as quatro etapas e preserva as escolhas ao voltar" do
    visit quiz_path
    assert_selector ".maison-quiz__intro"
    assert_no_selector ".maison-quiz__intro img"
    click_button "Começar o quiz"
    assert_selector "fieldset", count: 1
    assert_text "PERGUNTA 1 DE 4"

    assert_selector ".maison-quiz__option-icon[aria-hidden=true]", count: 3
    assert_no_text "Quero explorar todos"
    find("label strong", exact_text: "Masculino").click
    click_button "Continuar"
    assert_text "PERGUNTA 2 DE 4"
    %w[Floral Cítrica Amadeirada Oriental].each { |familia| find("label strong", exact_text: familia).click }
    assert_text "3 de 3 selecionadas"
    assert_text "Você já escolheu três famílias"

    click_button "Voltar"
    assert_selector "input[value='masculino']:checked", visible: :all
    assert_operator page.evaluate_script("document.documentElement.scrollWidth"), :<=,
      page.evaluate_script("document.documentElement.clientWidth")

    click_button "Continuar"
    click_button "Continuar"
    find("label strong", exact_text: "À noite").click
    click_button "Continuar"
    find("label strong", exact_text: "Marcante e intensa").click
    click_button "Descobrir minhas sugestões"
    assert_current_path resultado_quiz_path
  end
end
