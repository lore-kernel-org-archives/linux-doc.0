Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620733;
	b=1/V02BIVUmKmrYD33SOq6ifWQ4v39ZLUQQgMT+XnP3qI5gfJTcnWC7QVw0iKJgGvidyY
	 0V39xUMHjEljEU+K6sVehvV4S+H5mHDm+pA8lIuvxtNVf+fuBK98RZRHqlJf68bbXSiXh
	 Wq7fcwpp5t6pkE/7nOhbaQLwAm076dkjYZdhoFxwMG7XPzjbdAb4CsAZaPuBhLfJ9UdIV
	 cUvJF7GqjETA1LtYmHFPP20zM/HMy9U/+TcZm+llhLD6U4lLBxtxa7IRWCbUwCbJC5JI0
	 Vd/TyLDiyMYIvYlPIF6gJLgE8/bjP1ubFZo9rC4g3x+enO0LT9fN7nH0aq+AkX7Ku1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
	b=iroZaLci8/N7jIUYP7uPYP1978SVN/WMiNNHrztm9KKVlCLwzF0cswFBO2abnp4WazKc
	 YvdtJq7RbfxSoBqIoYZchJTuYvBY2LrWIGisLKsxaVys9EapPFGmSdAjUKEx8Qdka525A
	 oqufv+ulcYGZAcSplm8/MLiMReFS57cN/91UgkZOH9EmyYm6MyyF4/GxFFa93p3PahQFA
	 P5jQYWThQGJazWQRpJuesUOT6Eq/gNko8gTXKO64Ej07johRqItkyu0tp2ukHllMBM53y
	 mqNgY+JF4YxgBcVuNHzKH1XY0lAAksmMa87EPe40zzMA/0yCFGhJjeSR0FRv5AEcJ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lJRzT7EW;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B102606A6BB
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B102606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lJRzT7EW
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso344974f8f.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620732; x=1798225532; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=lJRzT7EWDVV/Jr/1DHci1GxQZVNVI5kz8i8jcYrvlGNrsEq3Yuw8q0pmyXx0G7lgfc
         2EimhyrtO84yAMsr7iLebv5F0988zF9LK82lCyt+iJIRQwYQO96sQ3IdjHcPl5po+Gt3
         KngnE+Wp74KIc+fvIL/zGrbCAwSLPOC1G8pW4ba0xcvY4U9bDHkGvlDXfxUGXKTHtl38
         A0EZZQcsFcEvNqnb9iueN23y56qiq/IgLw1WiG9K9DsmIT+dgw97TKwtMwEDN11kG8pT
         L6mfayR4n6GI6QYLmylzmGne5hQddy2SO98Lf0v3yDErkB9c6BYr6evdel69NM6qjqm2
         oz/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620732; x=1798225532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=GHiSCE8yWIUn+QpLj13Y1/O74MaJmjsXKg6aIHy8lziNzguKHEHiY5e8+saPiypaCM
         Ma7fXVa0cOoq8CuYbXn8pWQMeRXEuxFn4pM6NI+SQkvFNFOWLnODsegKb00sk4jEiS1A
         sMtMe2PjzHDBSHxzChLOFOxKPR4e/1o5diCJE3zV7THppFFsq0kNoRGKKGPR8wsViFew
         YFC/GZac6lhcgW8/LR8QXqCqWP68f73QznlGJs7QLPT7wRSINJ7v3Tl85EBib48cSqhg
         FS1/j2hjQ/b025DubiwX6c2jMkitK+pdshc9PXWhJIWdgogaSjU6fpNykJOearsNCmLg
         zjDQ==
X-Forwarded-Encrypted: i=1; AL+hErGYfPr1/8U8z0ZwBomacFnsK6Nr7NC05xljkfwkYCFX3Bb4F72NsYPHWufZsMT3ACahMXguG0fNEYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhQdWhDbsFBFfPexY/IVEqOsmrcbpEcgd9LOufsNhuQiXyv+j8
	qF+lXjLjZaFQzqfQ3dw5OUz42CJvLICFPlLbhSqa8UVQvkeidUH6gL3yDeJxMuOKYS8=
X-Gm-Gg: AZFdTZcKcMxpHoeMjz8gJ2/9NLIVC6YeM9aJGBeOLsqNAvsWl2iryjXDCzRlL8xkHao
	S55SI9I7d/IHbnkQS9FrjIJaGHMtMqIbRGxBLfB2C9G6z6SkWPnAGLsmCn/86wyBcP9ycPDhrjU
	KGatoQuvAejWG8erAI0LoM8GwhdSuyT/go64TIpK4oYTzXhkhp8/BAA3unf/ZacCUOCiKJsJYvR
	DBKCZIsmqITXawiwOt5UUUoVTCEdHA+3U8Vk7HHWfr8zX1ERj99q0HmX7Nih1yPgA2zZRbTZwel
	cBwkKDGiqaAXEl2rMiu/wNtOjbyx4G15kyEKwuNIPUqyNBMCmpEZWZXxTNdwiz8rLo1Va2ALS+o
	ybaCFaxCB6nNOv6EVYZqU7tmcRxhnM7MIm3Ht5AGDnRBDiH5003QHoYgnKMl/ItBxykAQeZKrtt
	mFVumAPcZQOJqQCBwIQXzVGDgkVLKZsTIpjIyXITdvCPPsjMh8ttYcAs3KzgzgWqVdkyrPsRoG8
	FI3vXzm/A1v0VOLbCvxrpozVqY3GzPee6p3Psb047IfffAUy5ZXmtVHlZBY+35KnAb8wm6IwdxG
	u/dUrYazxmaPOVc+xWuIiIu4wytgjEZ6dv7B3Dw0ASAPi52pwE+aYllSSS2uAC5Wy6JbeSnGJwQ
	vGWPw9NNWo9WAttk=
X-Received: by 2002:a05:6000:4545:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4ec1df53f8fmr8627355f8f.20.1797620731845;
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm23469479f8f.39.2026.12.18.11.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:15 +0100
Subject: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2326; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=yBVJujqMS0npfA6ycbE4Jyb9JSZLdp4C16ddfSKQdgI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza9Xir1ffqlytszZnqaLy8tPlBpIBdeEqi1dnPv75
 Ptk7aptHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIgQcjw5IsvUpJ+YlWhusL
 bHW+MZ+oDqqWKDMvu9NpzcS0yLPWiuG/O0NZRPHCJs3Pn9gT2KflLN+Sk/akKOzIinnBzDo7vr3
 gAwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index e33f99c29f9b..e21057e036d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4094,6 +4094,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);

-- 
2.53.0

