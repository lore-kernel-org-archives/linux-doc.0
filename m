Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498458;
	b=L3Pz3sdoJl57Bkw4E3m/udDSCOH1LN6NE520P1cRtsh5BajM+YmKsOBjZc2kgKXTUaEL
	 BrRdshNvz+CphrOpJM7y59p0oq2kma51tKmH76CQcr7c3fSj4rW6dvCe20lk2v0JCTM7L
	 xBXBs7Ql7FQqRPwTMogJBUyI1TRUv+PESqIH94ESmrmDvS9SRp3RZ3MDQ6OAGz7TGrJFF
	 zmcwYVVqSmjRkSfd9BoqZwEcYHiczsrDAiUZY7JUp6E5G103GlenN+q+6XtVLGMsIxIkQ
	 iGg2PlPI+MMOVTOoAN273ZKuLORrbGar3McIVoGAYhMP2cG9+Ja1HRMUFjoKOIK7EBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VWexjBiiwTkgje9bX/qtNLcwwZxVyuGcevOs9OyBvTI=;
	b=JSJSFhHCrsJZCpNSDCS/MWo7f0c1ScgzXthz0+ga3hgBzCVMPtoS1WT6nSaw+kvyo7Z5
	 ZDJ74wf5krSESwxV9o6hOeAbSPrYBkGmytcrPm4Ie1oTWqp0u6vMSZKttk1qTjzPwhESu
	 qVZLEX/bOZA1UwpO5UB9iHhWhXLNZ1fmgB9r72VAkLC5seN7RcrtvNTi6ny1WMmDPY4gO
	 2DjcveIwb3VfyO4gJ+WwcDfpqYg6iBsGyVnK6Ycy69EqpkEqidZ3/6a3j5YTk9/xJVIkM
	 R+4ZaGSq5zCKlOO2rzuZIkYyKuXFEIFRoUywc3ypj7LEouPDO15GnO8Iv0eN0TYnLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUJr8Xis;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4A2606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 19:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUJr8Xis
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so3018104c88.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 11:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796498457; x=1797103257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VWexjBiiwTkgje9bX/qtNLcwwZxVyuGcevOs9OyBvTI=;
        b=HUJr8XisyDhrPXuFobN7tWM/DwhhvjbN5dh7Gxbv6KWtZL+KOyZfBUHMafwxjvhObG
         B1o19Jy1trX9Ics0/FkeZ+mwoBvJiCnnQVs3cCQYk7KZw2O9fiYlIEAAprW5nmlcTw85
         YJkP+wRze6Am1j5HciSvBBT1d9I9XXHhuuYnVzxcNROhlET0AZAXRhONd1BknE3yRyq7
         h3TqOELUpqBBsdGkXQWfbpSpaQqCRKEygX6sWDXMG+lMxSrpEWTnt5h7WZhQHwuWlDT3
         eU8RXGBHWrev7T1jDhyOgR3bjDHbMTawG210phLUwR70NeGTsZAI+gZDguTTeePcAFB1
         h9uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498457; x=1797103257;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWexjBiiwTkgje9bX/qtNLcwwZxVyuGcevOs9OyBvTI=;
        b=iKux5x3oPqvG0ukmu3+UXYoGS0XDvdXRWZvAw0ZnljwizLKuyN6AzvX1vh5XtQd3/N
         pZn7nh6dbPi5F/y7g06ic0j/ucFx4QX5v8ly293CZ7OrOmwaQ1lcG5A/HBEUZz9/QbPw
         hbgbTJxU5UnH81uP9mzvbDmRgCY31HPxrTX3Z5fwcSlgvYsXN+pZpbKKEYL3crHHGrGI
         IB8iaRbQYf8feAEMVqO4oZE3i8+Fx0R+yDtqQULR/jwaoIacb1Zswen2Zy4DI1tlQvoZ
         BP5IHwClpTF6KZi+yNQdNe1676JFZt5Ptvk3I4a2YiSF8Fr8Nof3xqwusHsfM7P5hs/m
         V7bQ==
X-Gm-Message-State: APuU4Z+11MzHFJ1t6SOMzEVnlDyLR6z2jl5bDbqyoUvdL2hRB0ITHP6r
	9qdWume7uG3NWxLbYQfkjLKxcxUbBU+jzKzlOdHDyKaqC/rq35BKHW/b
X-Gm-Gg: AZFdTZebY3CQB1kanUMiJ9JWu6xydoJZfdo26keRum+psFOdhO8MWnYYaiGk9/UC0iN
	tFCnT8G5vFc3wA6PkY3zLarzxjVjPT5kG9fQlz1XAegJEZrOJ2XhYRkvnlxVGDsjNpahCW3i8lp
	pahOYNmEwX3lx/yPqRnsn+dloC2Acw8XZ53spp7tNnKwL3sY1eafHrVY2CzYEbhYMWQ4P04bSU4
	V5jeCKVj0VGQMXJf8FPr08ZSO+kXbztsvATLmaqpneCP0uzrbOHXHKbbwsNxMO/u5jrgcqqpdx/
	DtE0FictNZa8qbh/iLtfEziDpJAzHfEs8YMRZ4q5q3+RPBbZA1S6r68ZlQK9ZHjzMBN4rwa8La1
	FRtLKPwrZVeIUR1rBIYEwLA9T88UIIwA0rSMLBzoVwxpGHba3e4sOX3SAXvdMfVWn8QkwRlbf4p
	FfIw8GCRQiiJ7QZ5kI4Wc01frOFlAlt7DUCsUIkZqUOacwA5EPH15md/fUWQ7a8M6ZeleLy/pZ+
	Ka+DWpCjlABwcT2Rh1v4khfWVk/4HmPfSQGbhYOI7c2MVhxX7F31ibvxYBzNcjO/8yU7LGLX1Pv
	+AhDzfY3jhboX4oHKx+eXz04KvSy/b5E9SIM8QfdHOqakTAIB0xGxTX87ZhYc0nAnYGApT8RbNc
	rFedGAvNWcNLHT+pKtC7H8MujtbPd4rBLDE1UFI4Od68Lf2GnwOAdCzdXxQiz3/rGNW5YnCxNUS
	ZGbjhicO3czg==
X-Received: by 2002:a05:701b:42c9:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1b5d7239171mr5847298c88.28.1796498457268;
        Sat, 05 Dec 2026 11:20:57 -0800 (PST)
Received: from Daniel.bbrouter ([2804:6a90:c:620:b243:562e:3cc5:327c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm22438963eec.13.2026.12.05.11.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:20:57 -0800 (PST)
From: Your Name <danielmaraboo@gmail.com>
X-Google-Original-From: Your Name <you@example.com>
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: [PATCH v2 1/3] docs: translations: pt_BR: fix wording in index, disclaimer and howto
Date: Sat,  5 Dec 2026 16:18:59 -0300
Message-ID: <20261205191901.59602-2-you@example.com>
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

- disclaimer: "foi traduzida" -> "está sendo traduzida", since the
  translation is still incomplete.
- index: "As guias" -> "Os guias" (wrong gender).
- index, howto: replace em dashes with commas, and fix the commas
  around "e seus contribuidores" and "se puder".

Signed-off-by: Daniel Pereira <danielmaraboo@gmail.com>
---
Changes in v2:
- Rebase, no changes.

v1: https://lore.kernel.org/linux-doc/20261116115605.174735-2-danielmaraboo@gmail.com/
---
 Documentation/translations/pt_BR/disclaimer-pt_BR.rst | 2 +-
 Documentation/translations/pt_BR/index.rst            | 8 ++++----
 Documentation/translations/pt_BR/process/howto.rst    | 4 ++--
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/translations/pt_BR/disclaimer-pt_BR.rst b/Documentation/translations/pt_BR/disclaimer-pt_BR.rst
index 3cae22c13..33fbc6ca0 100644
--- a/Documentation/translations/pt_BR/disclaimer-pt_BR.rst
+++ b/Documentation/translations/pt_BR/disclaimer-pt_BR.rst
@@ -5,7 +5,7 @@
 Aviso sobre traduções para português
 ====================================
 
-Esta documentação foi traduzida para português brasileiro por voluntários.
+Esta documentação está sendo traduzida para português brasileiro por voluntários.
 Em caso de qualquer divergência entre esta tradução e o documento original
 em inglês, a versão em inglês (encontrada no diretório Documentation/)
 deve ser considerada a única fonte de verdade.
diff --git a/Documentation/translations/pt_BR/index.rst b/Documentation/translations/pt_BR/index.rst
index 23d27813d..c33a6f695 100644
--- a/Documentation/translations/pt_BR/index.rst
+++ b/Documentation/translations/pt_BR/index.rst
@@ -35,12 +35,12 @@ para quem prefere ler em sua língua nativa. No entanto, tenha em mente que a
 *única* documentação oficial é a em língua inglesa: :ref:`linux_doc`
 
 A propagação simultânea de uma alteração em :ref:`linux_doc` para todas as
-traduções é altamente improvável. Os mantenedores das traduções — e seus
-contribuidores — acompanham a evolução da documentação oficial e tentam manter
+traduções é altamente improvável. Os mantenedores das traduções e seus
+contribuidores acompanham a evolução da documentação oficial e tentam manter
 as respectivas traduções alinhadas na medida do possível. Por este motivo, não
 há garantia de que uma tradução esteja atualizada com a última modificação.
 Se o que você ler em uma tradução não corresponder ao que ler no código,
-informe o mantenedor da tradução e — se puder — verifique também a
+informe o mantenedor da tradução e, se puder, verifique também a
 documentação em inglês.
 
 Uma tradução não é um *fork* da documentação oficial; portanto, os usuários não
@@ -60,7 +60,7 @@ encontrar algumas diferenças de forma, mas que transmitem a mensagem original.
 Trabalhando com a comunidade de desenvolvimento
 ===============================================
 
-As guias fundamentais para a interação com a comunidade de desenvolvimento do
+Os guias fundamentais para a interação com a comunidade de desenvolvimento do
 kernel e sobre como ver seu trabalho integrado.
 
 .. toctree::
diff --git a/Documentation/translations/pt_BR/process/howto.rst b/Documentation/translations/pt_BR/process/howto.rst
index 518e62d37..6f0b3cd9d 100644
--- a/Documentation/translations/pt_BR/process/howto.rst
+++ b/Documentation/translations/pt_BR/process/howto.rst
@@ -316,8 +316,8 @@ a árvore -stable e como o processo de lançamento funciona.
 Árvores específicas de subsistemas
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
-Os mantenedores dos vários subsistemas do kernel — e também muitos
-desenvolvedores de subsistemas do kernel — expõem seu estado atual de
+Os mantenedores dos vários subsistemas do kernel, e também muitos
+desenvolvedores de subsistemas do kernel, expõem seu estado atual de
 desenvolvimento em repositórios de código-fonte. Dessa forma, outros
 podem ver o que está acontecendo nas diferentes áreas do kernel. Em
 áreas onde o desenvolvimento é rápido, um desenvolvedor pode ser
-- 
2.56.1

