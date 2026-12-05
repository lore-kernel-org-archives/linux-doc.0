Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498466;
	b=NVK0b4nkqZmiuZqjkRp1LBc+2PuXEaYF23BMizb8wVP2ZFT27efYbnhf+h1L3ARi/6Xc
	 q9mk2+8W0k51o3CKtsCebNyCuNh5/AxrGX32Kqv6jxVwk5Iyaj5ODKG1KDwpEN+uDzro4
	 E+yy7YtcCOcRjYbFdvAjwlj1ikeFXJyY54Pn+8rO04yMMc+CS7l2apqMMfaAgtMPVsTh6
	 SoB3CNffrAIZa4wba7Zgcd4edr+1P5UVUvJkyjNDSIm/sokw3VODv0Fq4Sv0Uwk1XECFj
	 Hw+tQvn7uoQ9JI+pisaYh9SujC6lV/j6fLsIzyKqYxKCNcX/yGvx6GHO3haDbO9Ld9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4KXBqoFnkPnm0E3CFyD9Zs7+g2JvZMai6To+IjejfuU=;
	b=gMA5ZS5ovirU5mZHCGISkzns6KPTjy7RTVVra2Q/T2sjVjl29XrMvjT1g8ybXtYCjFNe
	 knK52JzLNufr/zMigfU+7U/yuYegUnZH3qZrbRNFi1NyzyYJniGdTeQ5M4BmYeMPmuCgu
	 sc7XksmnCoHq9gGBjRXppdSYHcNVwwBeA7wI1yjBn+Vku4iQ6JU/9nTfG4OhWG/eM+FAy
	 phnAvzamZPZ5V58e/WHhf8z5fuWTip9bgI1/rPFdrWtMACwGsAFdM9FebrwwZg31Xi7tm
	 T2Ra4likkqBNsD1RVULBV6z1AWxjbspTxxb6oG22vYiVNb2dUhzELSVkhktYUNPofag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ry43bKYK;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E03606A336
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 19:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E03606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ry43bKYK
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2303785c88.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 11:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796498465; x=1797103265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4KXBqoFnkPnm0E3CFyD9Zs7+g2JvZMai6To+IjejfuU=;
        b=Ry43bKYKefRNOMpWKiXu0HhnYc6dc7TS6fSgU6a3zc2SLyi3nawmSgQKqHyj+mAul0
         F/ju+mBLsyZvwiS/lYQQTDFxplOmhym9bgdfSTczbqBSgAnd63VU7/prAFqJQPj5iplR
         7HNi/4G6eyjz/IxPNrZRUHkcdSgiQxa8glx9OI29wJQylKSAhykI2jaF3rGmzW94HIwC
         fnN9fqtqS+SJXftukEwCvQUh9DmAssyPT2jkLgr1KBQxs8QZfpGUh+61XE1IASWj2bz7
         MpTVOj5sXl+O5IqyrhusYdLByg5iBxo3xO8KGzTegP63j3ha4DuJyLXUyWytArnha+md
         UxSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498465; x=1797103265;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KXBqoFnkPnm0E3CFyD9Zs7+g2JvZMai6To+IjejfuU=;
        b=NWt9am5FTGnR7xCirCaZECZ7AL1SP1Ro/NEYNcmWoiDE3wTB7Gz7RrFreEeILQgS+I
         vvqaq4rjIPh1Q9K4WYssxau+s44eWB3EftjzYpdKF7vtxhYnbA1AMtpAZviQauFT4+7I
         CvlQBOuD6oELdrx9yuCcEPnvTPzPy8bv3QXa4urXojxPSjBbPUATauYfpCS/KDGZPK1Y
         uP20eU5Npc+7e6ZA7YHEYnJDHeriqn0G7j3T4z9c7IhZ8v+Eo/jKosmD7Y3xJ8QXxhMn
         Glp1+XKKXhyyaPHAyfgiixWDTFdCBSZWPTpFRdFJPZxwPDRDE/uO7jbXifm83T+ZZnv4
         e+dQ==
X-Gm-Message-State: APuU4Z/ZnLEc/b8J2kofs9lr7gYvrTo8ZuUrQHUtpOPZK/du33j/3m5G
	2dxFT33iZ0vXJRCnkm8jz9ryzUqakA4Asxb1R1Sd4g8Oj1QsPRyhOViKmfBz5cbY
X-Gm-Gg: AZFdTZdOEI5FtTaeuwyuWDFHqXZTJIMut5oXJJjJuNAzVK7FvK6F2B6irUPAkmoK+Qd
	EaAyLU0jfDGTh+5xuw6JYSQOPndW6u0QCuALaAS6EWvxPBFHRSCC0BJI/Cf2AH4E8ckalHiVxu6
	btAb3sGoF5bc1zY7aDzv7FgsBEeFMdhXU1xXGS60g/CjTFJekCRVJKkDXtCXy4/guq5NUMfoYnm
	+7qRESKToa/pzO73iBDkoiyNyZZdsODjfLyAnV8IGx3ceyM9CoWie7DXUbYFgqspVyJPnmVpEZp
	MWg058vqQHbMZvQ6JWv3BEHAchagsj/4tPycMrfUFLsCpbgiWN3RCkSsL9QvsXTU0HwSzvjPs6u
	vkHc9/8NQdVutksp2Jbddo3fXlJ6RsXHKI0If8tSaZp52fUV8Ex14Q0XxRQlNhvqVwX1OjGvwak
	i/UbrmlbthQ5+CBYJlPqudKg5257k01HYTMxzJivGMgmv4cDqLgzo9QLxD0JikImu9vOAcXTZZ5
	3d7gOK/aNBSMy0gfSk16Fj6gYPPULCDqIguEjiJsXI7nfsIgUx2FhITVTWsPpKXQ/Nmqm/gZO1E
	/Uv/pruizlRpDS7D+us3yK10/ORvLjvSI9Jnclz4U8gnruzqYB4UM2jMAJBbHbVQXE9aVNiLxjq
	4K/8s06ymSJ9TkAO0Y8qhXJdmW23+DPURFDpZvubZv+lrdpAvJVCCdl6lToyokJmpNxYwoIhVqu
	iUMIdv4GVDMA==
X-Received: by 2002:a05:7022:b1ca:10b0:1b5:b93b:da99 with SMTP id a92af1059eb24-1b5d705cb82mr5522135c88.3.1796498464526;
        Sat, 05 Dec 2026 11:21:04 -0800 (PST)
Received: from Daniel.bbrouter ([2804:6a90:c:620:b243:562e:3cc5:327c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm22438963eec.13.2026.12.05.11.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:21:04 -0800 (PST)
From: Your Name <danielmaraboo@gmail.com>
X-Google-Original-From: Your Name <you@example.com>
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: [PATCH v2 3/3] docs: translations: pt_BR: use "branch" instead of "ramo"
Date: Sat,  5 Dec 2026 16:19:01 -0300
Message-ID: <20261205191901.59602-4-you@example.com>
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

Replace "ramo(s)" with "branch(es)" in howto, cve and
embargoed-hardware-issues. The text mixed both terms, even in one
phrase ("ramos (branches)").

coding-style keeps "ramo": there it means a branch of an if/else.

Signed-off-by: Daniel Pereira <danielmaraboo@gmail.com>
---
Changes in v2:
- Rebase, no changes.

v1: https://lore.kernel.org/linux-doc/20261116115605.174735-4-danielmaraboo@gmail.com/
---
 Documentation/translations/pt_BR/process/cve.rst          | 2 +-
 .../pt_BR/process/embargoed-hardware-issues.rst           | 4 ++--
 Documentation/translations/pt_BR/process/howto.rst        | 8 ++++----
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/translations/pt_BR/process/cve.rst b/Documentation/translations/pt_BR/process/cve.rst
index 83977eda3..a3e93d1b4 100644
--- a/Documentation/translations/pt_BR/process/cve.rst
+++ b/Documentation/translations/pt_BR/process/cve.rst
@@ -64,7 +64,7 @@ atribuído a partir de seu lote de identificadores reservados.
 
 Nenhum CVE será atribuído para qualquer problema encontrado em uma versão do
 kernel que atualmente não esteja sendo mantida ativamente pela equipe de kernel
-Stable/LTS. Uma lista dos ramos de kernel atualmente suportados pode ser
+Stable/LTS. Uma lista dos branches de kernel atualmente suportados pode ser
 encontrada em https://kernel.org/releases.html
 
 Contestações de CVEs atribuídos
diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
index bb9dec5db..4fdae43d9 100644
--- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
@@ -191,8 +191,8 @@ problemas de segurança de hardware no passado.
 A lista de e-mail opera da mesma forma que o desenvolvimento normal do Linux.
 Os patches são publicados, discutidos, revisados e, se aprovados, aplicados a
 um repositório git não público que é acessível apenas aos desenvolvedores
-participantes por meio de uma conexão segura. O repositório contém o ramo
-(branch) principal de desenvolvimento contra o kernel mainline e ramos de
+participantes por meio de uma conexão segura. O repositório contém o branch
+principal de desenvolvimento contra o kernel mainline e branches de
 retroporte (backport) para versões estáveis do kernel conforme necessário.
 
 A equipe de resposta inicial identificará outros especialistas da comunidade
diff --git a/Documentation/translations/pt_BR/process/howto.rst b/Documentation/translations/pt_BR/process/howto.rst
index db263f89e..712edc339 100644
--- a/Documentation/translations/pt_BR/process/howto.rst
+++ b/Documentation/translations/pt_BR/process/howto.rst
@@ -170,7 +170,7 @@ que são de leitura obrigatória:
 
   :ref:`Documentation/translations/pt_BR/process/applying-patches.rst <pt_BR_applying_patches>`
     Uma boa introdução descrevendo exatamente o que é um patch e como
-    aplicá-lo aos diferentes ramos (branches) de desenvolvimento do kernel.
+    aplicá-lo aos diferentes branches de desenvolvimento do kernel.
 
 O kernel também possui um grande número de documentos que podem ser
 gerados automaticamente a partir do próprio código-fonte ou de
@@ -243,8 +243,8 @@ O processo de desenvolvimento
 -----------------------------
 
 O processo de desenvolvimento do kernel Linux consiste atualmente em algumas
-"branches" (ramos) principais diferentes e muitos ramos de subsistemas
-específicos. Esses diferentes ramos são:
+branches principais diferentes e muitos branches de subsistemas
+específicos. Esses diferentes branches são:
 
   - Árvore principal (mainline) do Linus
   - Várias árvores estáveis com múltiplos números de versão principal
@@ -298,7 +298,7 @@ lançamento principal da árvore mainline. Cada lançamento em uma série
 estável principal incrementa a terceira parte do número da versão,
 mantendo as duas primeiras partes iguais.
 
-Este é o ramo recomendado para usuários que desejam o kernel estável
+Este é o branch recomendado para usuários que desejam o kernel estável
 mais recente e não estão interessados em ajudar a testar versões de
 desenvolvimento ou experimentais.
 
-- 
2.56.1

