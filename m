Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978406;
	b=bCWImwv7PhebLrzfahQ3WIGN7+I1b2icJiJZ3hyJb1ZR/CGCXKcIObLsg4R/IHZomBWe
	 ZlpypBHzZZC/3meMFs1h+M423nvHkcGNGbCgYYg9ULMVvGmNgenwirB1yJmtwFHuSaQPm
	 G4/Gx0HH0ihMs/HlRD9PYGfYAfR0tl11rI1STf9mLzVxu9YFH0/UqeL6wpM9/21SD0sF/
	 XfNedRsbQVA5MIaNTda4OfHzCbl47z0Bn4e4EOy17Q1ewKq3tPKJy7Orv3W9GbqWav01t
	 w22KwXEDQSLthuRQCwNcsqkcMZnP5+5bsPbRe+LdJ74Zk2ktAJEKpup6bDV++gpBDNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
	b=dvctzSXw5lfOmXAhYW/Z7tHQsVrjm0ApEpbb4tjZvB+4abI7CuxzptsszSKo3X7HJUh9
	 lhZ6MnxArHrarJHR7GvzpnXBPBIFk7Xuzhm0TnRvC21V7N4xn4CRV2AOExUwtj+W2BQEt
	 K+RtOrOhuVKCxz9vVvQHWOE3Zb8vYJBFy9MxpzpD5r1Qitb7PYj1bCNnYLGdCcW9P7LDH
	 QACyplnvLFBRIKKJBuNWVKDP+F/7v/3flFif6uaDhT727LmYKXg6yAjJEU6c9yTDuyBqc
	 Lg3FmE/dqA1mn9y2+ouH6B4F6BwXOeqeB8+rSaev9U8QSaUO9A4tYZwYnsq5HhQEMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1+ilGG0b;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E6B606A696
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E6B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1+ilGG0b
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5494645e9.2
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 00:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978403; x=1797583203; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
        b=1+ilGG0b9wuo4dVQAXy0YYqT8l4BW/W55vZ/BnlbgttXcBKpO9He1pq9o4NKrxGT3O
         ct3ugdmAVCZPs89Pst1Mpe0kaoXS6gYyjnqG+kY4CPOfWB8RwozgA/czqANyEKtXC/Fd
         nsRLOSIJod1xhU2Uyi0knTCtaCis75YRa6NPGan2IDBHxL73Vcs500MNZIo/XC062Qk1
         2oByh/e50w9vEZH9rRhvE18xsdu8ddc1OUdkAf1VULAnepOZpqgbmVOI1qUgvNvS3le7
         m1PshISBYjZSl3Isct1QI2GWWxiELBw/kAljnWiO/nvkcVa6Jwq1bekley7eWVGekg0t
         GiAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978403; x=1797583203;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
        b=q0sOyozE8yGS5Ptlf+DSn+JTUJ/6h5NMJI42CDRAdF6XyaR+8dT+9JhVnunnucOOuN
         37FaWuE62H1bKKw68M4jo7tCpRAnbF1O8FSpUe3cNrzB2DioDNAGujghx6vtQKL4QJw6
         QVmDj1kZVteaeTQftz9NYvv7VqrL6WTP11cKx7CaWeXMPOMMf5tWLS8IHD1CF8XfQ6yz
         vujFswi5TKLUjx1qt8Ijk7e9Nyttj07Y1kRZ8ZNuwE0x0EZp9zY1+DTx9pik3HxaYIE9
         cYAzX6WMXSL0JPOejJlyQWnHAcgwRKEpJBriBKYxFTnK80037kIxEDyGYT9314c8j9l1
         V2+g==
X-Forwarded-Encrypted: i=1; AL+hErGSD0zmYHEpdtOS5GqkTTwvTjnJBbD7OeVzWNCusdqBhLiDXxp92nfsgggiyNTi2Qe77eNYNFKa3dw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+grwjaXpCNWy3frYA5LbsoWihRhMUMvFcK0IL+ueAu8gCTsZAl
	Nk9RyznQ5tUs7BDlrxZq7XOqkMApWNwK3qFBCcgRrkBJBCmlevtyGH9pj6XNSA/N0oXgt3Mi4UL
	b8stK
X-Gm-Gg: AZFdTZddemisJ0QavkaxnTowLuXp+r6Z0K5hs23pk41l93GNcGvMTByTG3oXPkhxL19
	UKIOINcrD1xF7QVW5BOHcSRF8oi7h3hYenGz78U9telNBWKzxjwlqHjUE+vBhsBtC59PQzvZqKh
	B1nnh4Lje7JrE4GwUSgHjXq+G2ZhaXJpcC01iw0SAY3WVhv+E3nFKW0J1VBxl5fWn1P2MgpniS7
	wHG3nstI2p8hw5f7M518Wmox+juObX6Xi9b7G7IJm5mFEzvxZsEOyR9hMgHDDyGoWolVSGAhx4f
	zFWR24r4TMgKyAWZL4/sVSFTjX/ttaixeMFWM1lLBtJIAzYHoaXaMT412fxbfxypOEbdjx43IRd
	wOC/OHvYfREv1e6XgF6H5laJaBOEVNSSxL6YHpyOKUDpIM54VDKWgfZPhOmzX/ynQ0sG/5teX+9
	tfn/j+9hzdiZPXykOfSIhYCMEunQSXV4ldEMlB6iACIEDjoCsBVf+RWKb/Dq2oK/EkWQBVuMdz/
	uiGjtxj1kGuaICH0NA+cFOxaFOeg1gE8fF7vELDlA9dBcC5oBAF+4kWYdy0mzkcGd7hk6vKTJNg
	AVZ75maKw6kG1wYcDFETZWHxf1zld9ibc8YCR8jYygelLRsfh5bZUm93udRil6iLrYTow+qzcvX
	F4j9bx0qqj1oyYgvWYZUZDNXA50ucD+E=
X-Received: by 2002:a05:600d:82e1:b0:4bc:2ebe:a29c with SMTP id 5b1f17b1804b1-4bc2ebea73bmr4928635e9.2.1796978402994;
        Fri, 11 Dec 2026 00:40:02 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:02 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:36 +0400
Subject: [PATCH v3 5/6] gpio: pca953x: Abort suspend for an active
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
Message-Id: <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3964; i=alchark@flipper.net;
 h=from:subject:message-id; bh=93TkM8bFpRXRRYxaaRc70DK1i50Rug/qgSl71Pw5PxA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7t6xm1PvEpkwrmjCQ1vcu7EGCyUtSv5XWxbd1RG5
 axAit6EjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY67zbDf/+8S3wxDgcy1/jfuLbknEXqjamNvq45PGWyct+O+3BPaWRkWHj50cP
 fLvcWZjNs2Va3WuZ/QFd46/kKz2tn6js9/PdUMAAA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A level-triggered wakeup line still active when the expander suspends
raises no new interrupt, so the system sleeps through a wakeup that a
level-sensitive interrupt controller would report at once. Record the
levels that the handler's last pass leaves to resume, and abort the
suspend if any of them is a wakeup source.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 47 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index c030bd499607..29e8928a2eaf 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -232,6 +233,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
+	DECLARE_BITMAP(irq_level_active, MAX_LINE);
 	bool irq_level_recheck;
 #endif
 	bool suspended __guarded_by(&i2c_lock);
@@ -1144,6 +1146,7 @@ static void pca953x_irq_defer_levels(struct pca953x_chip *chip, unsigned long *p
 	DECLARE_BITMAP(levels, MAX_LINE);
 
 	bitmap_or(levels, chip->irq_trig_level_low, chip->irq_trig_level_high, gc->ngpio);
+	bitmap_and(chip->irq_level_active, pending, levels, gc->ngpio);
 	if (bitmap_intersects(pending, levels, gc->ngpio))
 		WRITE_ONCE(chip->irq_level_recheck, true);
 
@@ -1235,6 +1238,28 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	return 0;
 }
 
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+	/* Filled in by the IRQ thread that disable_irq() waits for */
+	bitmap_zero(chip->irq_level_active, MAX_LINE);
+}
+
+/* An active level raises no new interrupt: wake up for it right away */
+static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	int level;
+
+	for_each_set_bit(level, chip->irq_level_active, gc->ngpio) {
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
@@ -1250,6 +1275,14 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
 {
 }
+
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+}
+
+static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1529,6 +1562,8 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
+	pca953x_irq_suspend(chip);
+
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
@@ -1573,7 +1608,17 @@ static int pca953x_resume(struct device *dev)
 	return ret;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(pca953x_pm_ops, pca953x_suspend, pca953x_resume);
+static int pca953x_suspend_noirq(struct device *dev)
+{
+	pca953x_irq_suspend_noirq(dev_get_drvdata(dev));
+
+	return 0;
+}
+
+static const struct dev_pm_ops pca953x_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(pca953x_suspend, pca953x_resume)
+	.suspend_noirq = pm_sleep_ptr(pca953x_suspend_noirq),
+};
 
 /* convenience to stop overlong match-table lines */
 #define OF_653X(__nrgpio, __int) ((void *)(__nrgpio | PCAL653X_TYPE | __int))

-- 
2.56.1

