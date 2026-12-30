Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669857;
	b=rZyxC4SncV5bDDlUXi8BA3VN+89IT5gcuRYXy6KT/PbUlusI+z+LYB5ex2ySPlVFaex4
	 Y12XfFK3L3qtG6WrnTgQCrNlTifDg5tNsRsAGQYutCpdZDbt3UZvFWR9QQZxKoDLRt9P+
	 4ZPTUnpy/aenQokIdz/Nr6QO2bNsh0WdBFK+125PeXZgQoflyZd7gaFyWW8MZ/6jKyLYo
	 3vukTApQft2Kli0AxTqiiGkcTKr0IFjcjPCgzF248UHXlNRVGzLoHc1RbRf7oGr2Z/+yL
	 83J+EjX1GgFgpa5MutY9IKMZ4jO4rzx5wZkP9HJoFJKnRkBbwzKYmxHpNAthOSyxHOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
	b=y3H/M17ugQ0EYqVnzbaA+4prTHIORxyp8TkE2jWBtugvwBYQOgkBYVePsYWWB/0SdfXL
	 x87aAvKUbTuh/nP1TqNmNT7QmE3TnhZq+tvxYbGwPZ7hFISdYx61sVyA9e56bw6txdvsE
	 VRNJ8Q3X9LtrnqHzEdlQQPxa1vrU/XvnJB6JsPUGJ8uUdSpJ5tUvMXR5EiHZu0SsFEu0D
	 BeppKKxqI8KDaNLxHsVMldcfBBvxImghkosatngLBXE3/5n+jpRPID7aSS40oMTbpPMEb
	 OMtQtaMr8Ihr4iEfiNC9UQ0Fi+x2lCu++ULfO8euOapf++1fs++wRwwvfhnufqmJVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pVRTGrG8;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A0606A68D
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806A0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pVRTGrG8
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so49506855e9.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669855; x=1799274655; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
        b=pVRTGrG8fUvEGA/GGx6aTngG+EB1cCEX63QdPF1R/ANXnOxu+Fc3VG5PZvjbO8rOLN
         CVIhDK2Y89PUxiJxfSEHQVdeD/KcCv9wl6Bhwxqfk8T4dR2BXLLyaG2zhj5HQRvBzHlt
         pmbDI5tKzJ7/E6jDeFGEIDHrNHgqhSVjpGqrlaLW14R45giuC55eZQkefclsmcfbrBib
         vA/M4fKiaGv4ktL5zI1jgNe1L3aAvoa/secLpW04decA1xauf4LBqzpzoaX9JWf2tGW2
         2MFT5VYVZ37DJ09fBnWJD2b0YE+gUmmmUmgoZiMSZgFx3EEVBQ5+PXgL4xvhB6Zlk8Vr
         hMMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669855; x=1799274655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
        b=c1fv5JZU12ZkmAU3ABRKCUHQwlnLtFA5khuwfEyd0Bl49Op9+XxKhteHOnTIHKWt9o
         ttRtn3G8+/AwoFZPD19OWlbWCC3o+lS1ueKb0LG56D07pxGNdN7feusUqHCUHHYDB3zC
         J4vITCCBON5fM2HzACw0zijZWBkNlf7VbH6yvD0uik6+uSojzv5KcSjRJPPX/swP+wcA
         SHY5oCYprgBZ65+Xyse+t0FKxYuqGVuJAoMw+gukQs+glhfGp9izPxCilda+qCpHqczE
         xgH7V9Rvt6xBfo8c95yN+pHZ1K7skg6mC8jD5EMnyjPMpGAhnty1uT6oQhHuBHAacVGC
         b0MA==
X-Forwarded-Encrypted: i=1; AL+hErGnDRfEWkeDTKgUh/oxFij2WINRIrtDO6z1vnZDXIAu0kogOzrh0el3vImP0hVwA5cCBGeiTaVjh2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7veth6RWbEJEbpF2uPz2qJDr3pUyL1saZpouqMRS++NA3Ge3P
	+F1KDHKZN09vZPVdgpJGOMipHcOpRcrJQMxCq0kPNuPxSj7KSPKzVHJhAuruVxqT9rI=
X-Gm-Gg: AZFdTZdxCiWr+VCC1g/nBvLfs8VaYOrnknMNeR7m88FwZZ+7ZivZp9TxKW7mBLUCB90
	hu+RM7eKsNenic/VKnZrQcjsg+BQXJcsK3TbQCOgbbreIVsNH6c9+KQLI8WALrsV0xxbJ4Febd+
	GW7A2cWnkSvfPquci4v/30coFfhH/J9+lTCTm2jEuHsjlk8pHkz7+mXbkhsZoMxtf68hI9/JCfe
	upeRPJLemD7ouf5CdpOso08rsyLqkBu86iyGmdezuHPErhz0Rb9JLhftqFs8K/8ukqC66QKp/l3
	FVbqp+koG7RS9l6EcquGxLhq6DYIv/+LjjQnRXiPissAyww2byiSB3z/1LRKve6sMmuAozQPQUD
	nwZbGXPiq2BzBpo34fPxwLMyhsgj7JSi7kDsTRt7BOjbaJ+WGbBwX396M67Bvzmj0EaSzRoFlJ5
	dc6G+nOTjSKGrVQct3S4NUpohPdxDeoFS60i1qiY8WpQ/hkLGwNLW6GjITWdwHTM0VgN4eeJIZa
	h+ri3aszRoM+DroNpplQiN4MRI/nl0CwVT9ofjFyURKETxckqwKNM1vNGhZW3wxbMEbDYQwtrbG
	TR0kkE0W2epvGGLvgVAd1+vXm1lr3vL/yVqhoIluk8REFLDGH1gHGynxF2fxrlOqu0+4ZsoCjll
	p/T5tzZFiDSJSrAw=
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr305706925e9.26.1798669854949;
        Wed, 30 Dec 2026 14:30:54 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm735553525e9.7.2026.12.30.14.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:53 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:36 +0100
Subject: [PATCH v2 01/15] clk: unlink the registered clk from the consumers
 in clk_unregister()
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-1-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1293; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=fK0N6Ds4EqHERrrW/D883ORZ/CcQKKYJ38OZw4RSvqY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ1SZv3KnZ0i1UmVfROOH6mgUv3km9r9r0+tXc34
 9K86991lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLPzBn+ad3K/N2w9KDf2bei
 bAweb6wXnz++9C6T2x+BnDfnw1z0ihgZGk7IvOlpWdn03u4bj5Dk7VS3fZI59Z9zLmxcoBw7I/M
 KBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The core keeps a list of the consumers of each clock, to combine their rate
ranges. The clk created by clk_register() is also in this list.

clk_unregister() frees this clk without removing it from the list. This is
harmless if the clock has no other consumer, since the list goes away too.
Otherwise, the list remains until the last clk_put(), and the next access
to it is a use-after-free. KASAN reports it in __clk_put() and
clk_set_rate_range().

Remove the clk from the list before it is freed.

Fixes: 8247470772be ("clk: Fix memory leak in clk_unregister()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278501@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..9ed58c088d02 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4698,6 +4698,8 @@ void clk_unregister(struct clk *clk)
 	if (clk->core->protect_count)
 		pr_warn("%s: unregistering protected clock: %s\n",
 					__func__, clk->core->name);
+
+	clk_core_unlink_consumer(clk);
 	clk_prepare_unlock();
 
 	kref_put(&clk->core->ref, __clk_release);

-- 
2.53.0

