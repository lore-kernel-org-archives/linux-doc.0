Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498462;
	b=GD9ERMBSp64xYZRt/hdWMKwYk43yGzIr7Ua106Z6Ed/Fkt1FfoEgedIUxNICmBuIV6CV
	 x1dIO4Bqr2IMx3fQ6AvYW6M+zUCQZE6MwSG7+G4MLld+x8FRDQItMyE/+g3nGKg2wMTbt
	 3r88sN1QqpvfjPbgRC4yCGHjvRCRGclrz5zpnslV13R4+X1L8iigAEJ9CGNWtUDxKuR7T
	 G2ZGgdonpWKKxFyyCAeZ4svmL/C4bl6i4Kk5dRUw7MguPFFcstFA7fP/I3AADorH5pbcX
	 Tsay8ExeNNKDZ2EeOVZg16/UBIaarlHZNA2k1RPB7E+G22loLa9UIx9IL5FCqfbZA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GC/h1Pb5UypeVMpzpHtE+KNOI7wKy+hv/djxkjIUC0I=;
	b=zkarYc7dTdNdxJL/6IvYqsX3GOcKPFEmh5esjSaRhhEoM5GrwlkASaSR60x0rdTL/EGZ
	 n4Cfanc7WxhP8YaGxdusttszym3zIHuWkJhWNfWkBLg/cMluh6urCJJdhiy1K+UHcn+iY
	 jzpCUBf3QNJRL/RtdRVK9vmONoSvoylsXqjewtd38qIBT8YiVTGvU2vU8oHLsNslJ7nu7
	 xIoTj35c5aSnrV3XLaMUkg5rRXm+hU0PK6sHEeGQlflIc9ik7awiD4hlm5cAiGXxGzDwi
	 QY2de0/TneHODVx5qbaTiGvHNJ7VnIXFQnfVavd46Dzk/4kNTtu01aGRCNDkz1pDVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlLXhtte;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6190A606A333
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 19:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6190A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlLXhtte
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso3309845eec.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 11:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796498461; x=1797103261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GC/h1Pb5UypeVMpzpHtE+KNOI7wKy+hv/djxkjIUC0I=;
        b=KlLXhtteQXeMIeR7SMnyw7YXLRZ0QjJPgTx13y/ZcDbyX1pmvRdx/6TRUA/AjNUh6b
         7nNWoIDTu5fxMBtnFMh32M/JDEXP7AAjm/hFz8eExjje1RghuiTJWMNNe+0saKWhoF8T
         CI21pyI1Lq+jdDGkCnw7TXT5uuw32PvpPmmvF67CkUkLfDhzLzH5X+V2ZwEdEPpi77vW
         UgOivWw6gZzn7fxLtofNoVVnq3Y8oUCLpDVp7abhwJaNQNKZ+iM4OYQXlWNVsyJTORSs
         bFc+SWOWxmo4SvxMpJaBSm/5chD5L5QzcFsKQReYumVq5opKvaDS10qYVikBs1aZ/Wxj
         GbvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498461; x=1797103261;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GC/h1Pb5UypeVMpzpHtE+KNOI7wKy+hv/djxkjIUC0I=;
        b=hIqwM/Sa04Is2P9yeirAaYqcHT+AOpQ/byPTqhexjBzHMSKYwQPR2dOuhGcCSN21gN
         pgkXSZhNWrA80hjbalSbUJJ8iGa5K9hkvAR/Ajd8sBUIlax1qM7OUTllzpl1Hl40KTV7
         b9/TTb3qjt5SpB5bX7kyaiW31b2tLsW/YpCsnt0Cf/NSzL5qlr70NVWtOKsBJMHhaQMb
         iRmjDcvgjgQ48B73MSRSQSbSUbBEECMQx7NTSBEyLNUyS5l9KV51hsc3ylSnnNYFZnFW
         sOtVIM1J+y1d6DUgh+uHcv/TLCDGfjUL2iy4E5o+d6kaXa0oD6NkqQGBM+uCW+D541Xj
         JseA==
X-Gm-Message-State: AB4q+uE1m+EsZNoQE1Nb5rh4vq6I8cgwfKdUE0Z8+ZmkivF/0BtZp3dx
	iqRtRI8dfdmZFJMbzvCrOgMf7/GDVlZQsEOiTdUWoDNmuQa55JHRuWke+gEsg+kj
X-Gm-Gg: AZFdTZeE/8sPxFAw3Fd3pkx9zfArl9bXKNNfXF6N5meHqfuO0qE+9PcdjTYf8eWXKBW
	ELIlflcg3USy9ZM5Mp6Ogb68VIwPPd+GFfSGREgoMUEDteQ4t8nZqfGntkMfBoCmRz/YHw1XDnr
	yNaqBrQWIfBSqbhQFM3jVrxrsNuj48pOAJwQwUkAjlAjVE1iTkuEgz1+wfzQctNE3B8liSmXrBu
	fjuUw1Du5gh3NY5CiUo0M/4A7m/nj8uIgLjwayu0zNWPpV8LU5meUVRjhqfUTQV3ph9xZKi+7tC
	omNhoDnZCajbzxKewSBWkig90Jt0Z26Jm3LAQFDYwGOC0jWE2sxMKW2pvviMX5PL/2gUL5nEmI0
	aElSk1dn9mn9wUREDtRTJCFez/gsiTzCLFRpq2Y1sz+GT9rjnPyFg+RBujBRPSCnEWBgYBMkK2v
	e5sg0HobULPgFNkwpEmUR2yUo3Il3OygUvEHHNtIzrcDszB+FpIeIu9l3e28Fn0kuYE7iqRAwKa
	wJVqs3Jw/iNPENxrrGDOAOtjbjTToGM2MAgyjHKTJcVIaB+bAqfR4CH40tCgeWefqYUV28LKow2
	4FvgUwi0x+7BONznHlunc8lDLJwNyaDpuxUgXc+nMnF1mCENz+1k4UH0rzexm/Vd2+Cajwif5Pe
	S9C5P5Tf/6vUXokX6mGYY3d95SRaAHG+6n8YZIFB/xU9EsurUG2ipsQA9IZaLmD+qQqxkUPOrI/
	TR7kaPEOMR4w==
X-Received: by 2002:a05:7301:4712:b0:386:b351:d5eb with SMTP id 5a478bee46e88-387521608d7mr6220526eec.7.1796498461453;
        Sat, 05 Dec 2026 11:21:01 -0800 (PST)
Received: from Daniel.bbrouter ([2804:6a90:c:620:b243:562e:3cc5:327c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm22438963eec.13.2026.12.05.11.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:21:01 -0800 (PST)
From: Your Name <danielmaraboo@gmail.com>
X-Google-Original-From: Your Name <you@example.com>
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: [PATCH v2 2/3] docs: translations: pt_BR: use plain filenames in process index
Date: Sat,  5 Dec 2026 16:19:00 -0300
Message-ID: <20261205191901.59602-3-you@example.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205191901.59602-1-you@example.com>
References: <20261205191901.59602-1-you@example.com>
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

From: Daniel Pereira <danielmaraboo@gmail.com>

- index: list entries by filename only, as in the English original,
  so titles come from each document and cannot go out of sync.
- index: drop ".rst" from contribution-maturity-model.
- howto: "COMO FAZER" -> "Como fazer". The title now shows in the
  index and was the only one in upper case.

Signed-off-by: Daniel Pereira <danielmaraboo@gmail.com>
---
Changes in v2:
- Rebase; list researcher-guidelines by filename too.
- Drop the indentation note, the patch does not change it.

v1: https://lore.kernel.org/linux-doc/20261116115605.174735-3-danielmaraboo@gmail.com/
---
 .../translations/pt_BR/process/howto.rst      |  2 +-
 .../translations/pt_BR/process/index.rst      | 76 +++++++++----------
 2 files changed, 39 insertions(+), 39 deletions(-)

diff --git a/Documentation/translations/pt_BR/process/howto.rst b/Documentation/translations/pt_BR/process/howto.rst
index 6f0b3cd9d..db263f89e 100644
--- a/Documentation/translations/pt_BR/process/howto.rst
+++ b/Documentation/translations/pt_BR/process/howto.rst
@@ -2,7 +2,7 @@
 
 .. _pt_process_howto:
 
-COMO FAZER o desenvolvimento do kernel Linux
+Como fazer o desenvolvimento do kernel Linux
 ============================================
 
 Este é o documento definitivo sobre este tópico. Ele contém instruções
diff --git a/Documentation/translations/pt_BR/process/index.rst b/Documentation/translations/pt_BR/process/index.rst
index cb9724b5f..9e2954895 100644
--- a/Documentation/translations/pt_BR/process/index.rst
+++ b/Documentation/translations/pt_BR/process/index.rst
@@ -24,10 +24,10 @@ sua entrada na comunidade do kernel.
 .. toctree::
    :maxdepth: 1
 
-   Como começar <howto>
-   Guia do Processo de Desenvolvimento <development-process>
-   Enviando patches: o guia essencial para colocar o seu código no kernel <submitting-patches>
-   Lista de verificação para submissão de patches do kernel Linux <submit-checklist>
+   howto
+   development-process
+   submitting-patches
+   submit-checklist
 
 Ferramentas e guias técnicos para desenvolvedores do kernel
 -----------------------------------------------------------
@@ -38,16 +38,16 @@ devem estar familiarizados.
 .. toctree::
    :maxdepth: 1
 
-   Requisitos mínimos <changes>
-   Linguagem de programação <programming-language>
-   Estilo de codificação do kernel Linux <coding-style>
-   Guia PGP para mantenedores do kernel <maintainer-pgp-guide>
-   Informações sobre clientes de email para Linux <email-clients>
-   Como aplicar patches <applying-patches>
-   Backporting e resolução de conflitos <backporting>
-   Adicionando uma nova chamada de Sistema <adding-syscalls>
-   Por que a classe de tipo "volatile" não deve ser usada <volatile-considered-harmful>
-   Como não Deixar as ioctls malfeitas <botching-up-ioctls>
+   changes
+   programming-language
+   coding-style
+   maintainer-pgp-guide
+   email-clients
+   applying-patches
+   backporting
+   adding-syscalls
+   volatile-considered-harmful
+   botching-up-ioctls
 
 Guias de políticas e declarações de desenvolvedores
 ---------------------------------------------------
@@ -58,18 +58,18 @@ Estas são as regras pelas quais tentamos viver na comunidade do kernel
 .. toctree::
    :maxdepth: 1
 
-   Regras de licenciamento <license-rules>
-   Código de Conduta de Compromisso do Colaborador <code-of-conduct>
-   Interpretação do Código de Conduta do Kernel Linux <code-of-conduct-interpretation>
-   Modelos de Maturidade para Contribuição no Kernel Linux <contribution-maturity-model.rst>
-   Declaração de Aplicação do Kernel Linux <kernel-enforcement-statement>
-   Declaração sobre Drivers do Kernel <kernel-driver-statement>
-   A interface de drivers do kernel Linux <stable-api-nonsense>
-   Estilo de gerenciamento do kernel Linux <management-style>
-   Diretrizes para pesquisadores <researcher-guidelines>
-   Assistentes de código <coding-assistants>
-   O manual da árvore tip <maintainer-tip>
-   Conclave (Continuidade do projeto) <conclave>
+   license-rules
+   code-of-conduct
+   code-of-conduct-interpretation
+   contribution-maturity-model
+   kernel-enforcement-statement
+   kernel-driver-statement
+   stable-api-nonsense
+   management-style
+   researcher-guidelines
+   coding-assistants
+   maintainer-tip
+   conclave
 
 Lidando com bugs
 ----------------
@@ -81,10 +81,10 @@ gerenciamento de bugs e vulnerabilidades.
 .. toctree::
    :maxdepth: 1
 
-   Dicas de depuração para desenvolvedores do Kernel Linux <debugging/index>
-   Falhas de segurança <security-bugs>
-   Problemas de hardware sob embargo <embargoed-hardware-issues>
-   CVEs <cve>
+   debugging/index
+   security-bugs
+   embargoed-hardware-issues
+   cve
 
 Informações para mantenedores
 -----------------------------
@@ -95,12 +95,12 @@ mantenedores de subsistemas.
 .. toctree::
    :maxdepth: 1
 
-   Manuais dos mantenedores <maintainer-handbooks>
-   Processo do subsistema de rede (netdev) <maintainer-netdev>
-   Processo do subsistema SoC <maintainer-soc>
-   Conformidade de DTS para SoC <maintainer-soc-clean-dts>
-   Processo do subsistema KVM x86 <maintainer-kvm-x86>
-   Subsistema de Devicetree e Open Firmware <maintainer-devicetree>
+   maintainer-handbooks
+   maintainer-netdev
+   maintainer-soc
+   maintainer-soc-clean-dts
+   maintainer-kvm-x86
+   maintainer-devicetree
 
 Outros materiais
 ----------------
@@ -111,5 +111,5 @@ a maioria dos desenvolvedores:
 .. toctree::
    :maxdepth: 1
 
-   Index de documentos do Kernel <kernel-docs>
-   Interfaces, recursos de linguagem, atributos e convenções obsoletos <deprecated>
+   kernel-docs
+   deprecated
-- 
2.56.1

