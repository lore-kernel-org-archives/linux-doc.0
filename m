Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494358;
	b=z9ZESpcGaJvcT1aegJ3y1QydZap80T8fufijNHtobZ2klVucR6IjyJMrgIPMk23eV/pe
	 6UlqC1sR87JP+eT8KuJ7sGGfwbsyz1JzAtP315iVUuKIH3SJrER5NA9zpqWBrbr3Zb/w5
	 4nPfk10o7+j/om+HwWl1pey+N4ADzaYul96LlU89JUC+wHBn8jv5+h99pUOtMeeYRWqEI
	 9UgxZ9k18eeRgH40mU8VYwu6kbE95Daogwqzzzc6TVGvU27WjwPJKLLWqzUom/mo/PPCd
	 aFDlQpeiAXbNr1pi5yY+aGQBtIuufSxUtEP8t3a2hto33Va1DmtN9CjRm1Nj56P4I8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vaM7Jiil/0gHxhNsHHaOHPbsKm7lfwI72lLMQOb0go8=;
	b=bXfoqaKMCXDXgGkXdScg7caojRFs1kHi8qQpO4y79kDvNfGGLsJ5rBFW4xDygtQEVP/t
	 DRjkxAAucbW6FRpjPvSG7BSNIMHplrORTG4Eg0OFuZ7kRKxc+ecBtejDAanc0riow3f4G
	 TpBhyHsL7tYKgmlHxLvm6rAVOROifLJWptq39UxDDoPybxkyLYQG7FPQ0sdRWLROUY3YH
	 NBQ0YsaK4wD0/wpEbj54iWjtRl8W1/0MwdAnbaJVwpIESjxF1I+yogOs2q2oCgFZCNp2g
	 G9fi+ZDqYfoj6BJT/ijDqU6aFHIiWT/oVlPclW2pAu9XIt++maELyPT6BauELitLrBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zwc/+jXv";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1481F606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 07:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1481F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zwc/+jXv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo297991f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 23:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494356; x=1798099156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaM7Jiil/0gHxhNsHHaOHPbsKm7lfwI72lLMQOb0go8=;
        b=Zwc/+jXvf72JZ6aT5JqkVi8cgRW/RLUd7U9yh6UNMEtqRUoPjbk/+XMMZGEUkkXzcJ
         JBh6XnnJqgl2C+WI+f8ep5KFa4n3IA0PGY/eXGpqslHVp8nG1Wcb+IZ6yncWrG5gI3Eb
         YBMjDXymnlf20fuVKlZGvQjwI1zl5e08Dw8RhIazuGQ7QTYeXOQTm2u1ovuPVY1ndg98
         BiEQKDU9hOKfH47ppVMaktk+Jz2r0G3F1BD1Na7kJVkJ+P2+JjrDdMwrQuExdJLVw0yk
         hkn7hHVYKP+IdOvuyvssm+OMfKX7eGgqr7bIlfH/FF2FuHCTD+1okVDiTEEQ2j3fFuaA
         2WYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494356; x=1798099156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaM7Jiil/0gHxhNsHHaOHPbsKm7lfwI72lLMQOb0go8=;
        b=2rdDumVrBsYzaD4rwHZnyh873t72J7lcAX4m+J8nIoTHl7NccXDGk3rNnQh124jjkk
         wFGWOuuYh2GWXkW/PnirLHbqmBNcoPF5Rh/bnsuaPJ7ifqeKyELIa5GaNjhEc5ElwqCw
         eB21Lbj3Fie7zTyledOVBnYX4C1fbRCq62LceC+ILsXCfRd5M/waJL+sjb9keqqXfL/q
         Oseyk9Xj/9Y3ieOZ+KXhhRm8Wdpllwgl7FKtA1g2Z3Ew3BMau7osdMoMfdlI8sVRb3zC
         4QJS/VZZ9WXZBoU672a3Iaj1HLi7QY+Qf/u0DAjPiazWLYouICbI3zmZeP+KCGV9QOoZ
         Feeg==
X-Forwarded-Encrypted: i=1; AL+hErERirNvn7+MhZQTo4zKCznhPDv86IQsszjIFZLg9ADyJwykfJ8/maW5gcMiVxw9HgrON296RFOI/gc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPithyRLGf8ZiGpIRhCsI1iNzpM0CevxqIUAyqQ7s5fndi0VW9
	x8W2c3xD5fv/gcFH0Y/lblCX0w3CGH2cKCe6oj+niK3yqRBEY1wjLbft
X-Gm-Gg: AZFdTZfhoIPFs48sX5BIROT/QwK55jhIZDu7EzHbeEKAdgLH72V0F6pEQzJsxAfHwp4
	1nmCzSLShV+oil8wEKiIE6+w1dNL50yTquG4jabPe9+7+iD2iBXEPD/KqwQ2dXmvb37Wfn/K3HA
	tOiGNrmcjMyxWvtwYKS4ieUGVAz2GCdX3N8vFE01bmjTlm7Q/+PBCB7CS0GCDSnJJXNHXDREAC0
	8r3mOqsWUUw6WElctSozffuitLh/OlXZjVXyqosunEpQRbh0bt/YAwKPwEtU6zdeasym05l16mG
	YBZJhH7SpvdFnG5HVJjhVVZTWePxuaNCBS05hZFaMFN+dBFIDjI2WcccNz7cnrUF0CPRWghu6Vi
	kAgzxO4Qz4HV1ZVS7y7DqEWr854NjT6HozHMzMnuQkKYtjxqm8kTi4SO5YHWxA6D5pDJkQkRUic
	oa4VVcgoZIflVsu0SwvqepSt3r/qero0vKJJhSAmOxwKhq5r53fkhYXn69/7UH20ss7nO3TDPfy
	ol75S1zhT+OzuHqEByuqvEjh5odZxIadfVlczm5y1UmZbppIG2EYmMfl+Edidfn5kDnJ3EyN42+
	8+xVtrPm8615lWGhX34ADYaHKRiKQPOEzNlYIKViPXTWqXuMD3O6VqrQBn+qnKk=
X-Received: by 2002:a5d:5d86:0:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4ec1efbf6e7mr1995918f8f.51.1797494356048;
        Wed, 16 Dec 2026 23:59:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm11590756f8f.7.2026.12.16.23.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:59:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: tglx@kernel.org
Cc: tsbogend@alpha.franken.de,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	radu@rendec.net,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	paulburton@kernel.org,
	paul@crapouillou.net,
	maz@kernel.org,
	linux-mips@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v5] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
Date: Thu, 17 Dec 2026 15:59:09 +0800
Message-ID: <20261217075909.392373-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The TCU irq_chip callbacks call regmap_write() with gc->lock held.
This nests the spinlock_t of the syscon regmap inside a raw spinlock,
which violates the rules checked by CONFIG_PROVE_RAW_LOCK_NESTING.

The cascade handler only reads the interrupt flags and mask. The
callbacks set or clear individual bits by writing to separate set
and clear registers. None of these accesses needs a read-modify-write
on a register shared with other TCU drivers.

Use the generic irqchip MMIO helpers for these accesses and leave
the shared regmap to the other TCU drivers. The mask callback now
does the same as irq_gc_mask_disable_reg(), so use it directly.

I found this by static analysis and have no runtime trace.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Hi Thomas and Sebastian,

Sorry for the delay. I missed the guard_chained_irq() conversion
when I prepared v4. Thanks for pointing this out.

Changes in v5:
- Rebase on tip irq/drivers and keep guard_chained_irq().
- Move the declaration of base below that of tcu.
- Explain the lock nesting and how I found it.

Changes in v4:
- Use irq_gc_mask_disable_reg(), drop the MFD_SYSCON selection and
  update the TCU documentation.
- Clarify the cascade handler's locking context.

Changes in v3:
- Correct the subject prefix and capitalization.

Changes in v2:
- Access the IRQ registers directly instead of publishing another
  regmap for the shared TCU node.

Previous version:
https://lore.kernel.org/all/20261211020457.496198-1-shanshanzhang711@gmail.com/

 Documentation/arch/mips/ingenic-tcu.rst |  6 ++-
 drivers/irqchip/Kconfig                 |  1 -
 drivers/irqchip/irq-ingenic-tcu.c       | 54 +++++++++----------------
 3 files changed, 23 insertions(+), 38 deletions(-)

diff --git a/Documentation/arch/mips/ingenic-tcu.rst b/Documentation/arch/mips/ingenic-tcu.rst
index 2ce4cb1314dc..22fe0663290f 100644
--- a/Documentation/arch/mips/ingenic-tcu.rst
+++ b/Documentation/arch/mips/ingenic-tcu.rst
@@ -64,8 +64,10 @@ watchdog     drivers/watchdog/jz4740_wdt.c
 ===========  =====
 
 Because various functionalities of the TCU that belong to different drivers
-and frameworks can be controlled from the same registers, all of these
-drivers access their registers through the same regmap.
+and frameworks can be controlled from the same registers, most of these
+drivers access their registers through the same regmap. The interrupt
+controller maps the registers directly to avoid taking the regmap lock
+while holding the generic IRQ chip's raw spinlock.
 
 For more information regarding the devicetree bindings of the TCU drivers,
 have a look at Documentation/devicetree/bindings/timer/ingenic,tcu.yaml.
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 639c4c26d194..e798815fd56b 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -433,7 +433,6 @@ config INGENIC_TCU_IRQ
 	bool "Ingenic JZ47xx TCU interrupt controller"
 	default MACH_INGENIC
 	depends on MIPS || COMPILE_TEST
-	select MFD_SYSCON
 	select GENERIC_IRQ_CHIP
 	help
 	  Support for interrupts in the Timer/Counter Unit (TCU) of the Ingenic
diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index 0cd0c74e2fc2..4a0db2cf2823 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -9,12 +9,10 @@
 #include <linux/irqchip.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
-#include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
-#include <linux/regmap.h>
 
 struct ingenic_tcu {
-	struct regmap *map;
 	struct clk *clk;
 	struct irq_domain *domain;
 	unsigned int nb_parent_irqs;
@@ -26,13 +24,12 @@ static void ingenic_tcu_intc_cascade(struct irq_desc *desc)
 	struct irq_chip *irq_chip = irq_data_get_irq_chip(&desc->irq_data);
 	struct irq_domain *domain = irq_desc_get_handler_data(desc);
 	struct irq_chip_generic *gc = irq_get_domain_generic_chip(domain, 0);
-	struct regmap *map = gc->private;
-	uint32_t irq_reg, irq_mask;
+	u32 irq_reg, irq_mask;
 	unsigned long bits;
 	unsigned int i;
 
-	regmap_read(map, TCU_REG_TFR, &irq_reg);
-	regmap_read(map, TCU_REG_TMR, &irq_mask);
+	irq_reg = irq_reg_readl(gc, TCU_REG_TFR);
+	irq_mask = irq_reg_readl(gc, TCU_REG_TMR);
 
 	guard_chained_irq(irq_chip, desc);
 
@@ -47,37 +44,23 @@ static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.enable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.enable);
 	*ct->mask_cache |= mask;
 }
 
-static void ingenic_tcu_gc_mask_disable_reg(struct irq_data *d)
-{
-	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
-	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
-	u32 mask = d->mask;
-
-	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.disable, mask);
-	*ct->mask_cache &= ~mask;
-}
-
 static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.disable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.disable);
 }
 
 static int __init ingenic_tcu_irq_init(struct device_node *np,
@@ -86,19 +69,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
-	struct regmap *map;
+	void __iomem *base;
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
-	if (IS_ERR(map))
-		return PTR_ERR(map);
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
 
 	tcu = kzalloc_obj(*tcu);
-	if (!tcu)
+	if (!tcu) {
+		iounmap(base);
 		return -ENOMEM;
-
-	tcu->map = map;
+	}
 
 	irqs = of_property_count_elems_of_size(np, "interrupts", sizeof(u32));
 	if (irqs < 0 || irqs > ARRAY_SIZE(tcu->parent_irqs)) {
@@ -127,19 +110,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	gc = irq_get_domain_generic_chip(tcu->domain, 0);
 	ct = gc->chip_types;
 
+	gc->reg_base = base;
 	gc->wake_enabled = IRQ_MSK(32);
-	gc->private = tcu->map;
 
 	ct->regs.disable = TCU_REG_TMSR;
 	ct->regs.enable = TCU_REG_TMCR;
 	ct->regs.ack = TCU_REG_TFCR;
 	ct->chip.irq_unmask = ingenic_tcu_gc_unmask_enable_reg;
-	ct->chip.irq_mask = ingenic_tcu_gc_mask_disable_reg;
+	ct->chip.irq_mask = irq_gc_mask_disable_reg;
 	ct->chip.irq_mask_ack = ingenic_tcu_gc_mask_disable_reg_and_ack;
 	ct->chip.flags = IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_SKIP_SET_WAKE;
 
 	/* Mask all IRQs by default */
-	regmap_write(tcu->map, TCU_REG_TMSR, IRQ_MSK(32));
+	irq_reg_writel(gc, IRQ_MSK(32), TCU_REG_TMSR);
 
 	/*
 	 * On JZ4740, timer 0 and timer 1 have their own interrupt line;
@@ -172,6 +155,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	irq_domain_remove(tcu->domain);
 err_free_tcu:
 	kfree(tcu);
+	iounmap(base);
 	return ret;
 }
 IRQCHIP_DECLARE(jz4740_tcu_irq, "ingenic,jz4740-tcu", ingenic_tcu_irq_init);

base-commit: 50116671ec4397e3d1cc6b90599b32afc8c2de33
-- 
2.43.0

