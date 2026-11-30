Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048685;
	b=Z7hqSRGse+H/0J7yW2Y/BxyyEXHEDx0I9ia4mDQYmm9FmJRwHFl6v8Wpdt9FhfUxQiFq
	 bKMyopfhWnaq130lwm0BLQiWM0H9EXWW9tusehP1lWFZ7gIOpNVLfp3d9y2k/X9kDlEip
	 E/ChOsrN8IGNtvJquktT4W9lectpckkQ29kTjviTn4qh368ruuf7pCpF0tbHhJ4vaOVYJ
	 60Vc0K0rzIBhXKtmX/63RCGdD+KMCrdo0b0D/D+WxIQcM8ZARKA1lLsf3NU/6IJcpjtvT
	 zCTTKnKt0zG9++AKlY3J5crZVtszFMZR6RA+eX00LSgQoE8PvuuxK0IEXaGXt6XC1mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
	b=lDYnN8nhmz5CaVtKEjcImT7C9aZnELiIrLTHoTivsOUIi4NJclYpyYVbVBd0p0SwoDKu
	 XwU1mDAMOTiqwdaKw+SObnwOjaB8loFHBowMtPgTiNHxdOko/NI1HyuKGOyqiymDHaDoN
	 efAJbEguI5BsvWrmWSysDSJ5Sg3IHE0obss9gLAtGyfJnaaETn152MvViv7D6BJNzQYw9
	 SLITuNHGU3oTWb/+PnKlAvM2TxqKgc7yYllJtBHF9OvvjzuYkAQWiyACs29tzUqJoRzPE
	 a/m+C4bk4abtQZSjBwoecAyZK5G7glSAogPr+jQZDDK5mLB5F8K603YhPCvSx07G8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85FA606A320
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=My91wg4k
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8914944f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048683; x=1796653483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=My91wg4kbMdBjn2sVl3gPHijmuXZP1aQKJgbmS6pyPJp6UlDmOLsOHGnes5IjTzTUl
         GXpgvvgzNVjlddz8RGBWUGiHrWLA/h7izLjHNURP5ygyRflrCIHS+moJ6J0o1vmpnzoD
         5JuoZmFlwgWb4ndNQwY9VJ7Q+o0sabWsqJFNj6ypc0g/1AKoC0b2h+nGuLJT8qBQXvT4
         boo6fZGwLPVy7l3gRKVE00U99t0pbw3OUpJUcHwbfAw7dYVkQQq9bKqDm4BCXTLRTLZF
         f6Z1LJ6h0tFomQAZ8DBkBI8rKC7nORrEAjTJDbVBn+qjnTmuHbUb87tb82JOa2sBgRRI
         M9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048683; x=1796653483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQq88/AUtrOc9JQYSoIAY+whT+K4r0GKn6Zii5RMWNw=;
        b=12mO2YGHodaOQ6eJIw2wR3b2fvniU0c7aZO9ReRxvn+f5MEVmHPH6y2fcFscPFXwGT
         1NcpxDmg4Xs7BrDz8YW5H+0lahbtREj+ePbCz9o8GqaJkO4cm67qCkqxQik/7z8saGrC
         7ZpvxXa7lkkC0zFIv6PkIR+1DBRhNcxiSrNTTFX7qLgjWRkvf8EdQHOqMq0pAxybGE6n
         5c0NcVlTbpH5VuzUlHamg95oKyj/pMFFufg47BNPjPqJXnV+bqXIhIednP1kcG22EMdM
         OVeruzTDWxVdE8ojOSlIBjV1FUqLUrn7nm0u4ma9+QMW+mJas2v8lFKS/5dwerUIvL0d
         FEIg==
X-Forwarded-Encrypted: i=1; AL+hErE+JPzh6KOV8aSTBtbyH7aFlklv3nazBu3zENmvwiXMdfYFBVusAliRVHnmDCT/u9CHtAlwoxdNkLU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UYtlcRlX302QU0cu1kcsZ0or9PDk2BzqYbewoDP/cgS3RWCrQ
	7QY6SMm7oCX+ciAzlESroLsqnWjaBD3q6f4SnHxV90HYF9exruXLw7e6
X-Gm-Gg: AZFdTZf/3RQmEwtTrXzvpUj10HUi74d0on8Q7jSYtKde/ZpO9I38grcqrL3uAYIf+1f
	nddoZujDjMH3GBGLqYBz9qOGQBv1dYkwC8vwBVjWD8wSAkSUczlPWCQIl1BFh+epiV1qKoqteGV
	msW4h+uMKYmlIXMcAKmftsbidSxsoPT9uR9j7RXH3msde2VXtMnPjDD9Cnt8cE7lTvEJkNsxxm4
	O1susM1fgFG2OP1+qajXFG8QPLEuB2F0sSZ/tbLrsf7JdMgW00ZqfbBoP9FhcZ/czmaroEjv11K
	Ao0RZAWtJwJqvrCtmJLHreuaeYK5alqihYiqbuoWIfFD7JZgH7g0ZA87R8f32CVws0t+62v8fFd
	cpzvQRdNnS0M6BBCuVorrT24hvXK0RuVqedvl7jemF3eVkbRwtB0DTMweuV1JRfE6FHpzkh91+1
	WIHEhH7m40JkTfdEYHJYXKkUCs+ASgGA8WHOdaB8sqW5lN5QjSYLbG3+tPaA4N4ubm0FtHluM23
	rj9rPwajl7iFMewR3sHAMGy+9CHsIpaS4woRpPTK2u+TXlMnGwdRlCk5GrPS81uGu8+rZjAVepn
	NhQFTjgXvCWO3q+AEgMXDAEGZwUB1j+X/dy/oTSNJA==
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4abb18cbe2cmr65427289f8f.27.1796048683381;
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:43 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 2/3] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Mon, 30 Nov 2026 16:24:34 +0200
Message-ID: <20261130142435.1292201-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

The GTE timestamps with the arch counter, which also backs the
arm_arch_timer clocksource. Take one ktime_get_snapshot_id() per FIFO
entry and subtract the time since the captured edge to fill in
realtime_ns. A single snapshot gives the counter value and
CLOCK_REALTIME from the same read, so no gap between two reads biases
the result.

Leave realtime_ns 0 when the snapshot is invalid or the arch timer is
not the clocksource, as its cycles are then in other units.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index dea5f9e79005..72ae7bbbb295 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -14,6 +14,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/hte.h>
+#include <linux/timekeeping.h>
 #include <linux/uaccess.h>
 #include <linux/gpio/driver.h>
 #include <linux/gpio/consumer.h>
@@ -722,6 +723,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -739,10 +741,18 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 		pv = tegra_hte_readl(gs, HTE_TEPCV);
 		cv = tegra_hte_readl(gs, HTE_TECCV);
 		acv = pv ^ cv;
+
+		el.tsc = tsc << tsc_ns_shift;
+		ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
+		if (snap.valid && snap.cs_id == CSID_ARM_ARCH_COUNTER)
+			el.realtime_ns = ktime_to_ns(snap.systime) -
+				(((u64)snap.cycles << tsc_ns_shift) - el.tsc);
+		else
+			el.realtime_ns = 0;
+
 		while (acv) {
 			bit_index = __builtin_ctz(acv);
 			line_id = bit_index + (slice << 5);
-			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 			acv &= ~BIT(bit_index);
-- 
2.43.0

