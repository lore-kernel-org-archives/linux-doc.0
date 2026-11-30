Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043369;
	b=yguqqXUo7Nq83UxfdxiDPq4wglAzEzyAemZpLcHXsgwqT3D8Anv6+Y9hqfVZ6WddiAFA
	 gn3vv4VadsYpwy251dkdmaVfsrUZg/UGGNUL+lLAgcvTN+m/+Ox2PJXr3bhgzH1plRd6c
	 9L655OBXDRmx8ra0M6yLsRnD15+yY6K8yEIWZ2x9EbmFbGlbgKKZxS9GxUEpOHYCpzo+X
	 BTiBXdAMhJVpPEaPh8sCWPVmHd8ZMWkfv+N/gZ9to8mXyogiaMWqUzOjgHQackxxE/nIt
	 Kn6YY4zBEOTpQYXnx9LRF07v/H8/tEam8XGs4YGW9di95EEWed7c69R1bSCXTxC9mWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
	b=ZwSW2bHvMzlUdgbRq18IHA15RB1p+35oRa88r7OjyIencBujQ/Y0ZlfIPsdo1k4+yI/T
	 tPOoj3Mx/u/pavqCDCpzXCJ57GmR1M2ijEO77264ck/k3eXGFRGlb9LRQIEW8br5o+CxL
	 f/eZZn0zt8KyenhJ3kGZinIna0egGwDpQUh69dc1miBB01Hl/Rd/uGpnpoRgYX4jFaTdg
	 mDZxr2pgxrdVRQLbzsJwsF5ErzcquUzOMWuNolpEupsBCzgYk38VrUkNULeul2ef0cHKT
	 yq+MOZZKNuAj6lIRAPX0iCqDxp265VU/x0/FDAS4PHVt1mIgZB/SjqRERor4Cs9FA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j5Ycmv+M;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E109606A6A3
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E109606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j5Ycmv+M
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso98704015e9.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043367; x=1796648167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=j5Ycmv+MkHg8qlZFPfe3+mp7DoKfW5XbK9ODWlSyhLgwq6fj0ApwPBlqaZDPimAA1y
         7zIveulWenPat4XMvIzwarK4gH3ZsoSmKNlot+d7TPXTJmsETwDFG9nRk1wbysPd229n
         zyIw/Q33WkAC9vxKEiFKDy0ZrCfJA/N9JTqgTPHxTXM6neQDBz7Ux1rx9EJUG63x1sq8
         pCUS9kkdjbZanKS4i7AxVHTmCHgzEScAqGny2MBjadhTfXI3awOlEgnMib0GYQwuI/el
         s26XQG9aeyetX//+4RodZfPIiYrpO9z17tXS/eOLpfb6NXLUS7JvQoECzlzMrzSawJ8i
         8Fmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043367; x=1796648167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=TIW0CBPoON5yGlLdYf+rpYfxd7wJSlXqgmQK9WnQ4P5anFpI3Q3Z9t3xAwkJpb/eTS
         ko9HysfTkEmr3AZ25/aPmetWGIQihoyXlcY96rEPVtF/Sil/6AE1Z++JCTgYGUHp85pI
         QsVxXVa49xwtEQ06h2KVQ7RJ0hCB9j+Kuzm3Ta1tgeDM9CJ75iDoVlJVlphXrcUkMfIG
         6wYg38quJA/HRRD9mXNa1axeB+KtxFTyPfETdBpyBGs1vfBrTMqvJYgRVGHPYe8LChDc
         h77f1o/6F1LjAoAzTfgHKBfjCmjdH0RAZ+lm6njNIzzw5u5nItBAzaek+wEas/v0dM83
         jzhQ==
X-Forwarded-Encrypted: i=1; AL+hErEDR3qB+/6IHfi8B6sMsnS72Ha4OwGwDY+sRKrqnZvQC3JqSLGiU0jezYVbMpjuskMHCrAS/3SeOFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z82+Peu3lrTYJI6n+IhLreEokJ0akyO54t3KbP1prqb1W9IQJvW
	npKG45/5zxfYnW293gkrBhh9gPftXN/AUh4Lnv2tN5uvZTpe9e6ngSSrj3rnDc5hHMQ=
X-Gm-Gg: AZFdTZch7dYRdqE4KGpy7hGGcsb7oX17xO0UggvH5W2p+sswVbRqR2Zr7Xz21k2JoLP
	zTQ8HmmfMv7wT7e56AOUmDxh0N7GFVHRLoTXGctDhmKbL6eleY0ClgcJJ3M1k4SXjyyXfSJ9/lH
	CUWCsmPGrXT1UWOWbBlTkazSenojZ354KuymkUe0jbMUmxTlCke5BStTpPSabiMJo2IPaqUwqJU
	j+fWDdD3Y/yMAG9KOPqd2MXKcEyQpFbtpVPEQA+LolzFSM95VnhtL3RMaVuNUqap317E8x1xoc1
	KLm7bR3W4aoTOLmkd6/0NYJhIDxtaXGqr1XlSv5hLp7WCNC1Wj0ubGE8W09riw4tUnBpShz73vS
	weEh7jXnZw/f9NQCYh4OHICj2YXnnd4PRiQjmEwPWNEAer51ORnu54xydn2fkbFnbdSLvyHIkmE
	Y81fKi5gHW+XqDoXFDA01H6hw5BMx9KHrrbDLSTiajQ6W15KAkpAjfJypU+pFRPiTystA+8FCmH
	isBKEHoBjq9AzjNNVepxVcZeAZpQ6qyBx/6qatREhg5CoAHgtVq7tSvBPfQpsWytAtL4ahdewWh
	vVJtJqbfcWERSNL6eyYGI3It4xHY9L8701XK/uwMkZi8fEv1YjZsZQ==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr663310335e9.10.1796043367577;
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:19 +0000
Subject: [PATCH v5 07/19] perf python: Expose sample instruction length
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-7-f1bcc4d18c9b@linaro.org>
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

Expose perf_sample::insn_len as a read-only insn_len attribute.

Trace decoders supply instruction lengths on synthesized samples to
indicate whether an instruction was executed or not during a call or
exception. Let scripts read this value directly.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 087da00728fd..525d34ed08dc 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -215,6 +215,7 @@ class sample_event(_sample_members):
     sample_data_src: int
     sample_insn_count: int
     sample_cyc_count: int
+    insn_len: int
     type: int
     raw_buf: bytes
     dso: Optional[str]
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 18dfe21104f4..abb34776bb83 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -1378,6 +1378,7 @@ static PyGetSetDef pyrf_sample_event__getset[] = {
 	sample_member_def(sample_data_src, data_src, T_ULONGLONG, "event data source"),
 	sample_member_def(sample_insn_count, insn_cnt, T_ULONGLONG, "event instruction count"),
 	sample_member_def(sample_cyc_count, cyc_cnt, T_ULONGLONG, "event cycle count"),
+	sample_member_def(insn_len, insn_len, T_USHORT, "event instruction length"),
 	sample_member_def(flags, flags, T_UINT, "event flags"),
 	member_def(perf_event_header, type, T_UINT, "event type"),
 	{

-- 
2.43.0

