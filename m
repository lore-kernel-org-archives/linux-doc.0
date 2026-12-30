Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669867;
	b=V2TWEgAdKsTMYqak+wjJj0DP5dFsVLS5bwq/PtjMLE7QdgqEJnpHDONkLmDgqjjvI5kE
	 Bi5T0YUgVFk/FFNEqFzVEY7BO3JmERkaf/Xz7YvbUQsNCusOTljfp7TdMd4vlQI4QRqrI
	 WUYNIdJ831miVSaEcIzN/ffkpkf/EH5AuJQ0ovE+iNLTymuGfK12zYBL9vYnLht967ob2
	 OtCVipunMpYNIvA/OdvACyU7tSLdlhcceThvBNT+R2T5m9nDhb+CLgk4rKObsMF1iBQVz
	 yuSTpuJ4dbn8ls8qxTFQNEcLJ+MBbI824Bfp+c0HzvXPWhALV2x7USdX3d9mXOxixSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
	b=uXmHWCxNqdYvJulzFXNBHJWhX3NODMGC9IfX+SUgVgnVUVL1llXfJFhjeexYt6zdsQol
	 LCF9pjLvsiw5s7USxqcEQlBJJ5VG15AGuel9wo8NyvqiEovRuk++8hcDT9bdsO5qLpehr
	 MG3wuKq83eRcAbSP+3P//YiP9JCJFICf769yNlyvCbCMk4DkEp3aL1TRzz/lsYXUQyPKw
	 1X10ZaDBLcSGM4On2VFpYdEyVrm95AZigbGO9OnsoRQ6Mnn8hC6Bi6aIG/30Q+4S79gbc
	 yuf9g+i0p5wdjgczSv2lRF6JUP/+XvQyf2dcj9zPDMRh/c5KgyvzKcimEtb+xBQ2g3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPAvx+AE;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55E6606A6BA
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55E6606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPAvx+AE
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3651785f8f.2
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669865; x=1799274665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=CPAvx+AE51ZxsU06OCBulEp/+rV6cLsk2aQLdYMmyi0R8dQddTihWp9534+PTme3be
         Vas/v7zA4hpnTZTpB66UVENTzF4AaRKlR45d33VuhjEy0XD8xrSTJ7jVjFg23oXr+WTH
         n9az4qHNyHVsHhzRuGMeyxe+OGjlakIOyiTPIt/kdTI/G4UtQrtMOB9iEj8LHXzyn7r9
         Pnn9lwbB6Kh18vsvSIbcM4ZhCDnVfQMIzgJTPlRR7ThjVPAkJV86a4aju8jWFh9C0AsM
         x5crMQtWvrSpSdWlU/jr9FeNsRsKEytRTXrHcuLodXBwzG/xhgG/WIctyvuRxud07qaJ
         QsSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669865; x=1799274665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=RNYoLd3yV+bpYRFOsoav0NzQHQOrMkaV35JABAyRlARVJETgWNahUmr0d6+tqPVq4T
         aloogPSkp+G5VS8PT6zVKQbHCtidbm5QM+EC2IoRJaHs0Ehqr/KunjARFu2dPDPWmovp
         HPFe4Zojszw1r2lilUZm2iatnZ5zRoxUjfcUTTqcMT6Z71w7JdG5CormnBFD1i5YN2jk
         LIpgxlYjrz1C+4gtLZVomXqawy9pDCQpSSg9GF0O/TQdV32yaDMD4AGr5iMvXGBws5Ji
         RmM3iVMxguoIvwgDQpr08diuM4for5sQNCv86y5RpmLIv1o/YhE/t37ZNw9/AfANlmIJ
         8wxQ==
X-Forwarded-Encrypted: i=1; AL+hErESjmMc3HKsZ+kqxKzSFxFhqkwNRMgpPuasRqQLYrFCVauy0pV6Em6nYf7qlisHCIGtHfFCdj+7RS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdKoHOKIA2mmMjJWaZjlM+6RrJvEbzv1+n5N85/l9IACfmdL6c
	wpqFf2V7iO4Kbe0AN9CBfc0sfjSjvCctrnhRl9HCHL+q/mXU7tTrRWX5uHqi96SSx00=
X-Gm-Gg: AZFdTZdv6R3ggzh2d1tNMRFAuS8KRmEqkY+1JJ33oQhH+PrZ3H8NNSlkdy9AhyckG25
	A9+trNZipHohKm8pWEu0n6TT3+xkFLnKAb/yyXvBfTnLrQCyEfAu+dHN+92g2eby7gnzpdTSE7e
	ZOUrtUREACU7r7+WL8F181QZ5FdPDxMo2iJF9Opf+jUkaRe6zjJbThFeyKh9Ln6sOd9D5cNHH7D
	7/YB9inyBDNBL83QzebBxa6e7uYyazmWioe0PsfTU248S3q9T8VI9+LX/J3GM0SwhGVvZr4PUAQ
	tMBndTp4hZMmJvhJsG7hX7IX3mJ7pU2KGLQYdtkll8UvMmLkAn13T6nqlM3lERC1C5LDbzv65BG
	8C2laA+6mL/+WPiLXKvVHenf8DkOdOk1ORSKvXNER39eY/VONAHDbZMAZPt21ZB1x9EeO647zgR
	f0nWu6pCsHemNtffvajSq50YruFwn5CLpmOsbk3t/87Q6XsEgPTpv3zYBR5Mp0L5X9Y272Go86O
	69EnqaPcyfO5uTrhtzeLs/AMBBUccq7EkBcQpfPn3aeuKpWB4YZGXPuXEZi/8zIJxlSMJPkQYaq
	lHYCGoxwK5i6Htc32J+4kUT5JgL61pBGtrnnEie72mXws8g0pN0tH2dFBUjz4Fv+BdJ8tkWBp1H
	C8M8KPbzX1G35sFS/
X-Received: by 2002:a05:6000:2301:b0:4f1:502c:cf73 with SMTP id ffacd0b85a97d-4f1502cd1a1mr29658584f8f.0.1798669865143;
        Wed, 30 Dec 2026 14:31:05 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7711293f8f.57.2026.12.30.14.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:04 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:42 +0100
Subject: [PATCH v2 07/15] clk: do not follow a reparented clock in
 clk_change_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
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
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JgZG3MPIzyje/8O7AN3Nl6OAwIv8FibaowT2WTLG9F8=;
 b=kA0DAAoWrRk/eyua5RcByyZiAGs1hhmiSPBeNvTPry/qzXOnl+fIEBCHpCCOw2TqDYGXaJKnp
 oh1BAAWCgAdFiEEfAt7F+4ZKvSalyzbrRk/eyua5RcFAms1hhkACgkQrRk/eyua5RcyEAD/UB7U
 DbsAMvad8s8eLeauSd7z/vQxcRnRf7GId8OP3aEA/1HCx+/aLNDlBytwc40pF2GxLXvK/Ev21sh
 3D9n4juoO
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Some providers change the topology or use the consumer API in .set_rate().
This is wrong, because the framework is walking the tree at that time.
clk_change_rate() uses a safe list walk to cope with them, as the clock it
handles may move.

The safe walk picks the next child before it handles the current one. This
breaks valid rate changes: if the next child is a mux that moves to its new
parent in the meantime, the walk follows it there and skips the remaining
children, which keep a stale rate. Pick the next child again after the
current one is handled.

This still fails if a provider makes both the current and the next child
move. The offending drivers need to be fixed. A plain list walk is enough
after that.

Fixes: 067bb1741c27 ("clk: prevent erronous parsing of children during rate change")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278502@kernel.org
Cc: <stable+noautosel@kernel.org> # not seen in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index dd86e078c12e..5f1c2a8ca3dd 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2549,14 +2549,21 @@ static void clk_change_rate(struct clk_core *core)
 		(void)clk_calc_new_rates(core, core->new_rate);
 
 	/*
-	 * Use safe iteration, as change_rate can actually swap parents
-	 * for certain clock types.
+	 * Use safe iteration, as some providers change the topology or use the
+	 * consumer API in .set_rate(), and may move the current child. This is
+	 * wrong: the framework is walking the tree. Without them, a plain walk is
+	 * enough.
 	 */
 	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
+
 		clk_change_rate(child);
+
+		/* The change may have moved the next child: pick it again */
+		if (child->parent == core)
+			tmp = child->child_node.next;
 	}
 
 	/* handle the new child who might not be in core->children yet */

-- 
2.53.0

