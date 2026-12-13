Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190296;
	b=DskegsQ5g/vvFnng5iyYGSci5yezlN8ofo1QDi0rdqAY8cJzCTe78yuWfoq5dFZ5HL3O
	 BlAVint1WDZECBud+F/mkgeUNeXVJ7twg4WORPcj2voLAcO6hYv7FL5uq6IrlzAhx95U4
	 Prn1kzzQ+ktyN3dUhD+s6oA0t84V8ghtE2YK3l+EzJW8Typgk52TXj7Lv4S1FtC7pf/xm
	 mX2iWEe9GzZp/SCqpyPO/a2UaqjThGPzV7CSAkuer42vHC9QZhvOEBWEoZyMasIwKX1aj
	 q3o6wNSnArLlKgxpIENVZ4PZmfM6LKQPCYIi/sur7cw8w+x83CrJ6Bg3wGQ9Wlh440w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
	b=hOqD2CQi9KOCdLymifvPE0fALaKF5jekmDeGVBJ+xmxQ7DqHPehStQi9yDOLpv7Ow/Io
	 nlXj5H3B870i6140+vU0GqAd0pnmWQh1Rp6CgOby1CY2XYF3XynFoXpj7hOtk3I2FfHnq
	 8e6I4POKHX18HZ4JR5Qs9+eVU7sSwYLdjWFUHI98Uum2ksNG9lDGPohuE0U7vGluoJB7X
	 rCfi+bsunH1oaYWFmOyTBHuJOA5GsME6iflTDlB8UJlajocVjZ+vRSoTRRZoaZ9bYByV3
	 UUy3+6ZXmEHp3ayZUlZ8A2NclXsxWy5VBAnQ4oe1m+UTyT4BK67J/0QRP/7evzeumqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXyoEHLA;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D60606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 19:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D60606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXyoEHLA
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so23600225e9.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 11:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190294; x=1797795094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=BXyoEHLAJJbgTtRqmODX0FTrHmdttq2S4AkGGWxI5l3MUcYPVMYc6RHyMUvduDpm8l
         LeAgShzyigUQLuMcqJc2hcGIFm+huUg3spUWc4muQX5IigJSDJIq6Buj5sdEF5CQiki7
         oKx12WTJQzNGK0gYAjQQPYwlQ08o3qN2AkGAMhQ4lweuaT/kvmxiaJgs1dL/WqSPrFrX
         kwmFSSNSsbajd/OGXorVxL+nQCLofrUuNpFg40117rJ3pBthWDIN1N5CJO8FL2U/Lqw+
         7XuLxDBg+0LS4iiJW0g9hBc/u9ViuoGvqkgm5Gy5/XQ6swe3oEf02HCln8bWelz+LDQP
         mcwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190294; x=1797795094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfFXhKyoHznzCwj/s+Z7m845civkydnP9R/zsnkjE8c=;
        b=T0DxoDdMfTX5eTMxk3uNxy8bsPmmphGAtct7rQq844yZj/YxkQV6SGQRCTHuy12sdj
         V0pPbBAdWP8fm7kaC9daO+kV6VfcREaiB/ujehe3ZFufvVofdq2Q+xmVnEmWGulRg5Fl
         YF1osJP3PL+BO3P911n0qPgwbhsPmSB9OTwPNhvRZWOTbP4vQaCDydu8xm9bjTVZ4bXf
         GoKT6YFzstNscpqV7xwY83qOyW7omUSkWbdbv9dkhOoq1nMPU758wudIQlFC1udMzb9b
         S/D0K+OkFWF49ZghwU1nJXHQiiAAO0VmkM7UUHacdvEC5/N0yoJ10qJAfpWBu4lhk26E
         Su1Q==
X-Forwarded-Encrypted: i=1; AL+hErEXZxTN6dBQBci0K6idphzxN2P+2ZQ26c3JZnN8gK9z13QFSGs/xvdbxsnybQm56nDSCNzwsIREdUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eLPUm/FlvkYtwog7VwKfSbMEjCAeudHszMMFNGdcG108r9rbk
	o9TCzY20pO1uWp9DnSXQyZwmEc2JxWDPLKPx+BSo7fC5F0aKGaLEgO2J
X-Gm-Gg: AZFdTZcEnHr+EyAPDFKYtmZ1UwOBsQ5OHJSTsHWg/6NWRpLJpmAGvHrtMyo4JBxgLkf
	PvIN0396IuT1W+61g44ByNUn3IzIh6kpADafIc8GHs1mFXC0MjzFIiKZbv+FHWC6Cpbv1WOvgJ3
	jBIQj8l63BDUEkVq00jIv33VOO8NDVxqG3c8UHtC1TaVHy+WKjSzJYHuduTIrA+vM1bzTLbMMm8
	bUv2HhldK9/9kNg+LUKzHWx30vMfeguwI/WVQllRp0ZBUFzQgXw+mrIGvAo40rwZ+RC+Tr/+U/1
	dqt21kLOPby2/s67JLxva0sH4jg+y8bbog4pEDZTchS9kuS9VO/9ep1Mq0vLjQf06kLSQC3bPm1
	nL43hYIuIlf5fnnzU1OJSwEwL8xbVumol5ZruCrd78UJSrfhdfqdeXg8SCMszkoVmeOLECLTfTO
	XI/iCgONkF4e2qloz+LZjXASpaIcJUkcfxgtE54nb/XLQrVzaezRxjzXs8Zz/8mNjpXBEmPnaEd
	7bLBHJyGPg3GHKLcxAVdOjVFCIb7r7g/5cfA9Lao0xDAn98nAhtKit0QmwK5DqNvciM12fjg6K0
	51ISzNNALDxe+ge2WNcXrB/C6Tz1X8oH0+KZq81BvmKZJwX24Qi6gqDVOsu2AG2USDkIpAYN9Zy
	YSyIO
X-Received: by 2002:a05:600c:4e15:b0:4bb:6814:738c with SMTP id 5b1f17b1804b1-4bc34d7c2a7mr72637075e9.22.1797190294149;
        Sun, 13 Dec 2026 11:31:34 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:33 -0800 (PST)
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
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 2/4] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Sun, 13 Dec 2026 21:31:25 +0200
Message-ID: <20261213193127.2934478-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213193127.2934478-1-eli.gavril@gmail.com>
References: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

HTE providers report timestamps only in their own counter's time, not in
CLOCK_REALTIME.

Add a realtime_ns member to struct hte_ts_data for the timestamp
correlated to CLOCK_REALTIME. A consumer requests it with the new
HTE_TS_REALTIME line flag, and the request fails with -EOPNOTSUPP unless
the provider lists the flag in the new supported_flags member of struct
hte_chip.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c   |  5 +++++
 include/linux/hte.h | 12 ++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index 0a11feaa7b8d..90918f9cdd71 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -377,6 +377,11 @@ static int __hte_req_ts(struct hte_ts_desc *desc, hte_ts_cb_t cb,
 		goto unlock;
 	}
 
+	if (desc->attr.flags & ~(HTE_EDGE_FLAGS | gdev->chip->supported_flags)) {
+		ret = -EOPNOTSUPP;
+		goto unlock;
+	}
+
 	ei->cb = cb;
 	ei->tcb = tcb;
 	if (tcb)
diff --git a/include/linux/hte.h b/include/linux/hte.h
index 1fcc293fb054..b2c396b9cb4c 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -16,14 +16,20 @@ struct of_phandle_args;
  * for example during request irq call.
  * @HTE_RISING_EDGE_TS: Rising edge.
  * @HTE_FALLING_EDGE_TS: Falling edge.
+ * @HTE_TS_REALTIME: Fill in &hte_ts_data.realtime_ns. The request fails with
+ * -EOPNOTSUPP if the provider does not set it in &hte_chip.supported_flags.
  *
  */
 enum hte_flag {
 	HTE_EDGE_NO_SETUP = 1U << 0,
 	HTE_RISING_EDGE_TS = 1U << 1,
 	HTE_FALLING_EDGE_TS = 1U << 2,
+	HTE_TS_REALTIME = 1U << 3,
 };
 
+#define HTE_EDGE_FLAGS \
+	(HTE_EDGE_NO_SETUP | HTE_RISING_EDGE_TS | HTE_FALLING_EDGE_TS)
+
 /**
  * enum hte_return - HTE subsystem return values used during callback.
  *
@@ -42,12 +48,16 @@ enum hte_return {
  *
  * @tsc: Timestamp value.
  * @seq: Sequence counter of the timestamps.
+ * @realtime_ns: Valid only if the consumer requested HTE_TS_REALTIME: the
+ * event time in CLOCK_REALTIME nanoseconds, or 0 if the provider could not
+ * correlate this event.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
+	u64 realtime_ns;
 	int raw_level;
 };
 
@@ -157,6 +167,7 @@ struct hte_ops {
  * @xlate_plat: Same as above but for the consumers with no DT node.
  * @match_from_linedata: Match HTE device using the line_data.
  * @of_hte_n_cells: Number of cells used to form the HTE specifier.
+ * @supported_flags: The non-edge flags that the provider supports.
  * @gdev: HTE subsystem abstract device, internal to the HTE subsystem.
  * @data: chip specific private data.
  */
@@ -173,6 +184,7 @@ struct hte_chip {
 	bool (*match_from_linedata)(const struct hte_chip *chip,
 				    const struct hte_ts_desc *hdesc);
 	u8 of_hte_n_cells;
+	unsigned long supported_flags;
 
 	struct hte_device *gdev;
 	void *data;
-- 
2.43.0

