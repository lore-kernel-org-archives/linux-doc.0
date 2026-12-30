Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599803;
	b=0VZyp/wD8SvaELCVHupu1A8/dJYKxpfJat7tIPUSPUmcfE3NmwoWS9D0dxpe28Iy1JTT
	 GxK8deCeo7Sl+6FCJz4xLHW5LwJQqsrD6ylCnF5urkkaa+1BBvcSm5GllMfpDujvOSC3G
	 k6Mfr1pjNLvAPEzt1Fs44hMyiEOb95sZJDbUczIpQ8rPNN6s2eUwaBxI57F5b8ocbG/xi
	 hO3vJ4/AWR5oD4mwz6MYZ/Kx9AR/ridfOczPejtSlEwTPXkMQgLoxHOmWJzA+qo5EG3wt
	 eTcezgVEjRJfBrYysM/2zJH8KzW6Up14QLEK6ExhlbQZFDpOT1HL+a9MeYNyOWiVfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BQYB3JfWMbzYIS3M7xpzKSGrOSHxEAFsSKth3uSSlsg=;
	b=4LCiPHj8fREtPYL7LiGOnmZZINy2oF+VFYM8PmT+35uMMnPsrHprgz/lw8wCypBT0Zwi
	 QQ24GmMDTrgFDMD81DWVQXdr5gRtC7rPvGVOuOXc4WFmkNvwpGaG4uhsl8TkbAK26Ru3v
	 GHghmnTkr/d9rRLoVNRmLt8UVsOW3IR7Ba9xU4RLyYKBKcI456Te3VeTdXYlpRumEqWd9
	 4Lx/mbhNYowW90zpjB32P5Bnjkj8V7wSPqj6q6/Noin19APyVo/DlZjMugiUc526qicwb
	 kQjoc/hGf9b3524S+Gp//Ic/B+D1qdAilDR5a+vEFJSDx2n9qn/D9QxiS+x+fTkAUAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QGtpuds/";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E753606A31F
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 03:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E753606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGtpuds/
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so7177332b3a.0
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 19:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599803; x=1799204603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQYB3JfWMbzYIS3M7xpzKSGrOSHxEAFsSKth3uSSlsg=;
        b=QGtpuds/TOVjenqbDPdpneLEtEoVby1uPeDWLn4er+jPblEGgjQ1U7gRxOyV3MgOI9
         wrqN6A4bMikw9HVT9m9Dr7jf16VUfu+qI026SIXfogvmSRjM/kQE1ZXIwhdnNpu7FlfY
         /GdCzSejhchSdMnnni54shOQ9DDQcKuK2acd6CzUqPxWwO7on70JCyAr2gVr2P3bj04i
         PBBZMseK2enaLGu0W7nhBje9JP/WL+Yi7n3kClDIlx83+wfHr2Rg5JKrSSgYdrD5J5AD
         sXT5+t5cXsurHGI83pBU2FNCBhPukryc1YV5QRPfCklmrQ52Hm9Ke0Tq5e7ZJnSEc6V5
         ROdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599803; x=1799204603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQYB3JfWMbzYIS3M7xpzKSGrOSHxEAFsSKth3uSSlsg=;
        b=bkd/bNpws3p0N4E8Lu3VsmT89OsxiW5+Q7EpNn0EGke+bDJO/M8Dt913GtrznLXmKj
         QFwzRxcXHquGEvNC4vLSnV41vP/UxisUPRJXeUPzsv5+cwMCAmrzIIxHaWzWU6JtNSth
         mfhT1qr3v+XJH4nIrtnvASHmdyQcwJ05GAvujLp8GHoWaUauaJBk+OlbQDeL9v44cn/S
         1gF/Do2lOaSctLIsxhtix2L5BBHpRafY/VhrbE0VM15k5scfWKTEI8NFssJZ4CNAvpMs
         hHjZpn6zuCERLaje8YM699YZlq3K6MZ+6My20WlxYS30E2IQ1svoUGMbeCBSPm6t8cVI
         B8eQ==
X-Forwarded-Encrypted: i=1; AL+hErHjQ/ImO/FvHhAFZ6fO9p20r77jfKeF8QoeRU7jSlhwe1WZKPXwR2q4puyGwq7fO5EYCrEV8PqdD9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHp6zowKohoNrMichm0DpnBQG4Lkt5e06K+wi4RPWc4d0auJBH
	0DIoJ/J+w4ndhFDCpWQRbYaQAlTbYy6cnS+1EfPeORVZLzYoXvJu6jba
X-Gm-Gg: AZFdTZeWz1KbOOmtG5LSQd1FKgrkKkEW5M3Fb1h8libye4+JXepzrSNJw/D04xt6Y0L
	N0VSc+/zZ0WCSMU5gbY5Mu/A+EJjcc5mY6tuwjiKY5cFcQw3fCyK/luo+3qALuha0A0jP5W+S9f
	7yzMIs3WqRUhmUBINbDWAYrz7qBk00lej5b3nCJskek4mUFjOxZ14/ZeF4AdoRInGIbjVPpd1am
	2SKJU5ygdNdjVkot7gXXKU4h5ujHx6aa69sfp1j9ZsMZJ6ZnYYfqUeuzwC8kwQQubAmqEFrawmW
	6XwSrTkvgtYzDvsCzG7CrEwaSF/c5si6WVbvpDoQZ+ubAfrviRsT85X+DbUoN3HP3yFO0eaqxC3
	o76K5yZMI38mmrITvao6J1M7SeGBJPUWHGJa7a5pxSCY9Qi3cyJuqXcIzdAqL3cm5jfT0UaCPc1
	bf7c5BtabgssJqx3bLuxBT7PdxfaClmWGq9p+ZDvlh/za0v8WN3Am+plC5qg8M2S61PcdAfmr8V
	PVUJoY8BSAlU4gOmBmuFwRSWiEc3vs6LQjqQtWA8D0t4ZkKvzQwnyCdNdBaT4FoZCY3rKiz1LRk
	TuX7gL9QRYVrSCCOdR8lW1hLH/CuntKviFBPmO5djIZQHwvG23LibA==
X-Received: by 2002:a05:6a00:4f93:b0:879:2178:b312 with SMTP id d2e1a72fcca58-8f274dca539mr19183440b3a.21.1798599802645;
        Tue, 29 Dec 2026 19:03:22 -0800 (PST)
Received: from celestia ([2402:1980:846:e5c8:7b96:8583:f824:fb9e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm23458473b3a.0.2026.12.29.19.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:03:22 -0800 (PST)
From: Liew Rui Yan <aethernet65535@gmail.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Liew Rui Yan <aethernet65535@gmail.com>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH] mm/zsmalloc: show objs_per_zspage in class stats
Date: Wed, 30 Dec 2026 11:02:30 +0800
Message-ID: <20261230030253.658145-1-aethernet65535@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A huge class is identified by pages_per_zspage and objs_per_zspage both
being 1.  The classes debugfs file only shows the former.  Print the
latter as well so the huge class boundary is visible without deriving it
from size and PAGE_SIZE.

Also update Documentation/mm/zsmalloc.rst.

Signed-off-by: Liew Rui Yan <aethernet65535@gmail.com>
---

objs_per_zspage can be calculated using only the original output
parameters - all we need is the device's PAGE_SIZE.

    objs_per_zspage = (pages_per_zspage * PAGE_SIZE) / size

This patch shows this value directly.

---
 Documentation/mm/zsmalloc.rst | 10 ++++++----
 mm/zsmalloc.c                 | 12 ++++++------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/Documentation/mm/zsmalloc.rst b/Documentation/mm/zsmalloc.rst
index 8132cd70a61f..178cd8b74c02 100644
--- a/Documentation/mm/zsmalloc.rst
+++ b/Documentation/mm/zsmalloc.rst
@@ -42,12 +42,12 @@ With CONFIG_DEBUG_FS, we could see zsmalloc internal information via
 
  # cat /sys/kernel/debug/zsmalloc/zram0/classes
 
- class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used pages_used pages_per_zspage freeable
+ class  size       10%       20%       30%       40%       50%       60%       70%       80%       90%       99%      100% obj_allocated   obj_used  objs_per_zspage pages_used pages_per_zspage freeable
     ...
     ...
-    30   512         0        12         4         1         0         1         0         0         1         0       414          3464       3346        433                1       14
-    31   528         2         7         2         2         1         0         1         0         0         2       117          4154       3793        536                4       44
-    32   544         6         3         4         1         2         1         0         0         0         1       260          4170       3965        556                2       26
+    30   512         0         0         0         0         0         0         0         0         0         0         0             0          0                8          0                1        0
+    31   528         0         0         0         0         0         0         0         0         0         0         0             0          0               31          0                4        0
+    32   544         0         0         0         0         0         0         0         0         0         0         0             0          0               15          0                2        0
     ...
     ...
 
@@ -82,6 +82,8 @@ obj_allocated
 	the number of objects allocated
 obj_used
 	the number of objects allocated to the user
+objs_per_zspage
+	the number of objects to make a zspage
 pages_used
 	the number of pages allocated for the class
 pages_per_zspage
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index d055dc1d07ef..e2cdc1553e6c 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -587,11 +587,11 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 	unsigned long total_freeable = 0;
 	unsigned long inuse_totals[NR_FULLNESS_GROUPS] = {0, };
 
-	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %10s %16s %8s\n",
+	seq_printf(s, " %5s %5s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s %13s %10s %16s %10s %16s %8s\n",
 			"class", "size", "10%", "20%", "30%", "40%",
 			"50%", "60%", "70%", "80%", "90%", "99%", "100%",
-			"obj_allocated", "obj_used", "pages_used",
-			"pages_per_zspage", "freeable");
+			"obj_allocated", "obj_used", "objs_per_zspage",
+			"pages_used", "pages_per_zspage", "freeable");
 
 	for (i = 0; i < ZS_SIZE_CLASSES; i++) {
 
@@ -617,9 +617,9 @@ static int zs_stats_size_show(struct seq_file *s, void *v)
 		pages_used = obj_allocated / objs_per_zspage *
 				class->pages_per_zspage;
 
-		seq_printf(s, "%13lu %10lu %10lu %16d %8lu\n",
-			   obj_allocated, obj_used, pages_used,
-			   class->pages_per_zspage, freeable);
+		seq_printf(s, "%13lu %10lu %16d %10lu %16d %8lu\n",
+			   obj_allocated, obj_used, class->objs_per_zspage,
+			   pages_used, class->pages_per_zspage, freeable);
 
 		total_objs += obj_allocated;
 		total_used_objs += obj_used;
-- 
2.98.0

