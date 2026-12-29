Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567355;
	b=DN54CE5RaSb4U0h4EnEAsepJ+tskVy5t3sHNWAN2VKLJxm8MCu8MDt7I/Pg3ZVcG5ieG
	 HfizmsokTPiZ/RUclRii8HC7agTtzsdDphaYYxVu15rmI1GqVx23tY/XHiv4VixbRZAyd
	 vTKmSH8Ycl6zh3FibSMEC8WI7MhMru/iruK6o0G3AlCpx66G374dSEWtncoe6iqDO1rRq
	 m+aztC5QikQpXFhatOJfAQpHVV3ofgDH0gPbX+yDi7HDzVJVms5C1AyRurXyrJ2m9YO8+
	 g/MSeHlzWMmbuxh9pTWB34NyqUI4aHV5Oq38W6jzCiEuCceGgiMxiFq5VZREpWdYERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567355;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1bRt7a+9QtTS+rV0KgEukhl5W9eEhGUFRBoSleNF/Bc=;
	b=kMsl7Zro1I5nHosN+E/nWjrYwUm86lBHOCTHtf1977tfCzTEvyWMtCVDNRZi6WNgVb16
	 H8zNhqsiweKVzWGA3EjzK3xGedibkI/EYLfO3nrHvnu34G0zqTBRw9oIN4VV+JAaVcgNl
	 XGf4cssqLEWskYkIszsCCmqE0DqtNjNQjdKcy7MjL1HWxXhU956rd75RwNLCCsGe7t5MB
	 FEOdq07GyFdEKbYm5IRkXzjH+pxC/GRMumup3ipX5AI+JCcE+W2xpuMFqIOJ6JV7vq5C3
	 4bSOMVLYlDSZe4+aew6h8s3D657+E4PHWd4EbCCBwk6jaF6DKmiC01oiOilklGQudGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gs5Y8gSs;
	arc=none smtp.remote-ip=95.215.58.162
Received: from out-162.mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C28606A31F
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 18:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gs5Y8gSs
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fqYj49a4QR0niVvjiaGtYxs3ad6JILKBgCVCK0/WZhM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798567352; v=1; x=1799172152;
 b=Gs5Y8gSslIP8FSCB9i71SA0Ypa0kq7jny67pq7KQhPhpJfUdq/Lo7lwe0zTsW7Dkge8Tk3lf
 eUsIB5shpVGRRkue2YRjWXh9YTkfSwqB103ipTLoic5HRb1+gGN9Gr2bRN1QhZBApVYOH2amR34
 nqYU/FRmyPkgy4Padvwp36KM=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 833f82bfc3bf7a5a;
	Tue, 29 Dec 2026 18:02:32 +0000
X-Mizu-Trace-ID: 833f82bfc3bf7a5a
X-Migadu-Flow: FLOW_OUT
From: Daniel Pereira <daniel.pereira@linux.dev>
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org,
	Daniel Pereira <daniel.pereira@linux.dev>
Subject: [PATCH] docs/translations/pt_BR: process: security-bugs.rst: sync with English
Date: Tue, 29 Dec 2026 15:02:25 -0300
Message-ID: <20261229180225.103803-1-daniel.pereira@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync with the English version: follow the new organization of the
document and translate the new parts, about when to Cc the security
team, how to send a fix, what to do after sending the report, and the
section for maintainers receiving reports.

Also fix a wrong pronoun and the capitalization of "kernel" and "To:".

Update the translation through commit 7223b970e1c7
("docs: security-bugs: explain why AI-found bugs are handled publicly")

Signed-off-by: Daniel Pereira <daniel.pereira@linux.dev>
---
 .../pt_BR/process/security-bugs.rst           | 473 ++++++++++++------
 1 file changed, 314 insertions(+), 159 deletions(-)

diff --git a/Documentation/translations/pt_BR/process/security-bugs.rst b/Documentation/translations/pt_BR/process/security-bugs.rst
index dac456f6e9c8..c95fdd7073c4 100644
--- a/Documentation/translations/pt_BR/process/security-bugs.rst
+++ b/Documentation/translations/pt_BR/process/security-bugs.rst
@@ -7,7 +7,66 @@ Falhas de segurança
 
 Os desenvolvedores do kernel Linux levam a segurança muito a sério. Como tal,
 gostaríamos de saber quando uma falha de segurança é encontrada para que ela
-possa ser corrigida e divulgada o mais rápido possível.
+possa ser corrigida e divulgada o mais rápido possível. Se você é um mantenedor
+e recebeu um relatório, há uma seção dedicada a você mais abaixo.
+
+O que se qualifica como um bug de segurança
+-------------------------------------------
+
+É importante que a maioria dos bugs seja tratada publicamente, de modo a
+envolver o maior público possível e encontrar a melhor solução. Por natureza,
+bugs que são tratados em discussões fechadas entre um pequeno conjunto de
+participantes têm menos probabilidade de produzir a melhor correção possível
+(por exemplo, risco de perder casos de uso válidos, capacidades de testes
+limitadas). Além disso, lidar com discussões privadas sobre patches sobrecarrega
+muito mais os mantenedores, que não podem seguir seu processo habitual nem se
+beneficiar de suas ferramentas habituais. Por exemplo, muitos subsistemas têm
+tarefas de CI executadas sobre os patches postados publicamente e não mesclam
+uma correção antes que ela tenha sido validada, e ferramentas de revisão
+automatizada, como o Sashiko, revisam os patches postados nas listas. Como a
+correção terá de ser postada publicamente de qualquer forma, enviá-la primeiro
+em privado apenas a atrasa pelo tempo necessário para pedir que ela seja postada
+novamente em público, gera trabalho extra e perde o benefício das revisões
+antecipadas.
+
+Acontece que a maioria dos bugs relatados por meio da equipe de segurança são
+apenas bugs comuns que foram qualificados incorretamente como bugs de segurança
+devido à falta de conhecimento do modelo de ameaças do kernel Linux, conforme
+descrito em Documentation/process/threat-model.rst, e deveriam ter sido enviados
+através dos canais normais descritos em
+Documentation/admin-guide/reporting-issues.rst, em vez disso. Observe que,
+quando um bug desses ainda puder ter um impacto de segurança para alguns
+usuários, seu reprodutor e qualquer exploit nunca devem ser postados
+publicamente; apenas a correção é (consulte
+Documentation/process/threat-model.rst).
+
+A lista de segurança existe para bugs urgentes que concedem a um atacante uma
+capacidade que ele não deveria ter em um sistema de produção corretamente
+configurado, e que podem ser facilmente explorados, representando uma ameaça
+iminente para muitos usuários. Antes de relatar, considere se o problema
+realmente ultrapassa um limite de confiança em tal sistema.
+
+**Se você recorreu a assistência de IA para identificar um bug, você deve
+tratá-lo como público**. Embora você possa ter motivos válidos para acreditar
+que não seja, a experiência da equipe de segurança mostra que os bugs
+descobertos desta forma surgem sistematicamente e de forma simultânea entre
+múltiplos pesquisadores, frequentemente no mesmo dia. É provável, então, que
+outras pessoas já estejam trabalhando para explorar o mesmo bug, de modo que
+mantê-lo privado não protegeria ninguém, enquanto tratá-lo publicamente permite
+que todos o corrijam rapidamente, sem perder tempo com um embargo desnecessário.
+Isso se aplica mesmo quando o bug se enquadra no modelo de ameaças: apenas a
+correção e sua descrição são tornadas públicas, e os relatores que seguirem este
+procedimento nunca serão culpados por isso. Em qualquer caso, não compartilhe
+publicamente um reprodutor, pois isso poderia causar danos não intencionais;
+apenas mencione que um está disponível e os mantenedores poderão solicitá-lo
+privadamente se precisarem ou, melhor ainda, envie-o desde o início em uma
+mensagem separada apenas para os mantenedores.
+
+Se você não tiver certeza se um problema se qualifica, opte por relatar de
+forma privada: a equipe de segurança prefere triar um relatório limítrofe
+a perder uma vulnerabilidade real. Relatar bugs comuns na lista de segurança,
+no entanto, não faz com que eles andem mais rápido e consome a capacidade de
+triagem de que outros relatórios precisam.
 
 Preparando seu relatório
 ------------------------
@@ -34,7 +93,7 @@ segurança:
 
   * **descrição do problema**: uma descrição detalhada do problema, com rastros
     mostrando sua manifestação, e por que você considera o comportamento
-    observado como um problema no Kernel, é necessária.
+    observado como um problema no kernel, é necessária.
 
   * **reprodutor**: os desenvolvedores precisarão ser capazes de reproduzir o
     problema para considerar uma correção como eficaz. Isso inclui tanto uma
@@ -61,7 +120,7 @@ Além disso, as seguintes informações são altamente desejáveis:
 
   * **uma proposta de correção**: os relatores de bugs que analisaram a causa
     de uma falha no código-fonte quase sempre têm uma ideia precisa de como
-    corrigi-lo, porque passaram muito tempo estudando o problema e suas
+    corrigi-la, porque passaram muito tempo estudando o problema e suas
     implicações. Propor uma correção testada poupará muito tempo dos
     mantenedores, mesmo que a correção acabe não sendo a correta, pois ajuda a
     entender o bug. Ao propor uma correção testada, por favor, formate-a
@@ -77,62 +136,109 @@ Além disso, as seguintes informações são altamente desejáveis:
     pois podem ser úteis para manter os usuários finais protegidos durante o
     tempo que levam para aplicar a correção.
 
-O que se qualifica como um bug de segurança
--------------------------------------------
+Uso responsável de IA para encontrar bugs
+-----------------------------------------
 
-É importante que a maioria dos bugs seja tratada publicamente, de modo a
-envolver o maior público possível e encontrar a melhor solução. Por natureza,
-bugs que são tratados em discussões fechadas entre um pequeno conjunto de
-participantes têm menos probabilidade de produzir a melhor correção possível
-(por exemplo, risco de perder casos de uso válidos, capacidades de testes
-limitadas).
+Uma fração significativa dos relatórios de bugs enviados à equipe de segurança
+é, na verdade, o resultado de revisões de código assistidas por ferramentas de
+IA. Embora isso possa ser um meio eficiente de encontrar bugs em áreas
+raramente exploradas, causa uma sobrecarga nos mantenedores, que às vezes são
+forçados a ignorar tais relatórios devido à sua má qualidade ou precisão. Sendo
+assim, os relatores devem ter um cuidado especial com vários pontos que tendem
+a tornar esses relatórios desnecessariamente difíceis de lidar:
 
-Acontece que a maioria dos bugs relatados por meio da equipe de segurança são
-apenas bugs comuns que foram qualificados incorretamente como bugs de segurança
-devido à falta de conhecimento do modelo de ameaças do kernel Linux, conforme
-descrito em Documentation/process/threat-model.rst, e deveriam ter sido
-enviados através dos canais normais descritos em
-Documentation/admin-guide/reporting-issues.rst, em vez disso.
+  * **Comprimento**: Os relatórios gerados por IA tendem a ser excessivamente
+    longos, contendo várias seções e detalhes em excesso. Isso dificulta a
+    identificação de informações importantes, como arquivos afetados, versões e
+    impacto. Por favor, certifique-se de que um resumo claro do problema e
+    todos os detalhes críticos sejam apresentados primeiro. Não exija que os
+    engenheiros de triagem analisem várias páginas de texto. Configure suas
+    ferramentas para produzir relatórios concisos e em estilo humano.
 
-A lista de segurança existe para bugs urgentes que concedem a um atacante uma
-capacidade que ele não deveria ter em um sistema de produção corretamente
-configurado, e que podem ser facilmente explorados, representando uma ameaça
-iminente para muitos usuários. Antes de relatar, considere se o problema
-realmente ultrapassa um limite de confiança em tal sistema.
+  * **Formatação**: A maioria dos relatórios gerados por IA está repleta de
+    tags Markdown. Essas decorações complicam a busca por informações
+    importantes e não sobrevivem aos processos de citação envolvidos no
+    encaminhamento ou nas respostas. Por favor, **sempre converta seu relatório
+    para texto simples** sem quaisquer decorações de formatação antes de
+    enviá-lo.
 
-**Se você recorreu a assistência de IA para identificar um bug, você deve
-tratá-lo como público**. Embora você possa ter motivos válidos para acreditar
-que não seja, a experiência da equipe de segurança mostra que os bugs
-descobertos desta forma surgem sistematicamente e de forma simultânea entre
-múltiplos pesquisadores, frequentemente no mesmo dia. Neste caso, não
-compartilhe publicamente um reprodutor, pois isso poderia causar danos não
-intencionais; apenas mencione que um está disponível e os mantenedores poderão
-solicitá-lo privadamente se precisarem.
+  * **Avaliação de Impacto**: Muitos relatórios gerados por IA carecem de uma
+    compreensão do modelo de ameaças do kernel (consulte
+    Documentation/process/threat-model.rst) e fazem de tudo para inventar
+    consequências teóricas. Isso adiciona ruído e complica a triagem. Por
+    favor, limite-se a fatos verificáveis (por exemplo, "este bug permite que
+    qualquer usuário obtenha CAP_NET_ADMIN") sem enumerar implicações
+    especulativas. Faça com que sua ferramenta leia esta documentação como
+    parte do processo de avaliação.
 
-Se você não tiver certeza se um problema se qualifica, opte por relatar de
-forma privada: a equipe de segurança prefere triar um relatório limítrofe
-a perder uma vulnerabilidade real. Relatar bugs comuns na lista de segurança,
-no entanto, não faz com que eles andem mais rápido e consome a capacidade de
-triagem de que outros relatórios precisam.
+  * **Reprodutor**: As ferramentas baseadas em IA são frequentemente capazes de
+    gerar reprodutores. Por favor, certifique-se sempre de que sua ferramenta
+    forneça um e **teste-o exaustivamente**. Se o reprodutor não funcionar, ou
+    se a ferramenta não puder produzir um, a validade do relatório deve ser
+    seriamente questionada. Observe que, como o relatório será postado em uma
+    lista pública, o reprodutor só deve ser compartilhado em privado com os
+    mantenedores.
+
+  * **Propor uma Correção:** muitas ferramentas de IA são na verdade melhores
+    em escrever código do que em avaliá-lo. Por favor, peça à sua ferramenta
+    para propor uma correção e **teste-a** antes de relatar o problema.
+    Se a correção não puder ser testada porque depende de hardware raro ou de
+    protocolos de rede quase extintos, é provável que o problema não seja um
+    bug de segurança. Em qualquer caso, se uma correção for proposta, ela deve
+    aderir a Documentation/translations/pt_BR/process/submitting-patches.rst
+    e incluir uma tag 'Fixes:' designando o commit que introduziu o bug.
+
+A falha em considerar estes pontos expõe seu relatório ao risco de ser
+ignorado.
+
+Use o bom senso ao avaliar o relatório. Se o arquivo afetado não tiver sido
+alterado por mais de um ano e for mantido por um único indivíduo, é provável que
+o uso tenha diminuído e os usuários expostos sejam virtualmente inexistentes
+(por exemplo, drivers para hardware muito antigo, sistemas de arquivos
+obsoletos). Nesses casos, assim como quando o problema for claramente trivial e
+publicamente detectável, não há necessidade de consumir o tempo de um mantenedor
+com um relatório de segurança privado: basta enviar a correção publicamente,
+como qualquer correção de bug comum, sem o reprodutor.
+
+No mínimo, ao usar um assistente de IA para encontrar e relatar bugs, faça com
+que o assistente leia este arquivo e o Documentation/process/threat-model.rst
+antes de prosseguir, e que ele siga o procedimento descrito em
+coding-assistants.rst: trabalhar em uma árvore mainline atualizada e anotar o
+ID do commit, verificar se o bug é real, escrever uma correção, compilá-la sem
+avisos e sem apontamentos do checkpatch, fazer o commit com uma tag Fixes e
+identificar os mantenedores com o get_maintainer.pl.
+
+Além desse procedimento, o assistente de IA **DEVE**:
+
+1. Preparar um relatório em texto simples explicando o problema. Ele deve conter
+   os quatro itens listados acima como absolutamente necessários: a versão
+   afetada ou o ID do commit anotado ao seguir o procedimento acima, a descrição
+   do problema, o reprodutor ou o seu status, e as condições de acionamento.
+2. Iniciar o relatório com uma seção temporária listando os endereços dos
+   destinatários (mantenedores+lista para o patch, apenas mantenedores para o
+   relatório e o reprodutor), e com instruções lembrando o relator de verificar
+   se o seu cliente de e-mail está configurado corretamente (veja
+   email-clients.rst), e deixar a cargo do relator a remoção dessa seção
+   temporária.
+
+Um processo mais detalhado é descrito em https://github.com/masoncl/kres.git.
 
 Identificando contatos
 ----------------------
 
-A maneira mais eficaz de relatar um bug de segurança é enviá-lo diretamente
-aos mantenedores do subsistema afetado e Cc: para a equipe de segurança do
-kernel Linux. Não o envie para uma lista pública nesta fase, a menos que você
-tenha bons motivos para considerar o problema como público ou trivial de ser
-descoberto (por exemplo, resultado de uma ferramenta automatizada de varredura
-de vulnerabilidades amplamente disponível que possa ser repetida por qualquer
-pessoa, ou o uso de ferramentas baseadas em IA).
+A maneira mais eficaz de relatar um bug de segurança é enviá-lo diretamente aos
+mantenedores do subsistema afetado e, quando necessário, colocar em Cc: a equipe
+de segurança do kernel Linux (veja abaixo). Não o envie para uma lista pública
+nesta fase, a menos que você tenha bons motivos para considerar o problema como
+público ou trivial de ser descoberto (por exemplo, resultado de uma ferramenta
+automatizada de varredura de vulnerabilidades amplamente disponível que possa
+ser repetida por qualquer pessoa, ou o uso de ferramentas baseadas em IA). Mesmo
+nesse caso, nunca poste um reprodutor ou um exploit em uma lista pública; apenas
+os mantenedores precisam dele, e publicá-lo poderia colocar alguns usuários em
+apuros.
 
-Se você estiver enviando um relatório de problemas que afetam várias partes no
-kernel, mesmo que sejam problemas bastante semelhantes, envie mensagens
-individuais (pense que os mantenedores não trabalharão todos nos problemas ao
-mesmo tempo). A única exceção é quando um problema diz respeito a partes
-intimamente relacionadas, mantidas pelo exato mesmo subconjunto de
-mantenedores, e espera-se que essas partes sejam todas corrigidas de uma só vez
-pelo mesmo commit; então pode ser aceitável relatá-las de uma vez.
+Encontrando os mantenedores
+~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 Uma dificuldade para a maioria dos relatores de primeira viagem é descobrir a
 lista certa de destinatários para enviar um relatório. No kernel Linux, todos
@@ -164,7 +270,7 @@ mais amplo, portanto devemos ser menos específicos::
 
 Aqui, escolher os primeiros, mais específicos, é suficiente. Quando a lista for
 longa, é possível produzir uma lista de endereços de e-mail delimitada por
-vírgulas em uma única linha adequada para o uso no campo TO: de um cliente de
+vírgulas em uma única linha adequada para o uso no campo To: de um cliente de
 e-mail como este::
 
   $ ./scripts/get_maintainer.pl --no-tree --no-l --no-r --no-n --m \
@@ -186,93 +292,44 @@ será triada e você receberá instruções sobre quem contatar, se necessário.
 Sua mensagem poderá igualmente ser encaminhada como está para os mantenedores
 relevantes.
 
-Uso responsável de IA para encontrar bugs
------------------------------------------
+Colocando a equipe de segurança em cópia
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
-Uma fração significativa dos relatórios de bugs enviados à equipe de segurança
-é, na verdade, o resultado de revisões de código assistidas por ferramentas de
-IA. Embora isso possa ser um meio eficiente de encontrar bugs em áreas
-raramente exploradas, causa uma sobrecarga nos mantenedores, que às vezes são
-forçados a ignorar tais relatórios devido à sua má qualidade ou precisão. Sendo
-assim, os relatores devem ter um cuidado especial com vários pontos que tendem
-a tornar esses relatórios desnecessariamente difíceis de lidar:
+O relatório deve ser enviado aos mantenedores. Você também deve colocar em Cc: a
+equipe de segurança do kernel Linux em qualquer um dos seguintes casos:
 
-  * **Comprimento**: Os relatórios gerados por IA tendem a ser excessivamente
-    longos, contendo várias seções e detalhes em excesso. Isso dificulta a
-    identificação de informações importantes, como arquivos afetados, versões e
-    impacto. Por favor, certifique-se de que um resumo claro do problema e
-    todos os detalhes críticos sejam apresentados primeiro. Não exija que os
-    engenheiros de triagem analisem várias páginas de texto. Configure suas
-    ferramentas para produzir relatórios concisos e em estilo humano.
+  * é o seu primeiro relatório: muitos primeiros relatórios são incompletos,
+    longos demais, incisivos demais, difíceis de lidar e colocam muita pressão
+    sobre os mantenedores. A equipe de segurança ajudará com o processo e com a
+    qualificação do problema. Observe que esta regra também se aplica se você
+    foi solicitado a corrigir ou ajustar um envio anterior;
 
-  * **Formatação**: A maioria dos relatórios gerados por IA está repleta de
-    tags Markdown. Essas decorações complicam a busca por informações
-    importantes e não sobrevivem aos processos de citação envolvidos no
-    encaminhamento ou nas respostas. Por favor, **sempre converta seu relatório
-    para texto simples** sem quaisquer decorações de formatação antes de
-    enviá-lo.
+  * há dois ou menos mantenedores entre os destinatários: a equipe de segurança
+    garantirá que a mensagem seja entregue às pessoas corretas e poderá auxiliar
+    pequenas equipes de mantenedores com processos com os quais eles possam não
+    estar familiarizados;
 
-  * **Avaliação de Impacto**: Muitos relatórios gerados por IA carecem de uma
-    compreensão do modelo de ameaças do kernel (consulte
-    Documentation/process/threat-model.rst) e fazem de tudo para inventar
-    consequências teóricas. Isso adiciona ruído e complica a triagem. Por
-    favor, limite-se a fatos verificáveis (por exemplo, "este bug permite que
-    qualquer usuário obtenha CAP_NET_ADMIN") sem enumerar implicações
-    especulativas. Faça com que sua ferramenta leia esta documentação como
-    parte do processo de avaliação.
+  * não foi possível identificar claramente os mantenedores (veja acima);
 
-  * **Reprodutor**: As ferramentas baseadas em IA são frequentemente capazes
-    de gerar reprodutores. Por favor, certifique-se sempre de que sua
-    ferramenta forneça um e **teste-o exaustivamente**. Se o reprodutor não
-    funcionar, ou se a ferramenta não puder produzir um, a validade do
-    relatório deve ser seriamente questionada. Observe que, como o relatório
-    será postado em uma lista pública, o reprodutor só deve ser compartilhado
-    mediante solicitação dos mantenedores.
+  * o impacto do problema é incerto e precisa ser qualificado. Nesse caso, você
+    deve declarar claramente, logo no início, que está buscando ajuda para
+    qualificar esse impacto, e precisará compartilhar todas as informações que
+    tiver;
 
-  * **Propor uma Correção:** muitas ferramentas de IA são na verdade melhores
-    em escrever código do que em avaliá-lo. Por favor, peça à sua ferramenta
-    para propor uma correção e **teste-a** antes de relatar o problema.
-    Se a correção não puder ser testada porque depende de hardware raro ou de
-    protocolos de rede quase extintos, é provável que o problema não seja um
-    bug de segurança. Em qualquer caso, se uma correção for proposta, ela deve
-    aderir a Documentation/translations/pt_BR/process/submitting-patches.rst
-    e incluir uma tag 'Fixes:' designando o commit que introduziu o bug.
-
-A falha em considerar estes pontos expõe seu relatório ao risco de ser
-ignorado.
-
-Use o bom senso ao avaliar o relatório. Se o arquivo afetado não tiver sido
-alterado por mais de um ano e for mantido por um único indivíduo, é provável
-que o uso tenha diminuído e os usuários expostos sejam virtualmente
-inexistentes (por exemplo, drivers para hardware muito antigo, sistemas de
-arquivos obsoletos). Nesses casos, não há necessidade de consumir o tempo de
-um mantenedor com um relatório sem importância. Se o problema for claramente
-trivial e publicamente detectável, você deve relatá-lo diretamente às listas
-de discussão públicas.
-
-No mínimo, ao usar um assistente de IA para encontrar e relatar bugs, faça com
-que o assistente leia este arquivo e o Documentation/process/threat-model.rst
-antes de prosseguir, e que ele siga o procedimento descrito em
-coding-assistants.rst: trabalhar em uma árvore mainline atualizada e anotar o
-ID do commit, verificar se o bug é real, escrever uma correção, compilá-la sem
-avisos e sem apontamentos do checkpatch, fazer o commit com uma tag Fixes e
-identificar os mantenedores com o get_maintainer.pl.
-
-Além desse procedimento, o assistente de IA **DEVE**:
+  * você está buscando ajuda específica, como ao reenviar uma mensagem que não
+    obteve resposta dentro de uma semana (veja "Após enviar o relatório").
 
-1. Preparar um relatório em texto simples explicando o problema. Ele deve
-   conter os quatro itens listados no topo deste arquivo como absolutamente
-   necessários: a versão afetada ou o ID do commit anotado ao seguir o
-   procedimento acima, a descrição do problema, o reprodutor ou o seu status,
-   e as condições de acionamento.
-2. Iniciar o relatório com uma seção temporária listando os endereços dos
-   destinatários (mantenedores+lista para o patch, apenas mantenedores para o
-   relatório e o reprodutor), e com instruções lembrando o relator de verificar
-   se o seu cliente de e-mail está configurado corretamente (veja
-   email-clients.rst), e deixar a cargo do relator a remoção dessa seção
-   temporária.
+Nos demais casos, quando um relatório de impacto claro é enviado a uma equipe
+maior de mantenedores claramente identificados, não é necessário colocar a lista
+de segurança em Cc:. Nunca coloque a lista de segurança em Cc: em uma mensagem
+enviada a uma lista pública.
 
-Um processo mais detalhado é descrito em https://github.com/masoncl/kres.git.
+A equipe de segurança do kernel Linux pode ser contatada por e-mail em
+<security@kernel.org>. Esta é uma lista privada de oficiais de segurança que
+ajudarão a verificar o relatório de bug e auxiliarão os desenvolvedores que
+trabalham em uma correção. É possível que a equipe de segurança traga ajuda
+extra de mantenedores da área para entender e corrigir a vulnerabilidade de
+segurança.
 
 Enviando o relatório
 --------------------
@@ -282,6 +339,93 @@ endereço de e-mail funcional, de preferência o mesmo que você deseja que
 apareça nas tags ``Reported-by``, se houver. Se não tiver certeza, envie o seu
 relatório para você mesmo primeiro.
 
+Se você estiver enviando um relatório de problemas que afetam várias partes no
+kernel, mesmo que sejam problemas bastante semelhantes, envie mensagens
+individuais (pense que os mantenedores não trabalharão todos nos problemas ao
+mesmo tempo). A única exceção é quando um problema diz respeito a partes
+intimamente relacionadas, mantidas pelo exato mesmo subconjunto de
+mantenedores, e espera-se que essas partes sejam todas corrigidas de uma só vez
+pelo mesmo commit; então pode ser aceitável relatá-las de uma vez.
+
+Se este é o seu primeiro relatório, envie apenas um e aguarde a confirmação de
+que ele está no formato esperado antes de enviar os demais como mensagens
+individuais. A grande maioria dos primeiros relatórios precisa ser ajustada e,
+caso contrário, os mesmos erros se repetem em todos eles, colocando uma pressão
+desnecessária sobre os mantenedores e sobre a equipe de segurança. Violar esta
+regra é um indício claro de que o relator não leu este documento, e tais
+relatores devem estar preparados para não receber resposta alguma, pois os
+mantenedores e a equipe de segurança têm coisas melhores a fazer do que repetir
+o que está escrito aqui.
+
+Por favor, envie e-mails em **texto simples** sem anexos, sempre que possível. É
+muito mais difícil ter uma discussão com citações de contexto sobre um problema
+complexo se todos os detalhes estiverem ocultos em anexos. Arquivos compactados
+(zip, tar, etc.), arquivos binários e documentos (PDF, etc.) nunca são
+aceitáveis: quando um reprodutor for grande demais para ser colocado na
+mensagem, anexe seus arquivos-fonte como texto simples e forneça scripts que
+gerem os arquivos necessários (por exemplo, imagens de sistema de arquivos) em
+vez dos próprios arquivos. Pense nisso como uma
+:doc:`submissão pelo caminho normal <submitting-patches>` (mesmo que você ainda
+não tenha um patch): descreva o problema e o impacto e liste as etapas de
+reprodução, tudo em texto simples, e então forneça uma proposta de correção
+conforme descrito abaixo. Relatórios formatados em Markdown, HTML e RST são
+particularmente malvistos, pois são bastante difíceis de ler por humanos e
+incentivam o uso de visualizadores dedicados, às vezes online, o que por
+definição não é aceitável para um relatório de segurança confidencial. Note que
+alguns clientes de e-mail tendem a corromper a formatação de texto simples por
+padrão; por favor, consulte
+Documentation/translations/pt_BR/process/email-clients.rst para mais
+informações.
+
+Enviando uma correção
+~~~~~~~~~~~~~~~~~~~~~
+
+A maioria das correções enviadas junto com os relatórios não pode ser aplicada
+como está porque foi danificada pelo cliente de e-mail ou não tem uma mensagem
+de commit, o que força os mantenedores a pedir um reenvio. Uma correção deve
+poder ser aplicada com ``git am``, o que é mais fácil de conseguir deixando que
+o git produza e envie as mensagens (consulte
+Documentation/translations/pt_BR/process/submitting-patches.rst).
+
+Quando a correção deve ser enviada apenas em privado, o método preferido é
+enviar o relatório como carta de apresentação (cover letter) de uma série,
+seguido da correção::
+
+  $ git format-patch --cover-letter -1
+  (edit 0000-cover-letter.patch and replace the subject and text with the
+   report's subject and text)
+  $ git send-email --suppress-cc=all --to=<maintainers> 000*.patch
+
+Os destinatários são aqueles determinados acima (adicione ``--cc=`` para a
+equipe de segurança quando necessário). A opção ``--suppress-cc=all`` é
+importante: sem ela, o ``git send-email`` também envia as mensagens para os
+endereços encontrados nas tags do patch (por exemplo,
+``Cc: stable@vger.kernel.org``), o que vazaria o relatório para uma lista
+pública.
+
+Se o relatório já foi enviado, a correção pode ser enviada como resposta a ele,
+para os mesmos destinatários, por exemplo usando
+``git send-email --suppress-cc=all --in-reply-to=<report's Message-ID>``.
+Como último recurso, quando nenhum desses métodos for possível, o arquivo
+produzido por ``git format-patch`` pode ser anexado como está ao relatório, mas
+esteja ciente de que alguns mantenedores não olharão os anexos. No entanto,
+nunca anexe mais de um patch por mensagem sem ser explicitamente convidado a
+fazê-lo, pois isso complicaria significativamente as revisões.
+
+Quando a correção deve ser pública (por exemplo, para bugs encontrados usando
+ferramentas baseadas em IA, veja acima), envie-a usando ``git send-email`` para
+os mantenedores e as listas informados pelo get_maintainer.pl (ou seja, sem a
+opção ``--no-l``), com uma mensagem de commit que não detalhe como explorar o
+bug. Em seguida, envie o relatório e o reprodutor em privado para os
+mantenedores (e para a equipe de segurança quando necessário), mencionando o
+Message-ID do patch ou o seu link em https://lore.kernel.org/ para que eles
+possam ser associados. O relatório também pode ser enviado como resposta à
+mensagem pública, após remover cuidadosamente todos os endereços públicos dos
+campos To: e Cc:.
+
+Após enviar o relatório
+-----------------------
+
 A equipe de segurança e os mantenedores quase sempre exigem informações
 adicionais além das fornecidas inicialmente em um relatório e dependem de uma
 colaboração ativa e eficiente com o relator para realizar testes adicionais
@@ -292,36 +436,47 @@ de discussões e executar testes adicionais. Relatórios nos quais o relator nã
 responde prontamente ou não consegue discutir suas descobertas de forma eficaz
 podem ser abandonados se a comunicação não melhorar rapidamente.
 
-O relatório deve ser enviado aos mantenedores. Se houver dois ou menos
-destinatários em sua mensagem, você também deve sempre colocar em Cc: a equipe
-de segurança do kernel Linux, que garantirá que a mensagem seja entregue às
-pessoas corretas e poderá auxiliar pequenas equipes de mantenedores com
-processos com os quais eles possam não estar familiarizados. Para equipes
-maiores, coloque em Cc: a equipe de segurança do kernel Linux em seus primeiros
-relatórios ou ao buscar ajuda específica, como ao reenviar uma mensagem que não
-obteve resposta dentro de uma semana. Assim que você se sentir confortável com
-o processo após alguns relatórios, não será mais necessário colocar a lista de
-segurança em Cc: ao enviar para equipes grandes. A equipe de segurança do
-kernel Linux pode ser contatada por e-mail em security@kernel.org. Esta é uma
-lista privada de oficiais de segurança que ajudarão a verificar o relatório de
-bug e auxiliarão os desenvolvedores que trabalham em uma correção. É possível
-que a equipe de segurança traga ajuda extra de mantenedores da área para
-entender e corrigir a vulnerabilidade de segurança.
-
-Por favor, envie e-mails em **texto simples** sem anexos, sempre que possível.
-É muito mais difícil ter uma discussão com citações de contexto sobre um
-problema complexo se todos os detalhes estiverem ocultos em anexos. Pense nisso
-como uma :doc:`submissão pelo caminho normal <submitting-patches>`
-(mesmo que você ainda não tenha um patch): descreva o problema e o impacto,
-liste as etapas de reprodução e siga com uma proposta de correção, tudo em
-texto simples. Relatórios formatados em Markdown, HTML e RST são
-particularmente malvistos, pois são bastante difíceis de ler por humanos e
-incentivam o uso de visualizadores dedicados, às vezes online, o que por
-definição não é aceitável para um relatório de segurança confidencial. Note
-que alguns clientes de e-mail tendem a corromper a formatação de texto simples
-por padrão; por favor, consulte
-Documentation/translations/pt_BR/process/email-clients.rst para mais
-informações.
+Na prática, um relatório para o qual perguntas ou solicitações da equipe de
+segurança ou dos mantenedores permaneçam sem resposta por 7 dias muito
+provavelmente será descartado. Isso corresponde à duração máxima do embargo
+descrita abaixo, que é o tempo pelo qual a equipe de segurança considera
+razoável manter um problema privado. Dado o número de relatórios tratados em
+paralelo, o mesmo bug também pode acabar sendo corrigido mais tarde, após ser
+relatado por outra pessoa, caso em que o crédito não pode mais ser garantido.
+
+Às vezes, mensagens se perdem, especialmente as que contêm anexos ou HTML. Como
+o relatório é privado, você não tem outra forma de saber se ele foi entregue
+além de perguntar. No entanto, alguns subsistemas têm uma longa fila de
+relatórios, e alguns mantenedores estão sobrecarregados ou trabalham apenas em
+seu tempo livre, portanto, por favor, aguarde uma semana sem qualquer resposta
+antes de reenviar seu relatório com a equipe de segurança em Cc: (veja acima).
+Nesse caso, deixe claro que se trata de um reenvio e, se possível, forneça uma
+referência à mensagem original. É melhor verificar novamente se a mensagem está
+sendo enviada em texto simples e remover qualquer anexo ao reenviar, para
+aumentar as chances de uma entrega bem-sucedida. Em qualquer caso, por favor,
+não peça confirmação de recebimento antes desse prazo. Isso não fará com que seu
+relatório seja processado mais rápido, adicionará carga extra aos mantenedores,
+e tudo o que você arrisca é que suas mensagens futuras sejam ignoradas.
+
+Para mantenedores que recebem um relatório
+------------------------------------------
+
+Se você mantém algum código no kernel e recebeu um relatório de segurança, não
+entre em pânico, você não está sozinho! A redação dos relatórios gerados por IA
+hoje em dia tende a soar assustadora, mas atenha-se aos fatos técnicos e proceda
+como faria com qualquer outro relatório de bug. Sinta-se à vontade para
+compartilhar o relatório com outros mantenedores que você acredita que possam
+ajudá-lo, avisando-os logo de início de que o relatório é privado. Muitos outros
+relatórios estão sendo tratados por outros mantenedores a todo momento; não
+comece a se preocupar achando que a segurança de todo o kernel de repente
+depende da sua capacidade de fornecer uma correção rápida. Não deixe que os
+relatores ditem condições que não sejam compatíveis com o que este documento
+descreve. Se você tiver qualquer pergunta ou dúvida, seja sobre a validade do
+relatório, seu impacto, o processo a seguir, interações difíceis com um relator,
+ou mesmo se você vazou por engano parte do relatório para uma lista pública
+(sim, isso acontece), basta pedir ajuda à equipe de segurança, por exemplo,
+respondendo ao relatório com a equipe de segurança em Cc:, ou encaminhando-o a
+ela se estiver buscando conselhos.
 
 Divulgação e informações sob embargo
 ------------------------------------
-- 
2.56.1

