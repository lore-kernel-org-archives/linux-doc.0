Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839940;
	b=iCKdmMrvH0PZJFl51kVc0bn7cdncvl5+k2i+ttxybiS5mzlV/TU+pTD9tl12wSN8x2Be
	 c5zQ81PB76NiGFjxAUGUgBvWpbgJ/LVdPL7DRAbKZehRxlh7xTZUV86URTBj6HKD3WyrB
	 UqlUyWufUhHyA79QX3+ndFAIcRhpwg2XQogQnAk/qfFPJEPlNnbtOndqUfQ9HBPw4IXsW
	 G1OIXLt7vfiwVehHuhp0sxNRpIeDXUxSa2ERRPIAUmSZDgGjLrpcOcTyp+apyc1pSwrdy
	 wDW8Fq2Q4PPefssPgfu9mBPv8M0yBp0AdMkHtvJFh3ChOUHGr0LBKcPYgPZ9N8fV5Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
	b=mFKqtpVlcGFR8VGaAgt/Rsbr9XrOlFszylFmED4RWq2xA+RymS4F94APP9/FAiLZeO0u
	 GDfvvLhI56AuB6glOiWeG2YdWHfs7N/26ERG6tJpNS2fYn/dMbcc9L+ShoRhzzrn0iYsu
	 rC9C3KIm1vDA/VISiWltxuYQrM7kUvbjbCo+wSyqYw5oxiuHocIFu2lgmIxeefmk6XMi3
	 GmdHm/3Dt9sIXm7s25mX8xC4u2MFhKDoK1lrELes6yfMXHSDqy/x499yL844MhKqvppRZ
	 UfoRq/4Jwr8uk5yEhkkYwbIe754Qg1rwjoJS+6h7OIYeCV8G3hU5PGYMxEloblBxobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z23QmQK/";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D160C606A323
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 18:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D160C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z23QmQK/
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso8703215ad.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 10:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839939; x=1797444739; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=z23QmQK/NF1kI1+kYkDIy7N9pGlWNR+DKL6iistXDfHhUdVuPt7DfYr96spJSoU8Sy
         94mihQxO04vDTSRsQNhsDiJvT9iC6l/1lmr5na5jFllZNEATCp5RreHSnCLpd8Btu7kv
         1a4hIie35wHCIq/nBwEYGOqGeebPSzPoHW9gaJMOOGvnJFEmTWscjKNrV0M27uoU9rik
         wCSLO+osx6rmCfcEDabyp1X6B87EVcGWqqaLEsbWXIJ1/u7J76c4yfwAVU8a38KyJxCZ
         kxcssgujulnyz6p/861ZQYJCVd7zXQ25ATq8GK2YT3EAw2BxKfoKU5ob0UBsidvOFquQ
         +cRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839939; x=1797444739;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RoMt8NA02y3fdYf4YM3U6/pcJEs6xzFp3SdLP7a57v4=;
        b=uHR42S/ym2tbsEJ6QGZdR/4MkzBfuRcENRkGUsrUheLgGxa1+AkDBL/3vfYQxoPRPi
         R2saa9oCeKqM9u8qZ9vc1iteavYLCpu+clQXAiKTNJPUX1ffgnIN7vUG5d8HgRzrYcmJ
         uXXNm583KlKJdMD0hqdi1o/uRNoSTTybUHyfYH95sDCFBz/92mQoGhlRHc2+LOXbZqfb
         5nh9wewKiiXrxIXw32sCAcH8Z0vFgagnCus5B1RFPJEcdMN4YoTYj0J2TRO9C+GG8MJA
         xY63b2L3DhvXyxIou0Z6YshmOT6vH0DorQbv6fm5SchIksNbnckyvwBeJzDYy0ZkMWt/
         FlgQ==
X-Forwarded-Encrypted: i=1; AL+hErEbVyZt361IOXz5EPjJn3j09lus1tk0EacKEAT94WhFDgLwpyNHl6D4KzIh10ICaA6QzQGXGwghHbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcGxRILm9sDnbDOvSXNJWp+ZBMp79wq1Y3ZXv7lplW0YdWqIOa
	qUPaMDkFl2bWXVlYlbRhxgcyJ/uVibzJkD3r7V9WZgGTK+Q9/T9uetsU
X-Gm-Gg: AZFdTZdfJuAYBJxyFDKySbxcTaPkb1fYltFdso0jilvhHiFA4dFvkkQofEDxN35OPfV
	wQP4X6LPrSmkYV4+B66r5/wE6D3QopGKx5T7gx0h0XCuH9Bw1hvjc4zUqkJTt9trn2FACh5zBXo
	yic6psPMWxTvtCElHXTSZMYK/Kx1epK84X1l8RwcqyNhy2Vi18CiJ3oqJMEo7vY8I68CdSUOVlF
	VptJFf31Tg0P/jUlqYNXapnnbRY9v0zlszv6rv0yg4rFYIQ7ZPGa1m2/GxGSRyNx9Eo05pOiRr0
	HLl2XUd6njx61uSN8fIZHRZ3GobnSo6Vqr33azOD35kB15EgvAex1o4drLMsXYt59Un6tq1kJ8g
	xo7RwBJdIy70FTQtbsqORPx+U6fLdmv0PucrnktXkff8z0/756tMOOQCTgtk4QlHEi0shdZX6fa
	q/pyxV2bkH62MVv/9cCxN4eOfmw2tEKU0a9z9+DESsaHSQK+7wcyPpe4JLC6qBiRcaQkzcluqJT
	oenxGFBwnh1xlLauGxfb91bjR4M5XqNxMRHFZXknnHpaYun2thwhWdaEN6vLBHWAJMlEqJGuBam
	u1aDL23MoK6nODXr/N20PZ0LAl5bn78uBuUT8ZnqHuHjlYWo66Ocf6w9t/9g+/EdRuQvRCd2S+X
	K9J6sGwdiagQIhabsZdsfAqU11CEbrGQN3R0pvFnalZyCXGi5z1tdHYO+h8VEUZc=
X-Received: by 2002:a17:903:15c7:b0:2ef:e25e:e13c with SMTP id d9443c01a7336-2f42c34a4ccmr38929285ad.5.1796839938939;
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm22260785ad.27.2026.12.09.10.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:12:18 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 05:05:44 +1100
Subject: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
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
Message-Id: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6DIBCF4Vcxs+6kXlJa+ypNF4ADTiNoQEkT4
 7sX6vI/Ofl2iBSYIjyrHQIljjz7HM2lAj1Kbwl5yA1t3YqmbWp0DgfpZo9Sr5wIDU8rBXR2Chv
 2qhN1d+u1uD8gE0sgw98//3qfHTf1Ib0WszyUjIQqSK/HMjl3PSVjMfVwHD9ZmztqoQAAAA==
X-Change-ID: 20261210-mm-damon-active-filter-mglru-9b360359c678
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>, sashiko-reviews@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Kairui Song <kasong@tencent.com>, sashiko-bot@kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, Yu Zhao <yuzhao@google.com>, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org
X-Mailer: b4 0.16.0

Both the active probe filter and the DAMOS active filter test PG_active.
MGLRU clears that bit when it adds a folio to a generation, so both
filters miss folios that MGLRU counts as active.

Use the same reference count test as MGLRU's active page accounting for
folios on a generation list and use PG_active for folios on the classic
LRU. Test list membership, generation and references in one flags
snapshot so a runtime LRU switch cannot mix the two representations.
Skip isolated folios, which can retain PG_active for putback.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Reported for the active probe series:
Link: https://lore.kernel.org/r/179649087812.104716.470941636811035781.b4-reply@b4

Depends on MGLRU-FG v9 in mm-unstable.
---
 mm/damon/ops-common.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..da63f23ad1e1 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -5,6 +5,7 @@
 
 #include <linux/hugetlb.h>
 #include <linux/migrate.h>
+#include <linux/mm_inline.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -373,6 +374,20 @@ bool damon_folio_young(struct folio *folio)
 	return accessed;
 }
 
+static bool damon_folio_active(const struct folio *folio)
+{
+	unsigned long flags = READ_ONCE(*const_folio_flags(folio, 0));
+
+	/* An isolated folio can retain PG_active for putback. */
+	if (!(flags & BIT(PG_lru)))
+		return false;
+#ifdef CONFIG_LRU_GEN
+	if (lru_get_gen_flags(flags) >= 0)
+		return lru_refs_is_active(lru_get_refs_flags(flags));
+#endif
+	return flags & BIT(PG_active);
+}
+
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 {
 	bool matched = false;
@@ -384,7 +399,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 		matched = folio_test_anon(folio);
 		break;
 	case DAMOS_FILTER_TYPE_ACTIVE:
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	case DAMOS_FILTER_TYPE_MEMCG:
 		rcu_read_lock();
@@ -596,7 +611,7 @@ bool damon_ops_filter_match(struct damon_filter *filter, struct folio *folio)
 			matched = false;
 			break;
 		}
-		matched = folio_test_active(folio);
+		matched = damon_folio_active(folio);
 		break;
 	default:
 		break;

---
base-commit: adde64498788d76116b75a020aa7c0f8a58327f6
change-id: 20261210-mm-damon-active-filter-mglru-9b360359c678

-- 
Aveline Noir <jm5905938@gmail.com>

