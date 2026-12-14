Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260991;
	b=u1bH7K8AyqWUbzCJVWTj92DOMgDRRYSSdS4pGInnR8HJ7Bmbapz0FNFEW0EM0GoX8+yp
	 gXfwpeOSaVdVqcK3/ZksQmIJhIy2at1VueR+45vMvCM2rfi/IypkQjAcUfu/NTos8QHc7
	 eb7cBg43HHmJz80cp2g7cEEwfspIk3ENSprA2m1TUpIm751DvvEjcK/vR64tFrDU7gghp
	 wvacw1PzpaSyJ1VQjEGFb7e2sOugmPHyNXJ8DHWMxA8AGJJDvNCrJGDN8DFfWK0bTQ/iW
	 aBVyqy52OpN6OgR5CGfMdlQjIvFXFDqWXIWLpjmNpNjKP14WGj5OmuiZvQ35/LZRWKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
	b=kvHFxMxUxKc56lLEnqpUJyec3czvBN/Ap2AnwnvZTNJ3ZjkJxGxYwO/PFN7cTtvHb8n/
	 7SXUECosL9f0t3qEUSsn7BgIRhTddpVyD24bN/XYSvOT+iYh2OKAc+kMzwCfsCkzbRe5F
	 ChHvdUpBVF0nC968RPqEBcgLmY28MBSro4ENGGHgPo8g/qyZkVF4dm89ZbJeGK505Zn7P
	 G4st47mm1lj4jgK+DIGG0wWcz3W7jxwEQNZ2ZhlgkVYkzfabNErBosTP5xfwAGR6A6gjr
	 uqtsBWQl5NY8uz0AuID6qdwaAOQpPNbh7ndh1495SN9UAyoL5kmKhIHLg1qUFjUzCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UlPc1FgW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B76606A69C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B76606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UlPc1FgW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1987035f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260989; x=1797865789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
        b=UlPc1FgWkvXpT8sfYuQmONwdqUW6XWzn+D3isVgsrA+9rIOcTf2Pc9TnDliBiz8eNq
         GuxqJcRWqEepqcPbFeocsalLc66UZMhBFYIYxvNY7BeEgWvwhvnlVc+vTkknPlS+UE9f
         WbaF5ZfaXr2x6kbo7bN5FOVRxnDijDoz1jNsXy9aVUUkPJEdXsyGN9ixvYRlgHRqsXuQ
         Yvll1nSqJ/i6SArXYfLzt8zLHHuf+C06BKHCWND50EO2bfI6H1ELABmS9na3eTkPTPCX
         FymKmSpeEJsdE6KNZYWVSruXmLQ0s7QfA00Zm/NRucK3Sn1iohuKjL4uo77YxHk2qVNR
         xiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260989; x=1797865789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
        b=a9veIB7OhyjtflkMOqRwoDgw4kBbhg5cQ5UH813kNu6tmZkg3900lu0yBsjLwio2Nx
         iVrpqY5OqtriHnEBFsbpa6BIPLgpC971eo2wcjVWGjEyFdruwIkO9Yr+MpZZ9qAVw1cH
         qBrmfxh++T2xuQmfWybS+80958P0kj+/xAdqYioE02/FA1Iqb8Gz6SLSnRUjgHQnbeGI
         o0jQApcz6RDDSjqd/X8ddWcsbF/FRzoX+s6BJNRaekfuRzFZAxWTIHyweIBfXPGouAyB
         2QawyDq9tGUGmO1fz9h19zoCQQoLxfM/+6el9a7rqJ9Qkc2QqCukxQ5cVhacKxmNwLCj
         YcrA==
X-Forwarded-Encrypted: i=1; AL+hErGFzgCluLBFGjAxYzzAhjv+2V5SoF9KNeJvE+zpmsacuvuE5mVWM+AIe00dHVTBSmY8xxDVSxLVHgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC4pPFCkyvmkK4wzpDTtowv88syLYl+UNo3yJTOD4xetfuNdsJ
	TXeOMl/PDDy7ApUtgGfzo9InNbcaVZ3HgilAG1FZqcNw/6HRz7No3VZxwTj5CfGdfaM=
X-Gm-Gg: AZFdTZfAKOV2ZEEKZdtNrM3mMhwq+ebdHb970axyPW5bLzasOW96JhC4V5VugGLMay6
	pf8d7MB3eQnu6isbA9LTZz9M0Hb/pERoNW21WU2Kgn2Ob+1k+7UVVF//ufo5YQcT7KkYq5YwrOk
	GxIXVhY2DXPhKVieMCTFfB2H0hde+1h/qPHF6nOacZIUyVaWvSwouc4/4RazAKl3TGqvzDv8rRx
	3pYFOC49crO3tBTi6DF3YAIRvLS+6G0RYDATvc9wuR01rBPlFwyhm0caSkBVlp8frKT9kfH6cVA
	wDcLEj2nzPWCUqg1VydjlH8IPVdG+fVDY243DcnPoojRWX1wAaSJdbCAPq4lNjDSud+rVeo4lIf
	zUfQVq/z4GqI+1EAoLW6mQ2vf+qXdVZqTFidT2Wv/s9KXtjvvm3UaSVk66DxOfpbbMA6Iclp4Jx
	5xOIGxejKWAQnPMfb4+Fu2dJ4E90g32LVyLxGWm7WPnKKN3LomLyOgew4aFURhRZZFnnrrKPFY4
	cnsr9TkIRU+wmnsFDUKPXUoG1HOsxJtvoe2NGOUgFkI945rheSWZQxmtFrI8deKty4AGSEPQVOz
	TDP/kB0Y9SIYVpdqJCO2Fxn8iwq8ORfgvID/juYwvXflzwNhyny4UDbmvteMOxn2n01OcuJGgCw
	GANJueab/NR/zoyXZ+TwbgXS56UQLCK2U
X-Received: by 2002:a05:6000:2888:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e4e61055e7mr14400916f8f.48.1797260989506;
        Mon, 14 Dec 2026 07:09:49 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:49 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:33 +0400
Subject: [PATCH v4 4/5] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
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
Message-Id: <20261214-pca953x-level-reenable-v4-4-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2745; i=alchark@flipper.net;
 h=from:subject:message-id; bh=mQMZQH7rTtX49IQ2KYa1rRPS/qcEL7VP23Qi67tGioA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2/YHiua7KrPou77XmRq9NdPBYEefxMmHPT++lpW
 ZdXWpWHOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqhHhGhm73J+zLLedn/zc+7Vw2I/H2gUcHFkwzWKwzrzPuU1/1sxuMDD92lc/
 PN5Dacu3Prcy8qTffz1WoCj78pMvF9s7mtcpH6pkA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A level-triggered wakeup line still active when the expander suspends
raises no new interrupt, so the system sleeps through a wakeup that a
level-sensitive interrupt controller would report at once. Abort the
suspend if the inputs that the handler last read show one, while a level
that changed since then still has the expander's interrupt asserted for
its parent to wake up on.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index a4aa84f93ec9..04f1da2ae10f 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -1171,6 +1172,31 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	return 0;
 }
 
+/* An active level raises no new interrupt: wake up for it right away */
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	DECLARE_BITMAP(active, MAX_LINE);
+	DECLARE_BITMAP(low, MAX_LINE);
+	int level;
+
+	guard(mutex)(&chip->i2c_lock);
+
+	/* As last seen by the handler: a change since then keeps the interrupt asserted */
+	bitmap_and(active, chip->irq_stat, chip->irq_trig_level_high, gc->ngpio);
+	bitmap_andnot(low, chip->irq_trig_level_low, chip->irq_stat, gc->ngpio);
+	bitmap_or(active, active, low, gc->ngpio);
+
+	for_each_set_bit(level, active, gc->ngpio) {
+		int irq = irq_find_mapping(gc->irq.domain, level);
+
+		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
+			pm_system_wakeup();
+			return;
+		}
+	}
+}
+
 #else /* CONFIG_GPIO_PCA953X_IRQ */
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 {
@@ -1182,6 +1208,10 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 
 	return 0;
 }
+
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1493,10 +1523,12 @@ static int pca953x_suspend(struct device *dev)
 
 	pca953x_save_context(chip);
 
-	if (atomic_read(&chip->wakeup_path))
+	if (atomic_read(&chip->wakeup_path)) {
+		pca953x_irq_suspend(chip);
 		device_set_wakeup_path(dev);
-	else
+	} else {
 		regulator_disable(chip->regulator);
+	}
 
 	return 0;
 }

-- 
2.56.1

