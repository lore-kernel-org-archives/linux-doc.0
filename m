Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190298;
	b=WPUPJIXBxLl+zzPxDGeeUY7lC5AwP/8fMaGi9xMABIkrVaTCk9Io3Bqvua9liBBJYNIT
	 zoVkf/rjqMzC23MPQT0wSSK8ebxFw2uWsrjx9l9YiVm9/6LmdadFKIcDEojYnkzasE9xU
	 430QXBo5boKTdhgNoaX7XLpHBjXqSfqd2Dpf5Xr4JpkylwN5ATKHgOPpeWkHdKDwCBHR/
	 cH0OEU8Kh1N7hN4LfC8ZsBthQQcuAiBcPFrWcg6RizKmA49XzqxW/3IgV95YGrh6GEocE
	 mbC0/e+Z2Fm3Hmpan914FmW0NtzQNHquFWVUod5ENrofqnoJGnmeQbFfbp+lfeIZ24w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
	b=i08gXogWtpM0altfmtBYorVQKOyYY32HlLZFRVkWzjGVb/dlj9yKXX50OQ80SEhABYBy
	 x1jqbsPjmt9oCXDF6AXsRr3BsrF1S3h08JpyPvL2MjTZRfAM002ZG6eyzAiX6du/flH+g
	 n7DNxVQk3HcZAIs5rwG47bqwFjkFl7Fn2Kx+yjWLCgk+aT9caQEnZ0R4VQMmCRLCyPUC8
	 lGm5wFNLU+ksJbK2psgc5OBg97G8YdoYf8w19gGIlY+GEbqDfEZO1IFVmNZPlXbp65E9f
	 ucE6esR6P6YHUEjh3Kr7x8NhJVPh03p+xJ8enQ94uM3JarPSvu8RrVS/52Pm6YkWZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B315A606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B315A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ1+Dwlf
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so20278945e9.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 11:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190296; x=1797795096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=tJ1+Dwlf2J3BnVTfru/jOszTiApwRCWTVeDAXM6/6+Oh/kLv0nwM4XrPuBQIB3YU+M
         NOej+G+HDmwif3EEMdzdveXbODMrSeU3Hw+l71L2Yk6Rs2B4aLmljm7DzDrZhQDmd2Pq
         WoG2yDj7nGUDM3S6TlGfmbE+QBS1Zzk4vAhuh+xh1QCzGMq9yXepoABOFS1bWAS5Q90R
         /GluXcAiP4zRvua94L/LP0b006K6R++WY5lWv5RGxm0kkpnrX62cBP0qdY8wpvfuDrSf
         Ih0Jb0mXEb7ASraXNgdFLUK7h8gVgFFCGVDPMpd0QIDnPAX5fTQQkf/7VSE45CCEtoKw
         Cvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190296; x=1797795096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yqogdrfwaHhI7FdAAWCP7Qa9S/vMNdLt2CmGLSJxUxg=;
        b=M4NrK7WHV+d476LKDdIIP5up8BhtS3NoUaySbtmEcplIs+W5K6C4bEyC/7NSzFmgQS
         GWK4pY9vcIbFnJByY5xeU2iiZl/0Bs81q+uYi7SbcgZqbWg87gYgLJcmmvz56LuDtNd1
         fTog0l4sFnzSbWTZ7A2uKETtUt1Idp0axhoyC0vyeq7sr+blFPkpL5c+LC5C6dAW/qso
         7CsXr59pnEJy52ZxxPs6P660Ix7a9ph1u2b9+UPzkqR9a5jIlW6d2AIo+xoX09Z8JhVi
         T4FBU4VJuZc4urD9sM3xSsc7Pq64KBsFPEc6cVpx0sBY/c0c/+3qWvNtNv2/bdxYm9z7
         lXRQ==
X-Forwarded-Encrypted: i=1; AL+hErHFN0QLRPJba8T3c4sKXd9yN7EKUp7b96JuIXLs02jC53gxn1AsJ/GeWCAXX7whfEsFauY2ZWHzW6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Km0oxcEkUBDgqKwN3h9ZTGRmrcnB7sbvXfWp2ocMqH4BC60I0
	CEi9gGWYMoDKKfp5oR5b6o5Q5Axq+1iJKLvTB1uY5zhlQYxGl5CNRdg1
X-Gm-Gg: AZFdTZfL5pUwceypbWu1SvgPlQFjKU9AWuAGAVn5ZJgXGWO0MmiKJy7Jn65hTdl+PS9
	OeQz5pHLk3CdICyruU9V4xKSRLwIwCApO/8YchicP07dMKNUks6VnpEZflh2gU8UM1DYvI7Jw8x
	kWYOEWVHbSa0+qdbwbcCmDATi2wIa+VQd+uKiHls/moUHvbEyPqi+3CFYt7/jZM7UKA+rfmWc8R
	fxVkfEZSUSm52EDUxi/kgCOlxhaDxYIdlixOk+di6OpL4ZCFUEyqOtR8gRMsm68YjOPYYDaUYTe
	OTHYRquML7FS1guVdr4WL7To73PVXnLM7Au9QHYjCzgg431I53nQaQqzS1WXnHMEATvvkaf7Lzw
	F4zwIDv+zvSC1A5CuscfxP2sBLoNASI6VpFMr0ZdDEPd06lSi6sEFXYs1Dh9XOlYxbVsZTPRN85
	ZdJDROXFd07Lfj8nwjqAh5yUbAL1QceCnG1jZyAB2pVmfIkVafhj2kYEl7N0mLnHQ9ovA7rKvfG
	sjjtAZlnQm1u2kcAF06AcvbVoxDk/IWX8f8Rnm8KK7gOdz5GKLyIOE9DZ6T5iNMudpa2h5gx3U2
	3s3yj8gu7z2Ze9r/2fYoh/PD6gvbUtpPhYw+QpEpooR8VZXO3FMHpKllmqHv8jfrU+ZuOVCfvAt
	tQJzc
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd83486547mr5490425e9.25.1797190296119;
        Sun, 13 Dec 2026 11:31:36 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:35 -0800 (PST)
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
Subject: [PATCH v2 3/4] hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
Date: Sun, 13 Dec 2026 21:31:26 +0200
Message-ID: <20261213193127.2934478-4-eli.gavril@gmail.com>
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

The GTE timestamps edges in system counter time only, not in
CLOCK_REALTIME.

For lines that request HTE_TS_REALTIME, take a CLOCK_REALTIME snapshot
in the GTE interrupt and subtract the time since the edge to fill in
realtime_ns.

This needs the arch_sys_counter clocksource, which reads the same
counter as the GTE. Without it the request fails with -EOPNOTSUPP, and
an open request gets realtime_ns 0 while another clocksource is in use.
Only the GPIO GTE supports the flag.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 Documentation/driver-api/hte/tegra-hte.rst |  7 ++++++
 drivers/hte/hte-tegra194.c                 | 28 ++++++++++++++++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/hte/tegra-hte.rst b/Documentation/driver-api/hte/tegra-hte.rst
index 85e654772782..9b9afb1fd9f2 100644
--- a/Documentation/driver-api/hte/tegra-hte.rst
+++ b/Documentation/driver-api/hte/tegra-hte.rst
@@ -31,6 +31,13 @@ For userspace consumers, GPIO_V2_LINE_FLAG_EVENT_CLOCK_HTE flag must be
 specified during IOCTL calls. Refer to ``tools/gpio/gpio-event-mon.c``, which
 returns the timestamp in nanoseconds.
 
+A consumer can also request HTE_TS_REALTIME to get each timestamp converted
+to CLOCK_REALTIME in hte_ts_data.realtime_ns. The conversion requires the
+current kernel clocksource to be arch_sys_counter, because it counts the same
+TSC that the GTE uses for its timestamps. If another clocksource is in use,
+the request fails with -EOPNOTSUPP. If the clocksource changes after the
+request, realtime_ns is 0.
+
 LIC (Legacy Interrupt Controller) IRQ GTE
 -----------------------------------------
 
diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index a2d17590400f..8a6b917fb7e1 100644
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
@@ -653,6 +654,13 @@ static int tegra_hte_disable(struct hte_chip *chip, u32 line_id)
 	return tegra_hte_en_dis_common(chip, line_id, false);
 }
 
+/* Usable only while the clocksource is the counter the GTE timestamps with. */
+static bool tegra_hte_snapshot(struct system_time_snapshot *snap)
+{
+	ktime_get_snapshot_id(CLOCK_REALTIME, snap);
+	return snap->valid && snap->cs_id == CSID_ARM_ARCH_COUNTER;
+}
+
 static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 			     u32 line_id)
 {
@@ -667,11 +675,17 @@ static int tegra_hte_request(struct hte_chip *chip, struct hte_ts_desc *desc,
 	attr = &desc->attr;
 
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		struct system_time_snapshot snap;
+
 		if (!attr->line_data)
 			return -EINVAL;
 
+		if ((attr->flags & HTE_TS_REALTIME) && !tegra_hte_snapshot(&snap))
+			return -EOPNOTSUPP;
+
+		/* the GPIO driver takes only edge flags */
 		ret = gpiod_enable_hw_timestamp_ns(attr->line_data,
-						   attr->flags);
+						   attr->flags & HTE_EDGE_FLAGS);
 		if (ret)
 			return ret;
 
@@ -705,7 +719,8 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
 		/* capture has stopped: forget the line even if this fails */
 		gpiod_disable_hw_timestamp_ns(attr->line_data,
-					      gs->line_data[line_id].flags);
+					      gs->line_data[line_id].flags &
+					      HTE_EDGE_FLAGS);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
@@ -745,6 +760,7 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 	u32 tsh, tsl, src, pv, cv, acv, slice, bit_index, line_id;
 	u64 tsc;
 	u8 tsc_ns_shift;
+	struct system_time_snapshot snap;
 	struct hte_ts_data el;
 
 	tsc_ns_shift = __builtin_ctz(gs->prov_data->tsc_clkrate_ns);
@@ -771,6 +787,12 @@ static void tegra_hte_read_fifo(struct tegra_hte_soc *gs)
 				continue;
 			el.tsc = tsc << tsc_ns_shift;
 			el.raw_level = tegra_hte_get_level(gs, line_id);
+			el.realtime_ns = 0;
+			if (gs->line_data &&
+			    (gs->line_data[line_id].flags & HTE_TS_REALTIME) &&
+			    tegra_hte_snapshot(&snap))
+				el.realtime_ns = ktime_to_ns(snap.systime) -
+					((snap.cycles << tsc_ns_shift) - el.tsc);
 			hte_push_ts_ns(gs->chip, line_id, &el);
 		}
 		tegra_hte_writel(gs, HTE_TECMD, HTE_TECMD_CMD_POP);
@@ -899,6 +921,8 @@ static int tegra_hte_probe(struct platform_device *pdev)
 		if (!hte_dev->line_data)
 			return -ENOMEM;
 
+		gc->supported_flags = HTE_TS_REALTIME;
+
 		gc->match_from_linedata = tegra_hte_match_from_linedata;
 
 		if (of_device_is_compatible(dev->of_node,
-- 
2.43.0

