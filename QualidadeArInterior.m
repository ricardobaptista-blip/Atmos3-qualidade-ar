function QualidadeArInterior()
% QUALIDADEARINTERIOR
% Interface para avaliar a concentracao de CO2 no ar interior.
%
% Referencias indicadas para este projeto:
%   Limiar de protecao: 2250 mg/m^3
%   Margem de tolerancia: 30%
%   Limite superior com tolerancia: 2925 mg/m^3
%
% Nota: o numero de pessoas e registado como informacao complementar.
% A concentracao de CO2 tem de ser medida e introduzida pelo utilizador.

limiar = 2250;
tolerancia = 0.30;
limiteMaximo = limiar * (1 + tolerancia);

janela = uifigure( ...
    'Name', 'Qualidade do Ar Interior', ...
    'Position', [100 100 520 360]);

grelha = uigridlayout(janela, [5 2]);
grelha.RowHeight = {60, 55, 55, 60, '1x'};
grelha.ColumnWidth = {'1x', '1x'};
grelha.Padding = [15 15 15 15];
grelha.RowSpacing = 10;
grelha.ColumnSpacing = 12;

titulo = uilabel(grelha, ...
    'Text', 'Monitorizacao da Qualidade do Ar Interior', ...
    'FontSize', 18, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');
titulo.Layout.Row = 1;
titulo.Layout.Column = [1 2];

rotuloPessoas = uilabel(grelha, 'Text', 'Numero de pessoas:');
rotuloPessoas.Layout.Row = 2;
rotuloPessoas.Layout.Column = 1;

campoPessoas = uieditfield(grelha, 'numeric', ...
    'Value', 1, ...
    'Limits', [0 Inf], ...
    'RoundFractionalValues', 'on');
campoPessoas.Layout.Row = 2;
campoPessoas.Layout.Column = 2;

rotuloCO2 = uilabel(grelha, 'Text', 'Concentracao de CO2 (mg/m^3):');
rotuloCO2.Layout.Row = 3;
rotuloCO2.Layout.Column = 1;

campoCO2 = uieditfield(grelha, 'numeric', ...
    'Value', 0, ...
    'Limits', [0 Inf]);
campoCO2.Layout.Row = 3;
campoCO2.Layout.Column = 2;

botaoAvaliar = uibutton(grelha, ...
    'Text', 'Avaliar qualidade do ar', ...
    'FontWeight', 'bold', ...
    'ButtonPushedFcn', @avaliar);
botaoAvaliar.Layout.Row = 4;
botaoAvaliar.Layout.Column = [1 2];

resultado = uilabel(grelha, ...
    'Text', sprintf(['Introduza o numero de pessoas e a concentracao ' ...
                     'de CO2 medida.\\n\\nLimiar: %.0f mg/m^3 | ' ...
                     'Limite com tolerancia: %.0f mg/m^3'], ...
                     limiar, limiteMaximo), ...
    'HorizontalAlignment', 'center', ...
    'VerticalAlignment', 'center', ...
    'WordWrap', 'on', ...
    'FontSize', 13);
resultado.Layout.Row = 5;
resultado.Layout.Column = [1 2];

    function avaliar(~, ~)
        numeroPessoas = campoPessoas.Value;
        concentracao = campoCO2.Value;

        if ~isfinite(numeroPessoas) || ~isfinite(concentracao) || ...
                numeroPessoas < 0 || concentracao < 0 || ...
                numeroPessoas ~= fix(numeroPessoas)
            resultado.Text = 'Erro: introduza valores validos.';
            return;
        end

        if concentracao <= limiar
            estado = 'DENTRO DO VALOR LIMIAR';
            detalhe = 'A concentracao nao ultrapassa o limiar indicado.';
        elseif concentracao <= limiteMaximo
            estado = 'ACIMA DO LIMIAR, DENTRO DA TOLERANCIA';
            detalhe = 'O limiar foi ultrapassado, mas nao a margem de 30%.';
        else
            estado = 'ACIMA DA MARGEM DE TOLERANCIA';
            detalhe = 'A concentracao ultrapassa o limite de tolerancia.';
        end

        resultado.Text = sprintf([ ...
            '%s\\n\\nPessoas presentes: %d\\n' ...
            'Concentracao medida: %.2f mg/m^3\\n' ...
            'Limiar: %.0f mg/m^3\\n' ...
            'Limite com tolerancia de 30%%: %.0f mg/m^3\\n\\n%s'], ...
            estado, numeroPessoas, concentracao, ...
            limiar, limiteMaximo, detalhe);
    end
end
