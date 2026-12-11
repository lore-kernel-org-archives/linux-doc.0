Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978399;
	b=T0v09CurI21D2Ax2Nzg0eBWPCurf7D3k2RR2clqN26Ylb+01RbYAWYJtu8DRAutjIHV8
	 3alIqZ1xIXyi+kM9BSLrh7eaNRY/Alu/dLAm07iuWtPSIW2qOWrZalZpUz7uQj4ofjlQE
	 3abnsijQ9bIvfd0Cf5rq3yKdYuwpOayljg/+uy2x5O13QWwYz5HjyVvgA7Z5dlj2ntlL/
	 rQhlVKZTVBp3u0N6FyLFziPdFwEFV9aufeOUgqsEj66cZ4bmLHZ/8CGm070fSS8u5ObYU
	 8IQyEuOe+l2jphYg9WI0g9sf631jIKSRxJYKbBtuImgHrWsUNnlEK3+doSO1x/ngaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RoKvEXaFsML5AqCrUNNZepCfyXwuAbNU5TPzoDFsLss=;
	b=KCtnsCQVKfTga7fNFV+Hvq6/4AFOpxDPW1kvhrwvuRu/CwSgjiwbrPBoV5YOW5KQGSch
	 +OuleaW92hjfAVc+LCrUBaOf9jIiSZIVbpa2LsuWdyVD0xvHTN9wh/HUIl4kUBxhiKhzg
	 NVZI6WN/WijdOuOG2vpPSkGx+QVWHl8Gm6J/cFck3nrc1tPyku4GIvscQ/krcIG2ARZ+B
	 ypaiEi4/S7U2/j4OKm0mEraegRujYfFATDCt3Tldy0xS7XtIFqKl3dZ0jUE01byf7Flg6
	 gZw2PvWAIzgrDi445CFreesbEfAPNqNr0JM33FEq7rkRpuHItYwIHqc0w4TFzYn3dKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=V2vUuSIk;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98FF606A6A8
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98FF606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=V2vUuSIk
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so2940315e9.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978392; x=1797583192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoKvEXaFsML5AqCrUNNZepCfyXwuAbNU5TPzoDFsLss=;
        b=V2vUuSIk251tE++nt6EBUxNAiwyjW2MMoAPhWlZxPzn6I0JDzhhig6ZXTJIJ1JpSab
         26BYNc+kQq76ZEYflm/pUy+Q6jg8XfCOYJ5xls1KTb9S+nxxuWMsVzvYmkcb32thiF5b
         sv/RW5O1IyFrLjK2ONl2EIBlK7binDlU4d7o4VrwBg/eEfm5WxX/djvKcYwuvIaUd8fS
         OzJgrLAEASvmwHIemx3VCo530kScpe0XNKKeW8i73373Rx9ZSIOx8uACa3PLpr2wzZfw
         OJqsmfdp6fd5QjdRn4IfVTNDviB3hby8XV+FqPp9sLLN8gTJDEY+PpU4nIFA4B1jtqQD
         iaow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978392; x=1797583192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoKvEXaFsML5AqCrUNNZepCfyXwuAbNU5TPzoDFsLss=;
        b=hPnu/HMKMLGaAtTnLqXebLwYx0B7vAD8cQo9iy/PjAfN9cr4W41qcFtFEUGhGBLDxD
         QknsY9YVOBGs0WBly9w+hcDh9mO6QEEVPeb4E2dQTTp4Y9ZlKu7w+x7UQAp0ii2NfnAJ
         lD2IjpQnyIUadBNLl6SeV+BNn7h9hBXNV91RfdRpKdB2NpW+imHn3g7a9Se0gBw5LrdU
         AP2A/SN+jIjeeQ8ZC8sCZ/FGUhL3yQLpeXI14fltlswYVMkXpx5NvkO0CamLiOMWS0fN
         LY+13W7XHEm0dTZZcsou1udkWzcVGW8D1wQS+iOm1yS5FIXWjiNqIuMNGOZz5l22evnk
         Bavw==
X-Forwarded-Encrypted: i=1; AL+hErF5A7k+Jer2xaYY+9tsTsKw3VyQ4xhrMvFERuJJsFg86O97m29obpW400g1JIMme9GFQ86Zu4mmkx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cquLoh9jqvSDpC73iCCnP990xG0vQpfO2yaMu0Ds/VG2cCh8t
	JecKFpsFEj+ZPysNrertaXVgoFPJqXllmnKgJGiUn3DeD4y2fp7g4VZCoYUFUfhqcFw=
X-Gm-Gg: AZFdTZeZI0+AO6azYHLGZwcFHAHg8j/Tlt3tB7VT4RW8JP1PmzwpGUKb+6CqthTxoRk
	/qdgQfMBDX6lZBa5FET7a6wiksRiPwPv2DFgD0rLXXYLJYHwaL5iRfNaE575Ao40CmTjaIVyy9S
	ultEzT8MvmrOUKP3OTZVDziHk+5notRHpzKMxJyFhPGKjw/HfV5UfFa+jzcrWOBDAkoIz4ZY7sX
	YQ8LVuKHHh55bPT0IXLACc9s3AV3CW2WBTHCo0G56RikWsl5BFzuYWUa64C3XZ9+d/sJJlvgb1+
	TqOpX/9xWQGO8HRYFkEi37gzK33uTY96JBc+Zc5DrVOFtF532MGpi7BA4dxQpYj1G6fnbAZ9tt+
	9SO+VwxcAmpZophxdCFfB1koUkpxOdNuKnGeAPgrQkWcx7AjMr+Auc3Z0HY+61kTvOn8Zi9SOYK
	6E8Pkh3zhj0mz2fKUzMKA0dgP9uglu8Lltp5ba+tZdaDjHcbWPVXQh12ZztzEYnhziDC3pP4nKU
	NTPHO6Bfy6gKxQ6ZBz+tybF5oCnJdvM7d/KOeiblevK0xI/q9DJWJvuRgMFTz/VMW6yKtxERa+b
	gK5FHFquoGbPfexw2rbErCWf/ZHyUUw3iN1hFgraRNjzcIdkKUnYCdQMCv/g9u6/PM7i64FEx7y
	Y4Icen/iMKsVbifqNLqE9bDHIhcXhrdc=
X-Received: by 2002:a05:600c:5487:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc27a3f109mr32664535e9.31.1796978392295;
        Fri, 11 Dec 2026 00:39:52 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:39:52 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:32 +0400
Subject: [PATCH v3 1/6] gpio: pca953x: Don't wait for the IRQ thread under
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
Message-Id: <20261211-pca953x-level-reenable-v3-1-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
In-Reply-To: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2650; i=alchark@flipper.net;
 h=from:subject:message-id; bh=RG/J/S2XUDgNJ4s+aXsbtJiL/Ay8P5N1dLNu5jSL3uI=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7sqy8i5NyTPXlfe8GbDM3kjI5Mk+c3H5zLPXFTg+
 XZBguifjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb6tw8jw5IkR7edOuGH33vUM3U8TXHk2b0lb96uPZJz1u5VdU1mFWZk2NBuZeU
 /8ZSS8aV7q4wn2S96zMjxYdVHJUauDRx3lQosmAE=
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
 drivers/gpio/gpio-pca953x.c | 34 +++++++++++++++-------------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 270cea8b4b49..1af8af80dc90 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -1386,37 +1386,33 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 {
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
+	scoped_guard(mutex, &chip->i2c_lock) {
+		regcache_cache_only(chip->regmap, false);
+		regcache_mark_dirty(chip->regmap);
+		ret = pca953x_regcache_sync(chip);
+		if (!ret)
+			ret = regcache_sync(chip->regmap);
+		if (ret) {
+			regcache_cache_only(chip->regmap, true);
+			return ret;
+		}
+	}
 
+	/* Only once the IRQ thread can read the inputs */
 	if (chip->client->irq > 0)
 		enable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, false);
-	regcache_mark_dirty(chip->regmap);
-	ret = pca953x_regcache_sync(chip);
-	if (ret)
-		goto err;
-
-	ret = regcache_sync(chip->regmap);
-	if (ret)
-		goto err;
 
 	return 0;
-
-err:
-	if (chip->client->irq > 0)
-		disable_irq(chip->client->irq);
-	regcache_cache_only(chip->regmap, true);
-
-	return ret;
 }
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
-	guard(mutex)(&chip->i2c_lock);
-
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
+
+	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
+	guard(mutex)(&chip->i2c_lock);
 	regcache_cache_only(chip->regmap, true);
 }
 

-- 
2.56.1

