Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043362;
	b=2Y14fYkmL8968HoPfBK2UmyJI/RmCjRqjeo5axqAH1MskS/MGcfLn+nKzZxdfSJBzr1o
	 ymY++ZoeNCloRACB2PAl26J8BG5/0NPSMukZ5wFo/5QyOXn1vb0xHv1ItFj4tw12js/3+
	 bzAU0aGzZ3zvdQZtf0mNNlx/mvtfhWqwurbIreSzRyeIL+6BWL1Hj6tNGMQRPJpxR+zxE
	 zeW9Bmf9ZgUNVAkuIWkN6jatqqGYhr91/p60DhNLE0D2cHYnpv/XITtQsTegkaJYIKB9W
	 oZgJZ+HkkQ9z2jKcYoufNWaBglohrxKh5xiod3k0HWfwzV8g3qnlS08I4iYvVS9PLBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
	b=Gg3NVJf8x0dvrmRnHMIw5IpZBA1QMeX6DEwkt7VTsLXhhW6jFOYzhIcWWpJbh7+SVZ9/
	 j7DmBONdKlShW2SgXnKJv9Bbwl7GCT0fFEHJ/FCdC5hXfJXcj6G4sN18Gi/cHzbcED2i6
	 PT+64pvT7fHHseSeLEI1baDAXo7ifnOJ+b/N8odSIs69QgEyC2zPb0+0Itf3kKvC6UM+D
	 DPSewflhkXJf/ymKHEJVU2nHe8DNjK/c9zj/WaxhJoVXFBxPP/NXXhwmOg768AUcnby/o
	 rnErr2/RVv47FmtXLjnyp/Sn+6sLWIWYgc008gS/h0YehMRO2B+2lBI9BYpQzrWnU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gy11ywmb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB73606A33C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB73606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Gy11ywmb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45897715e9.2
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043360; x=1796648160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=Gy11ywmb6DfqqWC8XR2qvfDqgiYoeiv+LdzDXdnTFFh57WzJ0A/mkq1O42hNeMPwF9
         d6dnTm+Ww23LkpBdA0GVbzV6E80JdZ87S7y3N4AzPNFvKaKtp5pplBOV98mRbSptSCyr
         tzD3mDhNyJ7eDm3tFumF4KssCrXv/SELr1bNk0KijH0TtaYbbUcwDYxGHKqy0wBxWa6R
         egWxXySChOZJbY4s2jk26RltwTcv6S+D78NSwipBOHyWSIgvdeI1tD/UY9GcXvmovo0e
         wAFA9D7qvPflwyukbyC4qJRHt0WcQcR6ZxvKXJ9TuTsQBass37NCqKB56jIT7NdAfAn2
         FnnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043360; x=1796648160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6GeqvCDvQ3QbN1jcZxC8ady49yeVHXTODTPfPeIuGY=;
        b=1t+kBL8pOXMK+tgmWnjn04OAwg2C4ng0G2CUJJ+ubnNUw7eCbLsTZNZs1I/FQabhxt
         AwKzYoshHNLSDRQi6CziLgAqeHRjsglFQeZJbtfTkArJKhqPdzCRXs349T/fID70sshl
         +WTvGB1bqMYY/Vkrh66IVhf5YB7V8/BBWJvNZWDWVEbvvhwvZeHhG4+QnIqR1Xw0BVdk
         vwt46nciNhLCG4gzc7LPhSAOhp2WDIi1/vwxN6r1ffn/b5S5AveWBQJ7FP1mZEHjGUfl
         wfAzLppY1lsfEYv4k+SD/GAqJAaDMVjfjwK6NBz/7/DlDx3c12Q9zVH5bKEKOZdMQjnt
         P6XQ==
X-Forwarded-Encrypted: i=1; AL+hErE2dBQXF3BOKsDZgSp5Pnoc5OhuSNdGk2Xs0k61itd/mg7W/1kBNfiuRB/4IL3g8ALDwLClOPVeZF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+njo5XWr+Y8So8mZoAka/fRigoYZdd8Zc5TWZAYrNwd7lr4xZj
	4goj4SLVwS1pkj+/YSAm0sxfPkyalFzCjg+zQUmsCmtMo6tuP07v+60e0dqm2pHoUWo=
X-Gm-Gg: AZFdTZcI7ZGdhUN0Rlbzj6Vd3x+LQ6jkH9xx2WWiFSq2XmcS4PypzeK1LBUI3jALDwr
	axoh1kKuiMcwjyqCLXse3QO5qzWQxDaQjPLKXCBKV4aKAPXUrWZjor2dsqXrtG5VqOSsLWj+Da+
	KPjx/92/aFoYsDirCqRnE3JKBTQgA5YS2ljN5Zxm+RHJ8XWln1tYLBubbDNLI/oFRxJHmQDmgga
	1qmN6lWkfHRNud6Z4mIfMygyFskHAarabaaPGmC/Y3hcgTRZgjsxZyII4RAeVSDL2CjSR05OpbR
	8/xXBPJyf7yjCNx9JAvPJdIiljHB9viTj8pkr7YheTb/tpY8df1hub+wW2m7tH4+Z63Nliksce6
	bZ4rmv1JPo/Rbk2oMV8KlX1G0fNXLe/XxBYUPqR8P9vskacxSmVqyhXJdR40OsolLaeCZz4gYs0
	pxLT7EPQs7QUG7v1ImszzTIYZA5koLObCbmNBIMvgke+siGP/f+yliw0eXisT+JTDE3UQtDJWSV
	zYZWw+FjZG3E+OTGWJ2bGNl2W5usMCS6y6fxRTTgaeZ8LW7m/FSeWJ7x8RN3QMDUGbF39yyLv+T
	NJVCufErnLi43KQzWY0OyFnXLYevRtS9e5L3DOgiVw2Ad2do/awnbg==
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr639734905e9.13.1796043360237;
        Mon, 30 Nov 2026 04:56:00 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:59 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:14 +0000
Subject: [PATCH v5 02/19] perf cs-etm: Warn for invalid timestamp option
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-2-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Instead of silently returning an error, print a useful warning.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index d2861d66a661..acfdb3f53821 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -176,8 +176,11 @@ static int cs_etm_validate_timestamp(struct perf_pmu *cs_etm_pmu, struct evsel *
 	 *  0b01000 Implementation supports a maximum timestamp of 64bits.
 	 */
 	trcidr0 &= GENMASK(28, 24);
-	if (!trcidr0)
+	if (!trcidr0) {
+		pr_err("%s: timestamp not supported by HW, disable with %s/timestamp=0/\n",
+		       CORESIGHT_ETM_PMU_NAME, CORESIGHT_ETM_PMU_NAME);
 		return -EINVAL;
+	}
 
 	return 0;
 }

-- 
2.43.0

