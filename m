Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181198;
	b=Vbh5kMmdQ9/oEPuVM5iFH/ESem+/do5BdpPdzd4400vCNt73S+tMrn1/vnCc58s6HZDP
	 n5vE/UCdQ/agajpLH8b+c8u/iv5+fx0/INADI550+PRrXNxDirOu1KInr0MX7FnbNFD3Z
	 30olExb00JiZWODw1kZP7I0RXnaH0zJRc9KJGw0C/fEda4d5WCNEc6eqzcHmUFtfqtROj
	 83rCBf40RDxWZqH9816tI+a1ZP+LB8033kusbqcddhDIwFZuJD+qg+ef9IW3RMHmxuqRw
	 +OcU/hAQjHSoRdpqwsLrigbcQafMNZ0BDNTgflRiROnSfJI3N18A1WPJW5WLx8X4AMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CvIY6mUDLjo0qQLUBuyifKN1XpEqFKEPMnCYYvH4xwA=;
	b=QXK/DXldbNSaEBZP/9msQj92aRyDDEPIokDwDTWSSVsp3j5I2e9wp/Io3mcT6f1cCoEd
	 gcKTopZJ1Fy/GvCzwvvs0tKct87Bhw0zeuknocOAJo4QW2/O47fDeTpdnbWEi6g5e0I6L
	 YRAeXj1CoLCnEa8rzbWN3NCLLNuNXVTCIvgs9SqutcMr/q8nPrPRKS3KU791U5lDJv1FG
	 g3ZkGn1oEcR7DVM6J2P2ThuwfPi3R0yEX+KwZ067E+KXacmpnWjqb0e3o1NUh//OkGKgU
	 gKJjGNNNjKA5wkXeUDd95qxb2Ohb8CoQR4Pcxtnn7z7rt+GIak744e5lGWh5T9X4u6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jco1tDTi;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E45606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 16:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E45606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jco1tDTi
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a18d15c4cso247572eec.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181196; x=1797785996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CvIY6mUDLjo0qQLUBuyifKN1XpEqFKEPMnCYYvH4xwA=;
        b=Jco1tDTiydTF5tfQx3RSWXMuzO8Wx0lt4vrA8T7gzKO9eg6VbAC9YCM52+dg1PP1WG
         5e7TPPBgO4GBJvZ0xBU5osn1r8d3klxDUbZb2Wziu7TcN/aOH23TN9Q3XfS91BX0w/nU
         WlvtZwWT9kdZIMRjj4RrTWUXCtwM08Q7A9Udh4k3Enm3bkQ+rk32e+yI45y0kmwwr9a8
         hEZfn3ICFvLxtQZjGFnSGPfgLk3SvZeq1OSznZ9IStiM84gL5pjK4Ac1cwA2J4er9kib
         zFERSCTnBkt0LonGrZ7FST4fTS8w0qc+OgXYPvLQttaMFLnkEBna9GtsbV5hNvGrTkgE
         kn9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181196; x=1797785996;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CvIY6mUDLjo0qQLUBuyifKN1XpEqFKEPMnCYYvH4xwA=;
        b=NEiW+KkweiZaNmv596sBTi1UTHn5QoFfBBxcTZKc9cSGLEwrqZhHK8TdOCZ/CDaHxG
         573hTS5qNgq+FbtVtDuW0M6K7nwRb8ZS8r830us0mvMTs5HOlMCgBZBVNfVXAqlmAtgU
         x3vV0J67ubICZoPMioTMJElfSz46U0msj5K+r8RDgJAM1S/nwB74N8UyGTWqAuNxMnSU
         lFx+WojB2kHe7GxyJL0z+f5jzC2uJyhpfRANllUaR8//s8MWYZ7JipwxHPSzBb6l9By3
         usK9CUqOzgMz+geBa4cn0lXAerl/9mrENp7S8La7vjP05+Cw+TkNTz6dByt5F60yHAs9
         bdNg==
X-Forwarded-Encrypted: i=1; AL+hErEm6khfMOyOvCgscTNC0El6yXuY1MCXaqIL5gF5O20xESxtfU151X8oMlhMIJnvSXc0b5aHCG7v+aE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkh9riW1amTLc9noe97lXUVdV0gCWW7xOnBr5FmT8NoBffaqEY
	/K5tHEiJztAJ4+ybN7BM5vGxShqrICZd7r46cEX0DhE0Rj0a+Xj9PLje
X-Gm-Gg: AZFdTZcE9sjnm2hXEQjy3HFkHAwsUA+AmLboUeSoeA5yNsxrTTkeXpEoO5TEoYyJEfp
	3WlOmSD5CIuNgWVZRpUvGabg1gpDRpzt1es7r2s7vS9ZNQR75BDk7zIo3U3mjVA4XBjN0mn4AcU
	4qqzdHQoG5uvkseL4Dbx2fPW9BAQR/ZE4axZT3UbycynOju2gjfVj5UAdddF64Sf1IFgbPb0Cx0
	t7X56nF2B/w5v2K2RYXlg25cwn+0psOCUT7AOSkpQY3h0Amx13yYhioSZOS9Qf+F32t+PHZY965
	8GhNpFNhWGf/7di5qtruAKkdmHuc35MrTpOjHhXO4ejyPUAgEbn6VE415sizLLc0b9/JLzEiRS8
	Juox4Lok8f2Yu+eV35wS65DDotTcYRbq7ARmjYM2IrbJojzw0mSGPTGysOtpeaEaj7q1IY71i+z
	awPPXAut4kIEQJaMYDeXUYD3FBUziNENLfrlVXTu0+y6NUrvPpJYcqCzzJM0Wc9KbVDyHrZyYWu
	2U3i5vuZFZ+fw63T0U+gX9BS+engOj6NfvOGKTVd4/KAlo5IZ2TJVPOv27jm8jBdpZopmJVCoKC
	1jh0KnFgjASWLQj/OygI+KsEBhrB4+E0Zr+DSTqW8Na/pl1132UgKetqLNtASFX36ElIW+JBif5
	37GCn0TqTgfMv
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr5666485eec.30.1797181196254;
        Sun, 13 Dec 2026 08:59:56 -0800 (PST)
Received: from debian-t480.netbird.cloud ([177.37.149.88])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm21753016eec.28.2026.12.13.08.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:59:55 -0800 (PST)
From: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Lucas Adryell Ramalho <lucasadramalho@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
Subject: [PATCH v4] docs: translations: pt_BR: translate stable-kernel-rules.rst
Date: Sun, 13 Dec 2026 13:59:27 -0300
Message-ID: <20261213165927.1501550-1-ic.gabrielribeiro@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAMAsx6e=vMib3u7oRk5596wAx3+7YzPCO4sBwnteczFVGapRqw@mail.gmail.com>
References: <CAMAsx6e=vMib3u7oRk5596wAx3+7YzPCO4sBwnteczFVGapRqw@mail.gmail.com>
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

From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>

Translate the stable kernel rules documentation into Brazilian Portuguese
and add the page to the pt_BR process index.

Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Co-developed-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
Signed-off-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
---
Changes in v4:
- Rebase onto current docs-next and use the plain filename in the pt_BR
  process index.
- Keep Lucas Adryell Ramalho as author and add Gabriel Ribeiro as
  co-developer.
- No translation content changes.

Changes in v3:
- Rebase onto current docs-next, dropping the rules removed by commit
  202107dcc7 ("docs: stable-kernel-rules: drop rules the stable trees
  do not apply").
- Apply Daniel Pereira's wording fix to the regression example.

Link to v3: https://lore.kernel.org/r/20261212001439.932415-1-ic.gabrielribeiro@gmail.com/
Link to v2: https://lore.kernel.org/r/20261020041340.447727-4-lucasadramalho@gmail.com/

 .../translations/pt_BR/process/index.rst      |   1 +
 .../pt_BR/process/stable-kernel-rules.rst     | 251 ++++++++++++++++++
 2 files changed, 252 insertions(+)
 create mode 100644 Documentation/translations/pt_BR/process/stable-kernel-rules.rst

diff --git a/Documentation/translations/pt_BR/process/index.rst b/Documentation/translations/pt_BR/process/index.rst
index 9e29548951..83ed578c62 100644
--- a/Documentation/translations/pt_BR/process/index.rst
+++ b/Documentation/translations/pt_BR/process/index.rst
@@ -65,6 +65,7 @@ Estas são as regras pelas quais tentamos viver na comunidade do kernel
    kernel-enforcement-statement
    kernel-driver-statement
    stable-api-nonsense
+   stable-kernel-rules
    management-style
    researcher-guidelines
    coding-assistants
diff --git a/Documentation/translations/pt_BR/process/stable-kernel-rules.rst b/Documentation/translations/pt_BR/process/stable-kernel-rules.rst
new file mode 100644
index 0000000000..08e6f6898e
--- /dev/null
+++ b/Documentation/translations/pt_BR/process/stable-kernel-rules.rst
@@ -0,0 +1,251 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _pt_BR_stable_kernel_rules:
+
+Tudo o que você sempre quis saber sobre as versões estáveis do Linux
+====================================================================
+
+Regras sobre quais tipos de patches são aceitos e quais não são na árvore
+"-stable":
+
+- A correção, ou uma correção equivalente, já deve existir na linha principal
+  do Linux (upstream).
+- Deve estar correta e ter sido testada.
+- Deve seguir as regras de
+  :ref:`Documentation/translations/pt_BR/process/submitting-patches.rst
+  <pt_BR_submittingpatches>`.
+- Deve corrigir um erro real que afete as pessoas ou apenas adicionar um ID
+  de dispositivo. Sobre o primeiro caso:
+
+  - Corrigir um problema como um oops, um travamento, corrupção de dados,
+    um problema real de segurança, uma peculiaridade de hardware, um erro
+    de compilação (exceto em itens marcados com CONFIG_BROKEN) ou algum
+    problema do tipo "isso não é nada bom".
+  - Problemas graves relatados por usuários de um kernel de distribuição
+    também devem ser considerados se as correções resolverem um problema
+    notável de desempenho ou interatividade. Como essas correções não são
+    tão óbvias e apresentam maior risco de causar uma regressão sutil, elas
+    só devem ser enviadas pelo mantenedor do kernel da distribuição e
+    devem incluir um adendo com um link para uma entrada no bugzilla, se
+    houver, e informações adicionais sobre o impacto visível para o usuário.
+  - Não são aceitas correções "triviais" sem benefício para os usuários
+    (alterações ortográficas, limpeza de espaços em branco etc.).
+
+
+Procedimento para enviar patches à árvore -stable
+-------------------------------------------------
+
+.. note::
+
+   Correções de segurança não devem ser tratadas (exclusivamente) pelo
+   processo de revisão -stable, mas devem seguir os procedimentos em
+   :ref:`Documentation/translations/pt_BR/process/security-bugs.rst
+   <pt_BR_securitybugs>`.
+
+Há três opções para enviar uma alteração às árvores -stable:
+
+1. Adicionar uma "stable tag" à descrição de um patch que será enviado para
+   inclusão na linha principal.
+2. Pedir à equipe stable que inclua um patch já integrado à linha principal.
+3. Enviar à equipe stable um patch equivalente a uma alteração já integrada
+   à linha principal.
+
+As seções abaixo descrevem cada opção em mais detalhes.
+
+A :ref:`pt_BR_option_1` é **fortemente** preferida; é a opção mais fácil e
+mais comum.
+A :ref:`pt_BR_option_2` destina-se principalmente a alterações para as
+quais o backport não foi considerado no momento do envio.
+A :ref:`pt_BR_option_3` é uma alternativa às opções anteriores quando um
+patch integrado à linha principal precisa de ajustes para ser aplicado a
+séries mais antigas (por exemplo, devido a alterações na API).
+
+Ao usar a opção 2 ou 3, você pode pedir que sua alteração seja incluída em
+séries -stable específicas. Nesse caso, certifique-se de que a correção ou
+uma equivalente seja aplicável, tenha sido enviada ou já esteja presente em
+todas as árvores -stable mais recentes que ainda têm suporte. Isso tem o
+objetivo de evitar regressões que os usuários poderiam encontrar ao
+atualizar caso, por exemplo, uma correção integrada no 5.19-rc1 fosse
+portada para o 5.10.y, mas não para o 5.15.y.
+
+.. _pt_BR_option_1:
+
+Opção 1
+*******
+
+Para que um patch enviado para inclusão na linha principal seja selecionado
+automaticamente mais tarde pelas árvores -stable, adicione esta etiqueta à
+seção de sign-off::
+
+  Cc: stable@vger.kernel.org
+
+Use ``Cc: stable@kernel.org`` em vez disso ao corrigir vulnerabilidades
+ainda não divulgadas: isso reduz a chance de expor acidentalmente a
+correção ao público por meio do 'git send-email', pois as mensagens
+enviadas a esse endereço não são entregues em lugar algum.
+
+Depois que o patch for integrado à linha principal, ele será aplicado à
+árvore -stable sem que o autor ou o mantenedor do subsistema precise fazer
+mais nada.
+
+Para enviar instruções adicionais à equipe stable, use um comentário em
+linha no estilo do shell para passar observações arbitrárias ou
+predefinidas:
+
+* Especifique pré-requisitos adicionais para a seleção por cherry-pick::
+
+    Cc: <stable@vger.kernel.org> # 3.3.x: a1f84a3: sched: Check for idle
+    Cc: <stable@vger.kernel.org> # 3.3.x: 1b9508f: sched: Rate-limit newidle
+    Cc: <stable@vger.kernel.org> # 3.3.x: fd21073: sched: Fix affinity logic
+    Cc: <stable@vger.kernel.org> # 3.3.x
+    Signed-off-by: Ingo Molnar <mingo@elte.hu>
+
+  A sequência de etiquetas indica que se deve executar::
+
+    git cherry-pick a1f84a3
+    git cherry-pick 1b9508f
+    git cherry-pick fd21073
+    git cherry-pick <this commit>
+
+  Observe que, em uma série de patches, não é necessário listar como
+  pré-requisitos os patches que fazem parte da própria série. Por exemplo,
+  nesta série::
+
+    patch1
+    patch2
+
+  patch2 depende de patch1, mas não é necessário listar patch1 como
+  pré-requisito de patch2 se você já tiver marcado patch1 para inclusão na
+  árvore -stable.
+
+* Indique os pré-requisitos de versão do kernel::
+
+    Cc: <stable@vger.kernel.org> # 3.3.x
+
+  A etiqueta indica que se deve executar::
+
+    git cherry-pick <this commit>
+
+  em cada árvore -stable a partir da versão especificada.
+
+  Observe que essa etiqueta é desnecessária se a equipe stable puder
+  deduzir as versões apropriadas a partir das etiquetas Fixes:.
+
+* Adie a inclusão de patches::
+
+    Cc: <stable@vger.kernel.org> # after -rc3
+
+* Aponte problemas conhecidos::
+
+    Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.3
+
+Também há uma variante da etiqueta stable que pode ser usada para fazer com
+que as ferramentas de backport da equipe stable (por exemplo, AUTOSEL ou
+scripts que procuram commits com uma etiqueta 'Fixes:') ignorem uma
+alteração::
+
+     Cc: <stable+noautosel@kernel.org> # reason goes here, and must be present
+
+.. _pt_BR_option_2:
+
+Opção 2
+*******
+
+Se o patch já tiver sido integrado à linha principal, envie um e-mail para
+stable@vger.kernel.org com o assunto do patch, o ID do commit, o motivo
+pelo qual você acredita que ele deve ser aplicado e as versões do kernel
+às quais deve ser aplicado.
+
+.. _pt_BR_option_3:
+
+Opção 3
+*******
+
+Depois de verificar que o patch segue as regras acima, envie-o para
+stable@vger.kernel.org e indique as versões do kernel às quais deseja que
+ele seja aplicado. Nesse caso, você deve indicar o ID do commit upstream
+no registro de alterações do envio, em uma linha separada acima do texto
+do commit, assim::
+
+  commit <sha1> upstream.
+
+Ou, alternativamente::
+
+  [ Upstream commit <sha1> ]
+
+Se o patch enviado diferir do patch upstream original (por exemplo,
+porque precisou ser adaptado à API mais antiga), isso deve ser documentado
+e justificado com muita clareza na descrição do patch.
+
+
+Acompanhamento do envio
+-----------------------
+
+O remetente receberá um ACK quando o patch for aceito na fila, ou um NAK
+se for rejeitado. Essa resposta pode levar alguns dias, conforme a agenda
+dos membros da equipe stable.
+
+Se for aceito, o patch será adicionado à fila -stable para revisão por
+outros desenvolvedores e pelo mantenedor do subsistema relevante.
+
+
+Ciclo de revisão
+----------------
+
+- Quando os mantenedores -stable decidirem iniciar um ciclo de revisão, os
+  patches serão enviados ao comitê de revisão, ao mantenedor da área
+  afetada pelo patch (a menos que o remetente seja o mantenedor dessa
+  área) e em cópia (CC:) para a lista de discussão linux-kernel.
+- O comitê de revisão tem 48 horas para aprovar (ACK) ou rejeitar (NAK) o
+  patch.
+- Se um membro do comitê rejeitar o patch ou membros da lista linux-kernel
+  apresentarem objeções levantando problemas que os mantenedores e os
+  membros não perceberam, o patch será removido da fila.
+- Os patches aprovados serão publicados novamente como parte de uma
+  versão candidata (-rc), para serem testados por desenvolvedores e
+  testadores.
+- Geralmente é publicada apenas uma versão -rc. No entanto, se houver
+  problemas pendentes, alguns patches poderão ser modificados ou
+  removidos, ou outros poderão ser adicionados à fila. Nesse caso, versões
+  -rc adicionais serão publicadas e testadas até que nenhum problema seja
+  encontrado.
+- É possível responder às versões -rc na lista de discussão enviando um
+  e-mail "Tested-by:" com as informações de teste desejadas. As etiquetas
+  "Tested-by:" serão reunidas e adicionadas ao commit de lançamento.
+- Ao final do ciclo de revisão, a nova versão -stable será lançada com
+  todos os patches enfileirados e testados.
+- Patches de segurança serão aceitos diretamente na árvore -stable pela
+  equipe de segurança do kernel e não passarão pelo ciclo normal de
+  revisão. Entre em contato com a equipe de segurança do kernel para saber
+  mais sobre esse procedimento.
+
+
+Árvores
+-------
+
+- As filas de patches, tanto das versões concluídas quanto das versões em
+  andamento, podem ser encontradas em:
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
+
+- As versões finalizadas e identificadas por tags de todos os kernels
+  -stable podem ser encontradas em ramificações separadas por versão em:
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
+
+- As versões candidatas de todas as versões do kernel -stable podem ser
+  encontradas em:
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git/
+
+  .. warning::
+     A árvore -stable-rc é um instantâneo da árvore stable-queue e muda com
+     frequência; por isso, é rebaseada frequentemente. Ela deve ser usada
+     apenas para testes (por exemplo, por sistemas de integração contínua).
+
+
+Comitê de revisão
+-----------------
+
+- É formado por vários desenvolvedores do kernel que se voluntariaram para
+  essa tarefa e por alguns que não se voluntariaram.

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.47.3

