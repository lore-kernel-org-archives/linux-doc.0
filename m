Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260983;
	b=A+GtnOu7Bu9J59E6dKxCFLhCAUIuztxlVdEa88x80Mt771O8DvVfsxLWooFUvXD5bUeb
	 JWXzDr05O9Smu8jY+euVNVziXrgLQ8YvcZJe5AFef8eGvRC1DRXKavFaZdBrYWazMwXZo
	 GDxrYXb/uinhlZ/lEhm9XNMQ9+1hzjIep5gh/TNndie2Yt6qgjmps9SmcLklR/oVJbkvV
	 r8YZs2Rj78Z2fN5yY5jKQrxGXx/dO9XTBp6dBI+4j//8DMBHSgQKQNMCm+oIMcfHtJDs0
	 PbmIkmrXw+MOv4f4Ji5i4nn4Jkd98lB3fmec/NAS6SQ57ge9VTgEcRudqBlhEm/rdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
	b=TRA3gzcq1Ne2JX1piAWU9YuThGMiTKob24uUTbA+wP+MvYK0DV/wY1KS5UGVb/7dgvxT
	 Ld5VrROT147lbBDxBFcbFTx6IiPlEbYWrip6W6ThQ/Me2OUAsQp/WacLWs2XYXXUckdXc
	 jx8bSBxRXhkUXlj1GpqdBJtPXPkDHbNsf+XDZ99i4CdzofQ7NcEyhjBS2RyjaS4PVAwLM
	 yae5snhg9nDi0Mzth+6qNXqvPPuHuoDYLOpfU1KooDrSrJ8Cr/Es6ffgG2FFGU4zLYsVh
	 epAdqc0CIcgHdP/2JW3lw9HBq3dstsoCkK8dvXNAJicGe2B7RN1SKIdKwreTght/Nww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2dCWcY1z;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB728606A32C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB728606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2dCWcY1z
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so2153624f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260981; x=1797865781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
        b=2dCWcY1z4HrVQFlNspyvnskEbzNpJG7Ib2MWxSUt2FFtQZf1TwBj2Z/0+nKvW7c9BE
         OUzxAvd+Dxws4Ew4QdNdAuGXnnNxj/IIgrwKTPnIXNLWlLvLaKpL4zgIqVnizB415PXp
         sT14J9u1L/MZhhT1VTPJ0p5DHjpfngtPzAC9DAZROvUSxE9ycI8zezL/TnT4kHGjoYTy
         8ur03R5R1vj3wGjxZJOvvhtS8N4GRGK6B7DhIX0NsKOaGkDTEwpY3g52rrUQ4sXcrhYl
         yGelfexc0Vsnc0oabubISZs9SWCD+VS5Gx6dSlphFv8vSQu7btH41LzIfvFFJrktBBzY
         1azw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260981; x=1797865781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rquW4Y1Dab15BXvaXKViODbJNYEZ5JYj2kwpqWrNMU4=;
        b=qngrqzFeruymwdMejDO0e5BF2cuHHeTZJKvI22s7WkSBMhkDKjUnL/UlfKotG/gUo/
         NgKC+EKPVwY8j5yDrfnVziHLBHS3KrZI/QvSEyksCg5Iy/Smt2lwZ6WLM0xTd6ZAAZuh
         o5dRZeFqQF5WIzw24EVbrRKX8OaJwlWebAOX2SMa2WkFP8/gMKdjXWCszy1VskLI/5GU
         4gJRIhJ/BaVz08F//Mv8vHxqJZAx5s5pH1+35UKwKAqeFsdySXsDAr2Q/4kmSECO3K+Q
         dbkWSDPp5+yuTfypuqSzqNwesWGAkYPRiMQe2138wBwmMw4hFUAwEvbpZP1q5yBa2alG
         0dlQ==
X-Forwarded-Encrypted: i=1; AL+hErEQuLp9eVlu/AZlkPmPmCWSceFSeoapGSm6qmRa1gLAF54vhi1ENKTQO0/8fbjUA5VE/30f8Irk6Jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tRKf60M/O9e9Xv48nXOR+3Rt5S+XSaiyTyI/4L7b2QBwABZoq
	9Gx7yLtqx/Vh/CNgu86vzJ1IGsUoCdwlrc+HlXwTGMt3UFpp/uQHh7b+nfZ6WRJTnuQ=
X-Gm-Gg: AZFdTZfO0I6bbEojGlpFBE/LxGS1aOo1Los5/sWBG2nalP3JnrUWnQBZYDxbpf5z0Jv
	o2FNLPBI4Hti8l80bcQPRW0zTvZl+C/iCC+bK2k6OtpIgefd1Z/t0WV9UtW5iDu1hQTehteCs9q
	dcjC4KKfsh2d/vjYea9wpo2K0TaJVLUNlYSyYNNiyfsUoR4jZkcB5kJbUEbmxAFiY8aoFegPt7e
	WNBzlpdoOV+a7gw499qFtBMeJuvNQDUZFIgPv0BP3RJX+8pmC59oZLreFgi3z1Vzpc6YgkNJcla
	0JtdmmPT5yi0ULDTsnJnSYVs6KxcUMHlAKxik1WNqCTi3aq+fCXtgvE2jz8vqNA7NIfkf9KBtEz
	EjYjCyffLfVVlsAR2jJxTOagnhZCoUSH6J6FQ+rE2VFYC7YiesZjces8Whg7DMQsjVtX/rvEDno
	58uJcMeK1deAJ6P2UJtZ7eI9f62LRFAUXzG6zfx+2wknexq3ytRrDBOqsPnBlPDRRsOBXUctaFo
	qxErJjx8J4Pny/iXZSFrxWL9bqUJUVPNTuuURA2sWCuefvUHvLM7h/QLvEAMrlcr1Nq/sMs++KM
	wj8+JzfCE1KtdB1lmXMDHojTLUIsODWjq4aU5v0/RDCJQg5xVhI4m4U16dfsZOydtfqcEES6sWp
	vdPOPaZhuElv5hPNOuKG+gAWeF/IyYAE=
X-Received: by 2002:a05:600c:8012:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bc3681e7d6mr115631095e9.1.1797260981217;
        Mon, 14 Dec 2026 07:09:41 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:40 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:30 +0400
Subject: [PATCH v4 1/5] gpio: pca953x: Don't wait for the IRQ thread under
 i2c_lock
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
Message-Id: <20261214-pca953x-level-reenable-v4-1-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
In-Reply-To: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2855; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ppB1XrzVJtBryvE1b+Z5VsEoWhOjaEEc8XvTVLFob1M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2ryFZcXa1k8UP357K7OnfPFlwKUvfbmcN49YTzT
 DOfu7+UOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqx7UM/2tScpu4g3W0nvdH8Bns0ki2ajj68ClzpvJj6d4yoQA9GYZ/+itra/Y
 yiqmuLHT6/I7r3HdnLhe2073/mhPDN18+tXcRJwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

pca953x_save_context(), and pca953x_restore_context() when the register
sync fails, call disable_irq() with i2c_lock held. disable_irq() waits for
the interrupt thread, which takes i2c_lock to read the inputs, so an
interrupt that comes in between the two deadlocks suspend, or a resume
that fails to sync the registers.

Disable the interrupt before taking i2c_lock on suspend instead, and
enable it on resume only once the registers are synced, so that a failed
sync leaves it disabled rather than disabling it again. It still stays
off for as long as the regmap is cache-only, and a still-asserted
interrupt cannot keep the thread spinning on unreadable inputs before a
failed resume disables it.

Fixes: 3e38f946062b ("gpio: pca953x: fix IRQ storm on system wake up")
Fixes: d233087c19f6 ("gpio: pca953x: fix cache_only and IRQ state on restore_context() failure")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..9fa9e7349844 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1382,14 +1382,11 @@ static int pca953x_regcache_sync(struct pca953x_chip *chip)
 	return 0;
 }
 
-static int pca953x_restore_context(struct pca953x_chip *chip)
+static int pca953x_restore_regs(struct pca953x_chip *chip)
+	__must_hold(&chip->i2c_lock)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
-
-	if (chip->client->irq > 0)
-		enable_irq(chip->client->irq);
 	regcache_cache_only(chip->regmap, false);
 	regcache_mark_dirty(chip->regmap);
 	ret = pca953x_regcache_sync(chip);
@@ -1403,20 +1400,37 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	return 0;
 
 err:
-	if (chip->client->irq > 0)
-		disable_irq(chip->client->irq);
 	regcache_cache_only(chip->regmap, true);
 
 	return ret;
 }
 
-static void pca953x_save_context(struct pca953x_chip *chip)
+static int pca953x_restore_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
+	int ret;
+
+	scoped_guard(mutex, &chip->i2c_lock) {
+		ret = pca953x_restore_regs(chip);
+		if (ret)
+			return ret;
+	}
 
+	/* Only once the IRQ thread can read the inputs */
+	if (chip->client->irq > 0)
+		enable_irq(chip->client->irq);
+
+	return 0;
+}
+
+static void pca953x_save_context(struct pca953x_chip *chip)
+{
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	/* Lock now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
+
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1

