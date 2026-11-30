Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043376;
	b=iPgdy1h93dMMaPNW0bLhDOBc4+qWvkavYyFbrq8pan88ISK4oRjWKhuhuRu8982lHfH1
	 5j0GxvU/JqiljWIr4remCZqX8tCF0rLczX68p6v0LrWXLcC7qF0RFBxSmh5eQ9TPecWVT
	 00HqfQzxR/wrHUeMG7OFWiarRwg1UA17FSnPSN7RlKP1z31esF7RuFHnxEoD5lnkYXgWq
	 uQmD5fTpPlVqEu5mNtnXkKdH0RbIWHBexu1kTijDxKoSsUR07WqGZ4mU1kWukoWwtlauz
	 ZfbMAOfYF1FXTct1asLym5BcV2btzkBRoO0JkushumR+TemD/5sEDjtlR0Y3y62B7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
	b=4BDAouyCP40cN6KMtmxGtkijryttRw3vGR31MwRvdxBmgdmd/SxNlgptnxRIhn0/v/ST
	 6ou+nUEWGxCBAgnplYI0wpPmq9z9YSzjE8ULwxzwqE/6xFIJ8+9M4g7v3JHpCyN8Dt5vD
	 fEN3lGZKEQElaCdc/GJs84T9BWVl7kTWsuysOcRhcIMjjMFlg3HyxSbDj6qlJ5nS6QXFN
	 PSyFT+UdgkHevFQSxanbhr8naQTHYb+SUgsZnKGnxHBXc82+gx+JjJgolqu5rKp1fZ69I
	 DpZp6nOe5ObPJUKYKmcWTskuUmiQZ8MV6Sb9jqTqkxKUd4XuB1ST5yu7tTGcW0o5PXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bvB5UM7I;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37EC60A2636
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37EC60A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bvB5UM7I
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so89176105e9.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043374; x=1796648174; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=bvB5UM7ICQ0uYIT8FzZt51WqSzBdxUqpg0QfyiNniaPYidhSz34kmJOvU7btjci3XU
         Tu9sBgNoSuqcq9wp4ruK/2hrTXZXpn8+ZcMPaNmHSBu1PJUQLclA7+YI7DVbcIMQ3RXm
         +3Pe3BQdIwNxMlnh6OfnWKJMx2ZStOdeFJmn1iIyUQiZO2Owfm6Nk/gO1uF8fe0nc7xS
         KOoBqazJtq+uZ90CwY58rFqY0IZuVGa4YTOfDAuzFPme/YR7YdZGbesjzbVp4/h0QWYD
         FWHFsyftugAXluM+xs2jc3MxuDyrpU0Y7Sd2oS0kzZog0CWg9M/Rwy3cpIiIMxzwO+we
         0RGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043374; x=1796648174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=1hfqIw7jIW51dytYB3U6ST42Gm6nTSTqqLyzXQP2aDbZskc6X8qIl6jrS1vlaRbEoN
         Uk0WCx6eyCdGGJZHo371QVPMFwmIBbFp/YVnmsMbGBe+uKqVkQma+lHedgPSURJHT9HT
         TnPClOSiyIKGmEakbu4nm4eTh6/CkU9iEWgWHnSgqSDDSUu7FzHYDACdEOd908qGkgGX
         ENpotGN1+672R4+xLvCPAORBDYDdKoFufYTOrqhCO2q9swvMogumUj9o1+HsZNtIlm9f
         nypvPhqGruEwyHXCFQKNURl72Ta3fV7IaaLdB0WxfMM63AaU+8ZRTV6ifFknwXEA2cbo
         Ky2Q==
X-Forwarded-Encrypted: i=1; AL+hErF90SXjj8p8381xsCHtOVY7zyxGBAAJx9cCKxwWaKoC+S4vZhka3f9VFnXm5YW9Na4ultilOg3cxf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZKH7w2EdcsZnCJ6wu4X07a1o44GeDEQ0y+5CUS8mOCGP0jxkU
	SVc70/TyhS3fe2hrYx7LJg+IACAtZUUqYW+CphPNfgvL81OEIXYe63XciC5VDAad8cU=
X-Gm-Gg: AZFdTZdL4+0ayEXZ/A1v5WxzMVWk0d8H6SJe0ikhbF4hxCMRpL8zfO2XwQBDIv0Ypyt
	7Uj5fNFkDmBAxVPf85c0+1QZ2CPpFgUF3ahfvUbt6jGw3LVpZBzpFqWxJkEOvAOsgaOQno/5SAE
	n9s5OevJJC50JOsc895rs9hlWGmuc7CI1neMIHF2RzL1aHsRzvX3SAXaoxZKMAsZXaTnuSyFq1O
	BtKFmRZC3A+BUjVTsHRoIJSEcAJ/nyt3L+jEQ5Z3dFd9dr1gjRMsROKLb/h7iIZSryiMvSqqw7U
	KzlgpsDhm6l403iizUydxIMfGLkPlW04264EzYDdP03UDIC2NV+j28tfOYMVzt5suydiDzBqUMw
	y8t3PXXli1XU7dCsHMcdrBqb4qz7gHNcE9cab5WpM6UdURjcsl/BLUCGtLiiFmDHsBAbBIz0tyR
	M/rAFxKBPAucgplC7itVaaUScnQCUzkMu9geBsrbAo72aRCjOICj0yq18bMwlWHPufT87nPLoDZ
	c2g8fBFlKZS/kpViKFcBK+q/wU6s040AQfKogZWSEh4JwMpqXmrL8c2+A79bhFVFLNtdAiHG5eN
	h1sKnoybqVVIOvNdsCsBfsnRrE0GEBYV
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr681423275e9.7.1796043373836;
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:24 +0000
Subject: [PATCH v5 12/19] perf auxtrace: intel-pt: Use common snapshot
 pointer fixup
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-12-f1bcc4d18c9b@linaro.org>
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

Intel PT has its own wrap search but the same pointer fixup logic as the
generic auxtrace_record__default_find_snapshot(). Replace the duplicate
code with auxtrace_record__snapshot_fixup().

No functional changes intended.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/x86/util/intel-pt.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
index 4c183ccf4e5b..654da508993e 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -1151,26 +1151,7 @@ static int intel_pt_find_snapshot(struct auxtrace_record *itr, int idx,
 		}
 	}
 
-	/*
-	 * In full trace mode 'head' continually increases.  However in snapshot
-	 * mode 'head' is an offset within the buffer.  Here 'old' and 'head'
-	 * are adjusted to match the full trace case which expects that 'old' is
-	 * always less than 'head'.
-	 */
-	if (wrapped) {
-		*old = *head;
-		*head += mm->len;
-	} else {
-		if (mm->mask)
-			*old &= mm->mask;
-		else
-			*old %= mm->len;
-		if (*old > *head)
-			*head += mm->len;
-	}
-
-	pr_debug3("%s: wrap-around %sdetected, adjusted old head %zu adjusted new head %zu\n",
-		  __func__, wrapped ? "" : "not ", (size_t)*old, (size_t)*head);
+	auxtrace_record__snapshot_fixup(mm, wrapped, head, old);
 
 	return 0;
 

-- 
2.43.0

