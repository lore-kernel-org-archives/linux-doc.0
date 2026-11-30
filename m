Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043368;
	b=wffktdV3vSrww2YMcd9IyLoVOK3FcCkfz7s1Bc319Pw55gfnMYX7D5Dq4mEOLr/yc8NV
	 oegRMs0hQu6msPsjiVe4O9lFYwUslKJoQgBT0azjaZJ2L43OuEzxk6N+oMZRhOgcBLODs
	 xe5c2gPzieoE2tjDOaphRTAdP0kmhxDQJBx8cM/YZVIIqLen+FaTM+TZe/LbQg09qV12l
	 cXc36Qd8ooGq6FRsaSmYFBNJ8TxmnYfZz+eOBwOFXJ0lwFcJmwu25atx/rjzsxWdR/gRW
	 N9lJVdysEgL8pX7Cc0VZ2c+J7d2APEFMZ1l/zkMpqx9nIYdlbRJ+h/rm3L6/1b+SaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
	b=3aCEsnp7yGUYVtiNuDbmP5odPFTlUABgo3XVIZL6lTrsdAC39dMQimKlJePgyNevkxLP
	 y2o7/5YLYGl6TA2MIQsEcQ/n95NjVWB7l9faoo746XooJXOYWjz01r0zPyBtTXgsenK5R
	 zsxIAtGDZCZQm7DX2MHGF095t8KUzE2Km6KlBP4HzJEX92+PXzma4GMd6mfPg7feJ0eZf
	 SgPkrzPBq8a9+jbs2Vh1T7KfOIg4gvidu5fvurczhRgm3ZBQaII9x2jdOeGE4jbj/CqsG
	 dPdrEzyROpOs1T2JmdU9OYSC+xmh9S+cxhWifTARPY2kLl9HoMbnbaLkPrlqyzIpBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s/NKW+dv";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B75606A691
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B75606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s/NKW+dv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so107028685e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043366; x=1796648166; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
        b=s/NKW+dvbjnR3d3j6+HbwhKT7D3u8074kgX1IVUNNlhzoIfyAYuGHOFogZFaa4hARX
         Belz/dORQGej3XbkwMpOzKzL+I/nKX2QnGRnECqDCoKuE+JrCcvwUgWsftHUIu8z4IYG
         0o/gzkZanWSVy+73KKx/VyROvMGhPjOaurjs+gEj6cpjpGGMf/0hLatykGPGF9td1jOr
         7XGJP9x54as/gTXUjd34HKZH25ROvhKCl+YetoAXl3FcNrPgtMkrp1oVTNXaHFu6i5ty
         xw9kTrqUeth4prE7NNtq3d5+vcHtfmKLiy3vUY2FhMopIhW5pRLicziiLruU9Avyg97x
         lsog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043366; x=1796648166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
        b=vWxkIR9q4KDZUc0ww2oppE3v8uCTxi8QWLR62oLlS45wSLdj82oXD+v2Zt1LB6vQNA
         gKDtfxLUj6rLIfApxb1D1CLUNkenFfq6/+/cPop/GTDzB6KCssgeO0xUel6xIqeBH5r/
         urLjStbFd9mLWwEX+OCYkGgNUiWvQxgh4kWRZihHnCrFcz0uvt6E3LBJZFbJbqFeoP47
         qH+KBaNlNwq6hLGhflVp4beUNAFinSxqEnq+FTwGEmW/XTvKT1lOvJkyRf6jYVCwqAKS
         dX92hG7NiZdT3h23jUZgCx2RameaQqJbE5whAabggDYid5XSsHyyZJo0TFpUGwGC/usa
         HSKQ==
X-Forwarded-Encrypted: i=1; AL+hErFWSDNy2h5R4GaFVpzihRVEZwNDwRElW7/Zi6KrgnOSA0WgS8+NgrXeh7KT1A7liRE5ndNSpjMlSJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rl+CUMS+nyo3cdCHnnvL6z5Zp9oo1eUCX1Ntfv61WZGi13yCG
	ca4rM7NwoKBw4PUGGdwEiWp0f9xJ1LM+579KU/j/Y2VFvD10dsuLfqM3UYARML/apWI=
X-Gm-Gg: AZFdTZfOpTnpIK8omRNtrf5469FoKtMW8lg9SvIIa4tHoBpgjTjkbwiRIWgIBKk4YAH
	iqQWA4sIUsBuQ3Q5zuLsdVbhGlOsfQJD0wAkqacpqYNivIHNcxiiU9jhrTue56xhvp8skAn5tFM
	lUoR0Co0K4WHZoIFvbFO17yG1yh215qC+vRyAmKNTHsRZNkoIrTdBbE7wsZ6MzO9/PaXH1+LCXm
	y0THVSaSHVu5hAmPZ8WvtwidDaNlMmIwJWc636rfipFBuyWM978YNuPvub0iCxCc/5a78dncyki
	W2ukGAoKK4S2ZoYFk27Ba5diObmv/+BphK9LqaT9H0za7ZV4hFgQzmdzBLDEBKDvAZ3v5CJwbj6
	U34ZGGnmFtWMIk+sY4JE74HJKjy2LuHqu7kfE7SS8fDwaIk/HOVoClXnZECK7jbUylHphQTY0f6
	dM5gVYUpYwMXJohG9ctURKDgE7sYu+MZrRJhoKnGKzfhztzcZBQbitISq5CfN/G4MXb0z6C3YY9
	2PCPDHSn1LBnfybtvUhMN+Z3asO6eYCkAGLfz6EzSYLOAlBiG+VLHWzWVz+dmxbG7pbxELhPIdE
	TFkVImksRLOOV9Wje+1YD2a15DmjmiCPUA==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr811833265e9.12.1796043366311;
        Mon, 30 Nov 2026 04:56:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:18 +0000
Subject: [PATCH v5 06/19] perf cs-etm: Don't drop previous target for
 kernel samples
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-6-f1bcc4d18c9b@linaro.org>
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

The branch target of the previous sample is used as the start of the
range to disassemble, but if that sample's DSO is "[unknown]" then we'll
drop it even though it's useful information. This happens when recording
userspace only. Save the address earlier for "Trace On" samples, before
we get to the early exit condition for unknown DSOs.

In a later commit to change the default timestamp interval, trace will
be collected that triggers this issue, so fix it now.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 1812ccaf4b20..5a7daf927bea 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -52,6 +52,7 @@ DISASM_CACHE: Dict[str, List[str]] = {}
 DISASM_RE = re.compile(r"^\s*([0-9a-fA-F]+):")
 DISASM_FUNC_RE = re.compile(r"^\s*([0-9a-fA-F]+)\s.*:")
 CACHE_SIZE = 1024
+PERF_IP_FLAG_TRACE_BEGIN = 1 << 8
 class _State:
     sample_idx: int = -1
     source_file_name: Optional[str] = None
@@ -252,12 +253,12 @@ class TraceDisasm:
             print(f"Event type: {ev_name}")
             print_sample(sample)
 
-        # Initialize CPU data if it's empty, and directly return back
-        # if this is the first tracing event for this CPU. This must happen
-        # before the dso == '[unknown]' check because the initial
-        # CS_ETM_TRACE_ON sample has ip == 0 (dso == '[unknown]') and
-        # carries the starting target address in sample.sample_addr.
-        if self.cpu_data.get(f"{sample.sample_cpu}addr") is None:
+        # Initialize CPU data on the first event and whenever tracing resumes.
+        # Trace-start samples may have no source DSO map, but carry the next
+        # range's starting address in sample.sample_addr. Instruction samples
+        # in the first range also have TRACE_BEGIN set, so only check branches.
+        if (self.cpu_data.get(f"{sample.sample_cpu}addr") is None or
+                ("branches" in ev_name and sample.flags & PERF_IP_FLAG_TRACE_BEGIN)):
             self.cpu_data[f"{sample.sample_cpu}addr"] = sample.sample_addr
             return
 

-- 
2.43.0

