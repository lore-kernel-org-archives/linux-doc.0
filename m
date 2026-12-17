Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477267;
	b=xARqfioZJwKLR0PSZ/5EHskKORiyQlIqvGBEkmfYGPKWcYo8yqMrtPYzmgVETOigsSpo
	 /qfGKj5Pp6Bw1C4ilUeMy9Ym3oJ4TBXB7ex845dwyE2KQuo83Fj/Aj2dvsXH3DmPT7dmp
	 L67GZIzxXTLknzGrSPA44Yx/tFfXx3Z8uBYwRAgFoB9EdE/ELr43zZrD748eZ/kY9vij/
	 5MPHh0bXFUzbWguopIWaGXa4//WBOzpBs0lPWE2yMrpbJsBzDi7PfRi4fXB3MbNqhqbu3
	 OKmZ3aFxYIW44izg4ZYKamBRViDcCI/VfJtzRHKdOxGvOQrWk5qIGoTlvw46xmNmfSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
	b=pY3xIbLIMGMv7hKoZPrsISPdjdDYDdVWHjB2bg57Tot05mVGsJRIocnSDRPo6yLl+Cw4
	 l8vPn4dmZ+xNg5TanZ0TyQWD0HaQcCQoM6xWRV2gZThZT9Q88yYjWXaWJodPxZYhwF42J
	 q/ixjX3nm6pw5DsbiRU1wjik0TQ/wq30rR8ghqQMI9RARwRZWYZCVoHG6N3uTL+U3px82
	 3/KGV6WA1U2igWhtIvpicM9JFIm+jSnpKhh/8hyswe18ilzEcTVIHxcYPtg1zCvNrV12a
	 G1r2mRbjOyblyrknzXAa1sP6/3Yt/V+fnuHM4WG77Esrtvin7u9U0LTAvMTPdxyoOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjY3CHle;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362FB606A336
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 03:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjY3CHle
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2dca7d39so387583eec.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 19:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477266; x=1798082066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=wjY3CHlexOcojoBvxks+St+rtyv0isS48zipLfQghbJYB6GDZhD2IfmlTdesUHqjMM
         kNMhTOlOpuZ2eWJ5H5iJ3Uk5Sb/t2/iL+yr7oFjA4pitSRMCUKZINAF4kVKKRA+bX/Xv
         Hwzvqc9JO7klZ9s5+ZjljuzejQ+Hcl/e7/HyYeSSX1X/Q9G3tALGQSCK7XuD6yYARBDd
         DRNCXmYgxclGl2sSZ5WnJ7zXmjorwr5oH+sphltFn7QcHf9PJP1rfvKUU3YYdNKLxBwW
         ituE/4af7ZCRRD128klH/9vNw3PCw/2bue0w56JwDnhVVnRjyDyXnI0LI4CrQ5uerpYH
         /hcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477266; x=1798082066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zWx3zObHMeLZmtmGCQMcr80XPU4SEzcp+NFydDClkG0=;
        b=Q9D7RKiLy9RgRJ+2xUqvNxoM4a87o6v7MrBmaURKCkcwdFaDCYNnFd1+XGFy/fC6oz
         wLRHEcnOnBfqzCLiMJfsZd4Dyn3GYvS0u54Xnbs8LKTHCoBDQO9xpVFFHp2nNYVsJMy/
         VTHu170MggzKnYVkexC2nvd15roDYaiaeUR/pfWvVFTJh0L89srROKG/MJbahRXqeHwB
         R7XtdQVQYTQfzmf1ZLb1VauJOapjt3ySYiFSCXo/Q4l0spQHs5x8wqNcE1+FiLL/tRci
         iqWdUDPS1xjOEQ9P2EhpSrrk2Mf+VKuJyOQSdtuctGJvxXlnDmPTcdw6Gpda4M+BlScd
         ve6A==
X-Forwarded-Encrypted: i=1; AL+hErGa/6pf7qK61fm3oF/FIn4CgYr/Lnnvwiam8382RZF5HZ+B77yIdwgVDu/1ovrwwJcMc8V11ArO9UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNoxjtFHUjJc65l569EHgAx6IRwTzoA5A9gDN4cJwDhvNyTLui
	LkIzTpKzts+Z556Aufmc12qzDf+vi0VGvuUocsEXsOTbVrpTs0PICmR5
X-Gm-Gg: AZFdTZc8ge7tXDgaZhGC+NcHGlrJtF6vuS++S7HRqWeWeU3jU4KjfKevHxJor549ns2
	hSYuyyfhVM9fBmNN14eyg61sNihXj0E3G9sjPU8+ub9EIJLHzREN6r+p54uq6NZ1V0PTAeQqeQ2
	uD7joTbQ8DqRF04yCSHu5Vs66WBDkLN8M4DlJgKd8TGGJsZf/XYI7uepuBogSy42Ypstl1cX4Cu
	0X7nzTmQ6PulbSUze4pG0HtEvkbpcgEUUG9VeVRyemPQseEBcsYKvY9pmQr/vt8JNE4ruZThmFJ
	6TEKtsvYhepZwPQGIOeM8E08dPuLEcmomzrwdUIy05TR5xf0U60BTv/U0G4EYnbzQJCOMJvkM9p
	k3JPTAgRZFLFufMiyhOqzWwEUEV1auTEIt24UcjbHkL8S1ckEDAR1Uvw2KcU0Q/yEGDuHYO9AWx
	Yca2CiRr1zbua53jvYRCoV3/WucFwfTSRDe5WqS8LLWRywpa09IUbSaDpZfg2gIV4L+s1fljdaq
	cdcQz4EJgvAFxnxuEG3eRbBaMHFcyql1nFB0IKyf3B+50W0/ywFm3+i3dPF+EQsSyUzAUtQJLtf
	mSB63VIiQSfa2QWWUAToJPBXoIb/06+XPb5qGyUxv0VzzP+BD/rLPjsdAUdg9ogJGFUg6sb8
X-Received: by 2002:a05:7301:5803:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38a725c32ebmr473089eec.15.1797477266241;
        Wed, 16 Dec 2026 19:14:26 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm4350378eec.23.2026.12.16.19.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:14:26 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH 3/3] docs: translations: pt_BR: fix missing negations in backporting.rst
Date: Thu, 17 Dec 2026 00:14:05 -0300
Message-ID: <20261217031405.39730-4-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217031405.39730-1-lucasadramalho@gmail.com>
References: <20261217031405.39730-1-lucasadramalho@gmail.com>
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

