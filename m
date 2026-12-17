Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479012;
	b=zBAfuZqmaiMu5v6HRo13Hk2WCskEDf4gpWSqyjZaWm1+B6gIwMtvT2vvyLAraSciE/nm
	 O0caLWoJef59pdKtICrCGJNUt1vrsS1WxuC33R3xctdcVx/Nt7YKJmoH0qntcz/rllFZT
	 11YhgZe9+8gifQNJA4G+Dx4Y3UjWZJaRlJ1/NeQVaeLR/cFIdm3IH/QvG0wsXR0tiKl8Y
	 OYsP7fVlQcnLZS68Uzl4ttFPJLTIrkricUvqWMWb9T9obluyi3YtL0XdznWThFrGF6OY1
	 p50eqOKQKrOlsEBgNA3VimEPzoN1lcaKdEr9gm+JYs/I/bvMT8BUsWNJ3IArFcB7O9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L0HmwiYc9b1zOdfKjNoouDLBMxiC6yUooDXvME+D6SM=;
	b=iICV0u8ySIrsvZPyQhveCZxm44Jf4fI2Ya2jXWWku7XQ8aJ/NvGTeh9hc9l7/p3Z8j/5
	 Zm0Ya7/PfolzgO33OJQqlNG4WhYPKZRoZRkhMSNPpXdlJ3fxH1vksNw8DAPJhgAuLCmwF
	 xqwk7qboVDvjjB3wmh1pl3eOGZhGzEnxn02Acto5U1tt38tQ2Y9IpWn+ALaPq9RecTsEt
	 LBkdwun4c4upSXH0pLPd8rjbNGKXc0s2xXfABpKrbEigf/TEZRlWQh2bEBqTn13Aiz/OA
	 8Hc0w7ikNZiU9U5gVfuSNtnmhD2AM/8tbBoW1s4CchNjfwv8uD/ALn/o1iQvnFm7swQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rj0xiSxB;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84792606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 03:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84792606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rj0xiSxB
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso381976eec.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 19:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479011; x=1798083811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0HmwiYc9b1zOdfKjNoouDLBMxiC6yUooDXvME+D6SM=;
        b=Rj0xiSxB/Rn8xEsQeboRtSpsSZ99Mjga6ULhP6uJNbG3snB/NmNBz9VmtPle+WypEd
         b61gtVpFCf1EXp7bGagZT/uoZ9nqCflGtLN/1cCt0Xy4W0VCtj2EkWUtNjTU8GQdj8E0
         QHwyKoj0USUXbXfS3ZLaPEda8fxhMQ4SHd25H6dKgGhaAuCz79yGAbYMdECo49fHOl8l
         A5A/HHflOXot66V9NERyEZh9wg0hC3FrCY2EmRDEdgKZeqi4cev6IKlIJwATtRZjxLFZ
         1XAQ+E/PT72l0PENoA4QJSQ9BeL0JMgsZjc2vFp0p61+IpsKBFfYFJRdd/glBn6tInBW
         8qOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479011; x=1798083811;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L0HmwiYc9b1zOdfKjNoouDLBMxiC6yUooDXvME+D6SM=;
        b=o9bjfDVe9qGuo9s2AIJVUfw/5sU65vldcx3onGzTagcpmM56B5sCFHdBUKzgcUXtvC
         U53oVyWWKC5lvgw3W4wLd1i6GkkqUuU2vzfQJaNl6wE1P+uw9NfhhJBo/46q0hB4nnDm
         EqxfvkI/Ay2Zurym8ziBvGm+1PIZgVWM00uZtjkOhygnMZQzSrm48mJs2qJTwU+T0OgL
         3cpEcuiNtFUHPy6oNDJv8deLs3ZbFfrfaTwKn7Hy9NCbEEn9cuXtZFw+nWuqr+slI9Sw
         nsbQqDYlKfpbiP7YgndeLbvAk8lBL1Bp15l680MKDbx0IVAsTqxv0V2/9OLt5W/+f281
         3DkQ==
X-Forwarded-Encrypted: i=1; AL+hErFRfBmqiTOxUqcqb7xCJM//CGTZDfBg18xXI2Kd9jzhelQc9sZYAYVlyuXP4X6FvjP+lHDiC1hl2qY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnkUlFyFr0H03jritlb6aONR9H64N4TN8iYU4IWb8JN2bgxb0L
	igzm65mVNbn0R53kME2nOdNJ/qdjrB9Bk4e3u8MCUF5DY0+G+qQG/ciN
X-Gm-Gg: AZFdTZdMoCvcFq3wP5nyXpSrJjQE4H4a4DB482Tz8ko4QBLcZ+cAwdKEAoSx9+8PQwx
	vDoEB7Un3oSOT3lhWLSwZVAH6GX6gTCEOZ+VGkuYz9+HawoSI6NLbVm+4i/+XvYOR/8SOp3OuoV
	/rzMP1xNp6gPbRm5ZCUX0YfjGMZReueUXKKF+TJueF+wZBjruz1sLa0r+uNIn7I/IzXNFsuiGG9
	qkvw5Q35mVu+WiYYZsAoQB0Cw3GMHFxceN9W0+YdX1QSuvb+I33wI31CKO5wg1Ir+18hWUOJeJa
	4FqTpHb0IT1J9rHvi8D9diUX2OElglUy8Iop9TxZDzgyh9T2jJCIhNAQ1V/R/NFt6Nd7I0GzsSB
	CMsTZsQ7twNciyvCsXxLBl6rDWrTv/uNItvtq8egwRQW+I3/4ZRExHlER1R9QcMoTk/znyJw/V6
	AqimBdb/RebQ2F9fWcTONFXcbP4RzaDN6RFqMm60jg+8vFXH2imBogge8/J4XMjFz9Mw83pqq8v
	O68oChgT7sWWkACxJFTiaTSMlE/vnM4l5WYeR075j45p8VroKRZ31Fz96GNoBCo1ppSfo7WR+B1
	2ZsWaYLSGDx1VeHd8Lkqr0xP+l+bZVUciHzfjonjLyIRfJzDixM1ot50MQ==
X-Received: by 2002:a05:693c:2d8f:b0:386:b526:251e with SMTP id 5a478bee46e88-38a725a4803mr632646eec.10.1797479010394;
        Wed, 16 Dec 2026 19:43:30 -0800 (PST)
Received: from traducoes.. ([201.54.181.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm14718942eec.15.2026.12.16.19.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:43:29 -0800 (PST)
From: Matheus Patriota <matheuslinuxdeb@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Daniel.pereira@linux.dev,
	linux-doc@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Matheus Patriota <matheuslinuxdeb@gmail.com>
Subject: [PATCH] docs: pt_BR: translate process/stable-kernel-rules.rst
Date: Thu, 17 Dec 2026 03:43:00 +0000
Message-ID: <20261217034300.12813-1-matheuslinuxdeb@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Translate Documentation/process/stable-kernel-rules.rst into Brazilian
Portuguese and add it to the pt_BR process index.

Update the translation through commit 202107dcc73b
("docs: stable-kernel-rules: drop rules the stable trees do not apply")

Signed-off-by: Matheus Patriota <matheuslinuxdeb@gmail.com>
---
 .../translations/pt_BR/process/index.rst      |   1 +
 .../pt_BR/process/stable-kernel-rules.rst     | 250 ++++++++++++++++++
 2 files changed, 251 insertions(+)
 create mode 100644 Documentation/translations/pt_BR/process/stable-kernel-rules.rst

diff --git a/Documentation/translations/pt_BR/process/index.rst b/Documentation/translations/pt_BR/process/index.rst
index 9e2954895142..83ed578c620e 100644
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
index 000000000000..efda0439fded
--- /dev/null
+++ b/Documentation/translations/pt_BR/process/stable-kernel-rules.rst
@@ -0,0 +1,250 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _pt_BR_stable_kernel_rules:
+
+Tudo o que você sempre quis saber sobre as versões -stable do Linux
+===================================================================
+
+Regras sobre quais tipos de patches são aceitos, e quais não são, na árvore
+"-stable":
+
+- Ele, ou uma correção equivalente, já deve existir na linha principal
+  (upstream) do Linux.
+- Deve ser correto e testado.
+- Deve seguir as regras de
+  :ref:`Documentation/translations/pt_BR/process/submitting-patches.rst
+  <pt_BR_submittingpatches>`.
+- Deve corrigir um bug real que incomoda as pessoas ou apenas adicionar um ID
+  de dispositivo. Para detalhar o primeiro ponto:
+
+  - Ele corrige um problema como um oops, um travamento, corrupção de dados,
+    uma falha de segurança real, uma peculiaridade de hardware, um erro de
+    compilação (mas não para itens marcados como CONFIG_BROKEN) ou algum
+    problema do tipo "oh, isso não é bom".
+  - Problemas graves relatados por um usuário de um kernel de distribuição
+    também podem ser considerados se corrigirem um problema notável de
+    desempenho ou interatividade. Como essas correções não são tão óbvias e
+    apresentam um risco maior de uma regressão sutil, elas só devem ser
+    enviadas por um mantenedor de kernel de distribuição e incluir um adendo
+    com link para um registro no Bugzilla (caso exista) e informações
+    adicionais sobre o impacto visível para o usuário.
+  - Nada de correções "triviais" sem benefício para os usuários (alterações
+    de ortografia, limpeza de espaços em branco, etc.).
+
+
+Procedimento para enviar patches para a árvore -stable
+------------------------------------------------------
+
+.. note::
+
+   Patches de segurança não devem ser tratados (exclusivamente) pelo processo
+   de revisão da série -stable, mas devem seguir os procedimentos descritos em
+   :ref:`Documentation/translations/pt_BR/process/security-bugs.rst
+   <pt_BR_securitybugs>`.
+
+Existem três opções para enviar uma mudança para as árvores -stable:
+
+1. Adicionar uma 'tag stable' na descrição de um patch que você envia para
+   inclusão na linha principal.
+2. Pedir à equipe do stable para incluir um patch que já esteja na linha
+   principal.
+3. Enviar um patch para a equipe do stable que seja equivalente a uma mudança
+   já integrada à linha principal.
+
+As seções abaixo descrevem cada uma das opções com mais detalhes.
+
+A :ref:`pt_BR_option_1` é **fortemente** preferida; é a mais fácil e comum.
+A :ref:`pt_BR_option_2` destina-se principalmente a mudanças para as quais o
+backporting não foi considerado no momento da submissão. A
+:ref:`pt_BR_option_3` é uma alternativa às duas opções anteriores para casos em
+que um patch integrado à linha principal precisa de ajustes para ser aplicado
+em séries mais antigas (por exemplo, devido a alterações na API).
+
+Ao utilizar a opção 2 ou 3, você pode solicitar que sua mudança seja incluída
+em séries estáveis específicas. Ao fazer isso, certifique-se de que a correção
+ou uma equivalente seja aplicável, submetida ou já esteja presente em todas as
+árvores estáveis mais recentes que ainda recebem suporte. Isso é feito para
+evitar regressões que os usuários poderiam encontrar posteriormente ao
+atualizar se, por exemplo, uma correção integrada ao 5.19-rc1 fosse
+retroportada para o 5.10.y, mas não para o 5.15.y.
+
+.. _pt_BR_option_1:
+
+Opção 1
+*******
+
+Para que um patch que você envia para inclusão na linha principal seja
+coletado automaticamente mais tarde para as árvores estáveis, adicione esta tag
+na área de sign-off::
+
+  Cc: stable@vger.kernel.org
+
+Use ``Cc: stable@kernel.org`` em vez disso ao corrigir vulnerabilidades não
+divulgadas: isso reduz a chance de expor acidentalmente a correção ao público
+por meio do 'git send-email', já que e-mails enviados para esse endereço não
+são entregues em lugar nenhum.
+
+Assim que o patch estiver na linha principal, ele será aplicado à árvore
+estável sem que nada mais precise ser feito pelo autor ou mantenedor do
+subsistema.
+
+Para enviar instruções adicionais à equipe do stable, use um comentário inline
+no estilo shell para passar notas arbitrárias ou predefinidas:
+
+* Especifique quaisquer pré-requisitos adicionais de patch para o cherry
+  picking::
+
+    Cc: <stable@vger.kernel.org> # 3.3.x: a1f84a3: sched: Check for idle
+    Cc: <stable@vger.kernel.org> # 3.3.x: 1b9508f: sched: Rate-limit newidle
+    Cc: <stable@vger.kernel.org> # 3.3.x: fd21073: sched: Fix affinity logic
+    Cc: <stable@vger.kernel.org> # 3.3.x
+    Signed-off-by: Ingo Molnar <mingo@elte.hu>
+
+  A sequência de tags tem o significado de::
+
+    git cherry-pick a1f84a3
+    git cherry-pick 1b9508f
+    git cherry-pick fd21073
+    git cherry-pick <este commit>
+
+  Observe que, para uma série de patches, você não precisa listar como
+  pré-requisitos os patches presentes na própria série. Por exemplo, se você
+  tiver a seguinte série de patches::
+
+    patch1
+    patch2
+
+  onde patch2 depende de patch1, você não precisa listar patch1 como
+  pré-requisito de patch2 se você já tiver marcado patch1 para inclusão no
+  stable.
+
+* Indique os pré-requisitos de versão do kernel::
+
+    Cc: <stable@vger.kernel.org> # 3.3.x
+
+  A tag tem o significado de::
+
+    git cherry-pick <este commit>
+
+  Para cada árvore "-stable" começando com a versão especificada.
+
+  Nota: essa marcação é desnecessária se a equipe do stable puder derivar as
+  versões apropriadas a partir das tags Fixes:.
+
+* Adiar a coleta de patches::
+
+    Cc: <stable@vger.kernel.org> # after -rc3
+
+* Apontar problemas conhecidos::
+
+    Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.3
+
+Além disso, existe uma variante da tag stable que você pode usar para fazer
+com que as ferramentas de backporting da equipe do stable (por exemplo, AUTOSEL
+ou scripts que buscam commits contendo uma tag 'Fixes:') ignorem uma
+mudança::
+
+     Cc: <stable+noautosel@kernel.org> # reason goes here, and must be present
+
+.. _pt_BR_option_2:
+
+Opção 2
+*******
+
+Se o patch já tiver sido mesclado à linha principal, envie um e-mail para
+stable@vger.kernel.org contendo o assunto do patch, o ID do commit, por que
+você acha que ele deve ser aplicado e para quais versões do kernel você deseja
+que ele seja aplicado.
+
+.. _pt_BR_option_3:
+
+Opção 3
+*******
+
+Envie o patch, após verificar se ele segue as regras acima, para
+stable@vger.kernel.org e mencione as versões do kernel às quais você deseja
+que ele seja aplicado. Ao fazer isso, você deve anotar o ID do commit upstream
+no changelog da sua submissão com uma linha separada acima do texto do
+commit, desta forma::
+
+  commit <sha1> upstream.
+
+Ou, alternativamente::
+
+  [ Upstream commit <sha1> ]
+
+Se o patch enviado divergir do patch upstream original (por exemplo, porque
+teve que ser ajustado para a API mais antiga), isso deve ser muito claramente
+documentado e justificado na descrição do patch.
+
+
+Após a submissão
+----------------
+
+O remetente receberá um ACK quando o patch tiver sido aceito na fila, ou um
+NAK se o patch for rejeitado. Esta resposta pode levar alguns dias, de acordo
+com as agendas dos membros da equipe do stable.
+
+Se aceito, o patch será adicionado à fila -stable, para revisão por outros
+desenvolvedores e pelo mantenedor do subsistema relevante.
+
+
+Ciclo de revisão
+----------------
+
+- Quando os mantenedores do -stable decidirem por um ciclo de revisão, os
+  patches serão enviados para o comitê de revisão, para o mantenedor da área
+  afetada pelo patch (a menos que o remetente seja o mantenedor da área) e em
+  CC: para a lista de discussão linux-kernel.
+- O comitê de revisão tem 48 horas para dar ACK ou NAK no patch.
+- Se o patch for rejeitado por um membro do comitê, ou membros da lista
+  linux-kernel fizerem objeções ao patch, trazendo problemas que os mantenedores
+  e membros não perceberam, o patch será descartado da fila.
+- Os patches que receberam ACK serão postados novamente como parte de uma
+  versão candidata (-rc) para serem testados por desenvolvedores e
+  testadores.
+- Normalmente apenas um lançamento -rc é feito; no entanto, se houver quaisquer
+  problemas pendentes, alguns patches podem ser modificados ou descartados, ou
+  patches adicionais podem ser enfileirados. Lançamentos -rc adicionais são
+  então lançados e testados até que nenhum problema seja encontrado.
+- Responder aos lançamentos -rc pode ser feito na lista de discussão enviando
+  um e-mail "Tested-by:" com qualquer informação de teste desejada. As tags
+  "Tested-by:" serão coletadas e adicionadas ao commit de lançamento.
+- Ao final do ciclo de revisão, o novo lançamento -stable será publicado
+  contendo todos os patches enfileirados e testados.
+- Patches de segurança serão aceitos na árvore -stable diretamente da equipe
+  de segurança do kernel, e não passarão pelo ciclo normal de revisão. Entre
+  em contato com a equipe de segurança do kernel para mais detalhes sobre este
+  procedimento.
+
+
+Árvores
+-------
+
+- As filas de patches, tanto para versões concluídas quanto para versões em
+  andamento, podem ser encontradas em:
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/stable-queue.git
+
+- Os lançamentos finalizados e marcados (tagged) de todos os kernels estáveis
+  podem ser encontrados em branches separados por versão em:
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
+
+- A versão candidata de todas as versões estáveis do kernel pode ser
+  encontrada em:
+
+    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git/
+
+  .. warning::
+     A árvore -stable-rc é um instantâneo no tempo da árvore stable-queue e
+     mudará frequentemente, portanto, passará por rebase com frequência. Ela
+     deve ser utilizada apenas para fins de teste (por exemplo, para ser
+     consumida por sistemas de CI).
+
+
+Comitê de revisão
+-----------------
+
+- Ele é composto por vários desenvolvedores de kernel que se voluntariaram
+  para esta tarefa, e alguns que não o fizeram.
-- 
2.43.0

