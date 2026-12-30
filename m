Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669882;
	b=wPPxIlf5F/X0xegrrI9RMoI2Fq93TinGKtK+OS2Abzwo2uTyQCIH2Zkxh567z5yIRA2s
	 aodVQpt7VSXtY7tWrNbfYNd/kfk71TQGkZMt6EcrcwVgrzDXc9DH/xz2Z1Bn027/dnYgd
	 7L0cnCU1XG3wIsoIbCGr+x0x5qVlG+2FjpKtY/4P982CJ6LkyJLMPB3d8LqKy4kxWrObU
	 99pLKp758kDq03ZGCcmL5RxTsywYdL/24tPjla8jx5aj3vchSnblA56Xpl21XkP5Uo3W+
	 oO0BJv1drIPSwUZzIB7NSw1tENsGRYE6p6Di+qu9HMoVgWXRqhX72hEDS7540rWICqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
	b=pXuaRAN0/pAB0eCu7acydAQyZ0D5CSd9sR55HKWUpbVMHm8KypuBCH9GMdk6y27cCUXC
	 VVfoEjIxAQeo46+oaO5XyAnpEoZ+siBoKVGSNWe3KclNS/N4juOp6Nm0rhZ+DrTCHN0C1
	 pVdhNntgrDOV2UnC3VglonSpJE//AbDy7nWGbACvKzInXMvrpLD1yaQ8Odaw55oZKsJrS
	 njmZmoKTnJcjfWiLZiRBHf7iKPE/5/zdUVnIF8bmrX0YJJrgjhytPMHigppHazo4JpxWP
	 Pcfe45hd6JM4SQ8704dbQGJHFZqrFZVCscx2aTO1ibSfuQCHBq2U6BbMf04PS+i16OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Lk2Tb39C;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88DC60A5BC3
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C88DC60A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Lk2Tb39C
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1540b4945so2693442f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669880; x=1799274680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=Lk2Tb39C5ouVuiWoTeeJtEXxlb8li0RgcgyaBQTisxj2ybMfNzzIMKc4DQO+JKkilo
         VSQyPU+tB5Vas7e6kiRQ6qIbzXiv3wnX8M7orTdOUvSSCmwiR527sEuagHfxquIuu/7w
         6i+emRy3aTjWYhq70hWi+ql1jneA6db9Bm3KA9OvL6+OrxBv3t1WYmjEyph6GZVGiGaT
         g2kJSw8r+cr887HIv3MMA2EdQdK3RvNIfGqiptMg4FNWu6BAkTV+gozOVNfq0M7F7ghR
         NS6QLlnja4yeNRvhnvpkOB0zY4xQus/a8gOk1waDcNbyMt+bl0oqWKt3qhFVOxjYtyu+
         m2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669880; x=1799274680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=nzkZRWxIGB8fplLuX/W3+cWDmUuEJt6dUWuBJJ5dSTjabujmU26K+MhrjmZqoxkpKM
         iSHEBg6JtGGoKy6ksgjQnQrbKMXjWpzYRyJ3qULOs8yu9iSAsAZ+QpKu6Qw7Xs2Cz0K0
         0bHr74SkcVOh3f6irL1EOHX2Ilb5b9kwr6hAtvK1NpvWkMlakuBfLxflpbfOeI/GOQzT
         q5djznQs7zLXn0THrK7tX04oxhG1YUgrgFiEZ73yVYKFC6oraDhNh+YDT5OcJPHqoKxm
         MwLnmKdF+uJhiexClvJxL50IFPy3i8MdtYfs5UKadMpxBGCSETttYzHGd9t3ybVdZDJW
         7CyQ==
X-Forwarded-Encrypted: i=1; AL+hErGXZ0XuMZLCO+3PwTrzhRfXILYoJC82w+NFoxVIEnEWAdFBKX41fW32L7xsDgVjGFHfjd+L/QJEm9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFae05TCCtzXmG4JcpIfj/gHVPN5kvaFGl1Ab08fdV1oVQLHQ/m
	T/vFy1CkOCDnbI7Bwo/RvG2BjDOMO0frLcRNLJXoKzsE57EofVsSNnpPSKZcxzWyaJk=
X-Gm-Gg: AZFdTZe6DfJLwIgN52KnHHuFwQxQd3Y+MqZfDojLodcLvFbiHpz3z4H+8OQ4fYkDX/r
	HbkwkXQkNN9m1rZW8oGMH1jfzVMzPrVTL38BDi+FiMGKfvxVjXssaSycfytJIKUK4nkg6W9PIZv
	Z1OCBGXWoSCUNkd2y2lEKitMqgEAQRmeUfcmpH/gFIEkhue7g63rfayMJ2CKHMNlFnbCji7LjpU
	e7Jp26EvuApjd5+YRtbGWjZ19mJqGLPCQGs3jPtM/kSsWgkf8kAKy/ioR1b04XYR5nL3M15zS5N
	XxODi6MY178jfGbU8/kxRuEgI7jC3AacqAWnBG+jIT5AzaBrgkLHwhsQV6FnJ0psBXOJlR9zGDK
	auF9N8MDuXE8ABkMMEva0fWGpZ8iSmIV/F8O2M5vYDpmIWc+K1oQMEZKNQ4RnCS9Dif1yWpVRE1
	RDsqnXIJc71yFlvHmyAuPqAc7PCBhKJgNQdTqeoStUyFW7cMl8UUmwFoDatiGwVZM+Gb2zQR50g
	KVJqeZpgt9OOrC15aBO0TcO1niSz+bFRrN4LcR6qQJHL170e4LOxPODKV1EHVF2OljSbN5eD3F5
	g+QescIt+fqOWoDi+bhx1MGv9XuJ1qCVCnI3hzIGAiZvGNNdXX+ImomVnq8CiWoUCdis/Q==
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr46356051f8f.32.1798669880316;
        Wed, 30 Dec 2026 14:31:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm56762549f8f.48.2026.12.30.14.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:50 +0100
Subject: [PATCH v2 15/15] clk: warn when a child keeps its unregistered
 parent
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-15-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1033; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=UspSywDX+cfRLGEQlM+eNjln4odrP6oXjcoImTUDV5E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVITt8erqScvjN0o/40jc/mPJ/+3HAuKNMps/Paln
 +XQ26w3HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImD4jw0U14c+X6sKe9sVy
 F911ehO0IOXntYIgyzkHJZkPnRDT28PIMKVpy+2JiVHPNdcdkpz0je+x2FINq75u6wMn3N6bmy9
 4wwcA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_unregister() moves the children of the clock to the orphan list with
clk_core_set_parent_nolock(). This can fail, for example when the child is
protected, and the error is ignored. The child then keeps a pointer to a
parent that is about to be freed.

Give a warning when this happens.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 032de2731408..c5e4be1f8910 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4780,7 +4780,9 @@ void clk_unregister(struct clk *clk)
 		/* Reparent all children to the orphan list. */
 		hlist_for_each_entry_safe(child, t, &clk->core->children,
 					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
+			if (clk_core_set_parent_nolock(child, NULL))
+				pr_warn("%s: %s still has %s as parent\n",
+					__func__, child->name, clk->core->name);
 	}
 
 	clk_core_evict_parent_cache(clk->core);

-- 
2.53.0

