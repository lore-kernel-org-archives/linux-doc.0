Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893146;
	b=3LT8uwXlWdb55i10Ol2cXBq0P5DU0ORPc8t7pcCC5+xV4RZuNKh11HLvum7i9R9Rz0Ja
	 zIoX4EIZg4KPz2WUaq9YkeCnZNflduStL3RRHt9xRBRnmMZpDpatpCBfIzCQj/mxLTY2g
	 TclYGWyK8CbgPgWKsl6JnblGjrZdAqx2NHZHxdpDnSoRJUJHyu4qwDWjhIbXKut6F9MTx
	 xSrr0LSq0LjVsERwLc4mqmrOOAlU60suhxJ5KpjeIH5NRLhmCnh3wTNFN6VlMiFB0DHLw
	 9mEWZsXm6BVp+Ry/gSS20LvJBUkEHjae7xtYL8x0rf5sA75myJsA7LkRhNzFOSwP4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
	b=gar0Jed7rSQAagYNSmEtODk8n1Zblh0JHO+iKoo4D53EfUYHHdgC+//b+RzkPhVtdFWp
	 QaDys5de/tnX+t9zg6AVcMRSEfNI17/Xeh3y3Rovd3onnpJYBViUrOZEpbfksw6Yu4UCA
	 /3tnXRsraT0/pcGP1R5Oc9DLrrqItZ4MGSOvQtdbjfDnex0rJt/TMpXmbtsddk/TAGwgp
	 15aO/OlERyyVcUuErl64TjFHRWN5hVBiyGcBkWXe4siMMcIH96OR2LidMs8mXqB/w7NP6
	 Z5N3z4z0Q1CF6RNXtCZRcitgicz6PEXNot4l90KrP7McVRLLXTQtGlVrWQeuUnZYeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BgwOm/ak";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A420606A680
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 22:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A420606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgwOm/ak
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab5b0184aso583649eec.0
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 14:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893146; x=1798497946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=BgwOm/akYx7/NhcXQHJNg7DaG4/4q0dxI11e7xw9cTx2x7hXOLVNDjDUFBirPIh5NK
         fEvtQntYeGbmIxlhFXCTK0mudfaz3M3exchRGN53wrR95cWuUGkqKB+UjlgcpAFU4QiC
         If5VKpFU8RbNTzuF7HJL/wujoZP6ByQndDAsePJ1SD/SzI2VpK/WkKgY7jB1aPSddo16
         HtME9GvrBX/i/vutTh4d0WBLoXPeM3oLjyv7YJq3AKCJaOgq3hD0d3yYVWv4UBahGZo6
         lNk2wT/niRHlnUGDzY1MYLpXRrn7alNT7No6nZuxua7x2w+fUsnE7CnIc14qsB24DFK9
         nyWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893146; x=1798497946;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=gBNgSwGi2R794QGtL46Zm0wSMNVcjbYexPaxdC8yI9f9Y+LdP82W3ocRpkJrmQfXRF
         +SJ0tATJqkuv2uRhPYWBvYDQGDKQcb9IxFCzBsHXT4pwFo2p/xBXMtBZjcvIqROr47tW
         NNAxRAlnRKs0nOnPjTQQS/+6IuyuDdAEHVgjdJ2rmi5GBxPY92H+gWRqfM4gfEY7ZmEk
         t4SpHhRqzgPLL+ENzK/pbGxJlEZoMa3xQu7Ky8CRz43x+HtbP4fxpFmaZ1rGNvZyshiH
         oF6dC++Mkff51nAwDT7DrcPc9Gx3KUIXwsYhH2FEu333zl9S4xphAEKp9Dba/e9niGxn
         dmpQ==
X-Forwarded-Encrypted: i=1; AL+hErHzd7Li11B+1Gd4AmqOeRkFxDpCzqpbsodj0mwAApyATUZ/altB5EUhQnyRlH3Ip/FqjpdQjf61adY=@vger.kernel.org
X-Gm-Message-State: AB4q+uERmdXvg+z6BtoTTmyb2URfTrHLLqt4MZkpykMhaYA5zPtqEiDE
	eXjlqufMnkj4j27gFHmbn/cUdjZHB8g7qS1SPz8hgcvUYzOeh63Ohuow
X-Gm-Gg: AZFdTZeiiBo7GzptFaPXV1a9Dsq+yNpL7ixo3wTJtqAbSZmCUyQYiLHUrtIs32D66uK
	Vd3Dwu/iNkvQuyyxvxoWF/Xo0rdFKx1cscUEL1fk+jbgg6l5Roah7BQAvZoBatW1UCTPQgii0kG
	TrltHkiBifcdz9x8ou3bVAE1HbPXghLgcPTANd32fOVFvwp9NYWkQI2PvEQjOu3XD3IS7A0eCAZ
	C0qzkR79F1xQOdCGBeNz5xflHPItc9f75xATfGPNtUOCoVukxpf6hNpjSTFLp1HnUCe8c3WAgad
	f7T9E/PVwtk0hrFJERKy5TrSTo5LI1CsMzRQp20ALtlXsRCJrAYcL7cK57y4hiypblwygReBR6f
	bpLNQ4p1/X0vb0EoIqqskMznvzfAWRDC0UPktxYtlnndCZ/OAMa6dAHDnJx/TmuT4z4gdB95Lt/
	QjCKF5nD8vnqh2Vhf/11TAr6epYWJ6RQVeZJgr+s8hYiAkgqQIFk9BotmFiq0wMYdJeM85tzIJN
	1OneIyJV4hHQV4ZbN1OUmyPdEQvoD6rKjOhv4zN1usacdn9vnpOWnScIw2YCPdmyyWa6SjhfzTS
	Kn0CBhDl9IzwOxFhfbbNKEd+PVzpFROImuinNwSOfCLvGlAgF8151V3G1wviDAANts/fAbrf
X-Received: by 2002:a05:7300:a14b:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38b27839a19mr11918eec.31.1797893145640;
        Mon, 21 Dec 2026 14:45:45 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29789595eec.12.2026.12.21.14.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:45:45 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: danielmaraboo@gmail.com,
	corbet@lwn.net
Cc: rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH v2 3/3] docs: translations: pt_BR: fix missing negations in backporting.rst
Date: Mon, 21 Dec 2026 19:45:21 -0300
Message-ID: <82cd1949fdfef536d8b0ad7d5f8c5f9d681611a9.1797880598.git.lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797880598.git.lucasadramalho@gmail.com>
References: <cover.1797880598.git.lucasadramalho@gmail.com>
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

Replace "sequer" with "nem sequer" in two passages to preserve
the negative meaning of the original English text.

Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
---
 .../translations/pt_BR/process/backporting.rst         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/translations/pt_BR/process/backporting.rst b/Documentation/translations/pt_BR/process/backporting.rst
index ce39b4c89..4c627f6eb 100644
--- a/Documentation/translations/pt_BR/process/backporting.rst
+++ b/Documentation/translations/pt_BR/process/backporting.rst
@@ -229,10 +229,10 @@ código que o patch para o qual você está fazendo o backport, mas não altera
 semântica do código de nenhuma forma relevante. Por exemplo, um patch de limpeza
 de espaços em branco é completamente incidental -- da mesma forma, um patch que
 simplesmente renomeia uma função ou uma variável também seria incidental. Por
-outro lado, se a função que está sendo alterada sequer existe na sua ramificação
-atual, então isso não seria nada incidental e você precisa considerar com
-cuidado se o patch que adiciona a função deve ser aplicado via cherry-pick
-primeiro.
+outro lado, se a função que está sendo alterada nem sequer existe na sua
+ramificação atual, então isso não seria nada incidental e você precisa
+considerar com cuidado se o patch que adiciona a função deve ser aplicado
+via cherry-pick primeiro.
 
 Se você descobrir que há um patch pré-requisito necessário, então você precisa
 parar e fazer o cherry-pick dele em vez disso. Se você já resolveu alguns
@@ -377,7 +377,7 @@ Lidando com arquivos renomeados
 
 Uma das coisas mais irritantes que podem acontecer ao fazer o backport de um
 patch é descobrir que um dos arquivos modificados foi renomeado, pois isso
-geralmente significa que o git sequer colocará marcadores de conflito, mas
+geralmente significa que o Git nem sequer colocará marcadores de conflito, mas
 apenas lavará as mãos e dirá (parafraseando): "Caminho não mesclado! Faça você o
 trabalho..."
 
-- 
2.47.3

