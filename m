Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043370;
	b=f5corwvu4wE6QplgdxqMWBrCy4f1X0D7MPHD5r2u4f4UrH3qBeJ3tmfcnfZ8e3clNvrT
	 VJGW7s2n6pUKVAZbKfWNvfUWiDQ+rofoD3+uNfgNb1+PE5B3aOmqmYdrjsvsa7zKo8wNf
	 u91kn4D5UXTWfFd7GTdvVgQmRmjNlzOyGueVG9kPuRJ6GGcPJSqcsMfhW0PqE8fcrwULm
	 oiNb9LtVmUmd6/fZSQWjLdkI9yYuMO+kLFzOHmJ+X7oKeiWv8VVtOrgWPoW3Jbn8L52M6
	 nMABvgtzv9zfm7ZBwDceVbWzn+mcXCZ/YPVORTFWk7K+sUrSzBBLXoDNAUst1hX/lWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
	b=Ciit8+X2wXtrCU5r9R0CIAsjhZlFVQVx8cRC0HguhEqm3h2qqD0HAOcWmWbAyo3k9oku
	 +hZ9A8lrZlFIPNWDstcWdx7dOTKsz8bYQb5Xl7JmM2hl2iohJuEhBQ2VJyW8YAWXG+2iL
	 0LvJdDEgKqa5/HhsW0RcEMx62dmewiR2LTeGDvwvuJhPqjD/b7PZziP6irOKHLdgQhNiA
	 BeVObnS1ex1iIT9TxMv/8TUog2Kfp3YG/vRfArs42jsydjG0ytAXqdSA+fP6IXzfd/Mez
	 mLZY3Tf7jcZmn/Yi+jM/TLQ2eqdydwJnTi4vBAaiQSHiYIxCUZV0rK9N83DUzETDonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uY2QxzZ1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86704606A6B2
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86704606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uY2QxzZ1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so61264145e9.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043369; x=1796648169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=uY2QxzZ1L8p37ItaHH+AEhiWbU1yuAtYTOqo+hpGVlOoRg66zjoMP389gJMcKaCnM2
         xEEPR1+Nwlzpmcj05/V83zcfEkdLKSvSDnePrc9Z0eIBU3zQpRWztRGGbcuM91bIFp3H
         o+6+8MN48Ua2Uu3KVgTJ/GJd8XQ5kZRQQSuyHz0qZHku/gRybBtRQBOYNZC5sCzlx/pE
         CZ7jko3FZxayAvELDzoAz7dTUOnTGpxbXoJZQFpZBH7hFjvHLn+09aoHRD5NhvCucohW
         IzTPE17fFyLPBnxMWm1c0+sISGsXQk879+IkcIfTfUDAst3T+6A6y0Tr3ksnYRoznlfX
         Xy3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043369; x=1796648169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z49MEnSEMTTPulUvnX3mC1j6+RjZ98X7wWOuw2hUt64=;
        b=gXUibjV16lJJiP8fWSzovoydd8UI9b2f6mJpntQnk3A3iRX9f3acFDmVhMtIFgp4E8
         9dYtD6Lbmi0XyFkJH7kPJZ4Kku1cH4BWqaNPBRWM1DCNA72vVqKyUKapnjuNitY3uaeY
         /GHnIR0rBOv7JtTKFc7Apd5b1/BXp2jQ8dhg7dyvv83k77mSwEnhqCkDHk7bi+Y7wZ/h
         y9IDRpKLbZvIuWzf7/Kw5aZ60OJbFSxUejR3YNl7yUb/eeKXEPdzECfVR7SKXJTCBsnf
         Iwn7WW+JzqgNpr/R8vODIV+BQPOYajHxXEBimDqj55L+YDFkm5L0CQepw+72VCVrMvq7
         dp9Q==
X-Forwarded-Encrypted: i=1; AL+hErHy9gdj8egVsq0NbATID/7gsdyrMPeQQV01ut4TmJOx3FDPjTmfmghipMFpz3whUzAFou1wlFG4CAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pajgxlHHrEIBe6N9aOTpJ9pZaOxLXs5TPEbqY1UiruLTslJDQ
	q0lrcY4iWndNkOUAaQCeNrWGheegHmLPrb4vUQ4/5G+1iE1Rt50zPcejj3zEroSRZzw=
X-Gm-Gg: AZFdTZdIJuKWeqfMugD7onrCChIKOv1fjNE0Gwrna3JXLFGS8Jawa4YeE4cQ+woDAbw
	PhJ0bGOtaZDdDvvs6MG812sIol4VrSSo8WEmRv547R8AOvK5LEHChwEsGRiWMEAPZ1opDMi2YY9
	yKpwub/Ttg2gYAZsbl/mpgWuXpRyy3bUFxReq52ocWY7+pHmH2C7Rybp1jgCiQEVcg+nRaryp8e
	Y0uott1kl7FSvIS9tAUbSxW4YL64ACyusEyRVwo7WFcPCR1MHr39HvYML/l8MkrY7YPmXGTudc9
	7n3ODjdcny/w+j6nxPMe5mglwsKGctGfaBBsbGtFRqYYs9CXYCuZvkbxv3LYrJqyc1LWKK/oFZw
	7YTJDf/LlN65pX1WKY2Ems8USNkxd/2y1It7m9QzQklRQq3327D/NSjYfWv+wYK8gW2TVaHm8/G
	FTC7SN4YWoKEiTyCShnWrp55q+447GAk4TlOE7mpeVxBNH75jPrGhqGn/PdAHip0iqdWlwZY+fG
	zhev7xxE0ynDvsNOAQX+Tr8DZ9CYDNeRYponXaah9LSIAiMBR2fSdUkHSEKT3nAZfTqZt4FNium
	F20vD5noaFEr4960ovoRRDjhkBCFEPyQ
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr55964535e9.30.1796043368828;
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:08 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:20 +0000
Subject: [PATCH v5 08/19] perf cs-etm: Use instruction length in
 disassembly script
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-8-f1bcc4d18c9b@linaro.org>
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

The disassembly script adds four bytes to each branch sample's IP to
include the final instruction in the range. For an exception sample
whose IP identifies a faulting or interrupted instruction, this
incorrectly includes an instruction that did not execute.

Use the decoder-supplied insn_len to calculate the exclusive end
address. This preserves zero-length exception entries, includes executed
syscall instructions and also uses the decoded size for Thumb
instructions.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 5a7daf927bea..7cf0af5d2780 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -315,11 +315,12 @@ class TraceDisasm:
         #     [ sample_prev::addr .. sample_next::ip ]
         #
         # sample_prev::addr is stored into cpu_data and read back as
-        # 'start_addr' when the new packet arrives, and sample_next::ip + 4 is
-        # used for 'stop_addr' so objdump includes the branch instruction at
-        # sample_next::ip.
+        # 'start_addr' when the new packet arrives. Add sample_next::insn_len
+        # to sample_next::ip so objdump includes the last executed instruction.
+        # The decoder supplies a zero length for an unexecuted instruction at
+        # an exception entry, excluding it from the range.
         start_addr = self.cpu_data[str(cpu) + 'addr']
-        stop_addr  = ip + 4
+        stop_addr = ip + sample.insn_len
 
         # Record for previous sample packet
         self.cpu_data[str(cpu) + 'addr'] = addr

-- 
2.43.0

