Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043364;
	b=bFLSQRY5MqiZUg+Kf+VxN58kaP79RAL/Ihk9CCYsZuC9A++UnWk8ySYxlTQyIQxMohZA
	 W733aoWb/usV5Qz1gddHpLKsO1+dqxD7xFGxWN9dXmWfXR8HRN0SMobJNzDvmCzYNJ5do
	 yV0hXSrdAt90bMvTT1XdMxoitXs3vyRTFnofgNR8AcCuvZKjdbB8z1kPjJe6L+JXW4iTA
	 QN5P3PBDJtyb9hl1/MQagCLns13zfICN4smU0N64vekTv7Ar9TuprPtcJ7/mMQjG1LwF7
	 nbF4z0BCmv0oyi14T1XjMvIHy3AFbVovlN+UTUqMd63YBQRSF76u9SeQ7vniFRPd0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
	b=XfpklLAwQK9OGqh6vhCcx8i3tLlr4tTQ+rrkgoo29nxGtCAJVFIyJ838RYW8UMZxONVn
	 nl019q2Uo6kA1PZHYwgpwZynvP/VbIv8tCbAihi0gtFMl7vjur5VjeZ6e3jk4OnEtYaV2
	 nURrv0C0uqBgUiyS2ikjYorm1+Q7xuIBlmqJMiDpHCkTjlo48UsMFpJK7VCQrSwc+ykwv
	 0RVv7tBtzrhWgulE7owxHzKtJJNEQEMShu6uJ0IrnPw4MCYfz+jQLlaAfFEyAp5uGxXgt
	 xgP/6NinoxdOWtyjtLl5umdS8fo5tfPxG/tGXcPjoI7i5AIllCnx895+ihxoQw62rig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qX7Foc2X;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4264606A337
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4264606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qX7Foc2X
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso128936565e9.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043362; x=1796648162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=qX7Foc2XzLca7uIF+/ccMrLIDLoX/sJstNilx2bxhD2sj8Jb8VncHrIFhhc59W1qv1
         TUfu/CAiDskShrBBIhQ5uPdENLNl+O0C0RpB1HAetcu81k3dw+Ao8dLSbbYRaX70kxoE
         hiSSE7uo5WDK1TZ2rXEfUOw5VdIhpo+CuVyMgHsQ3mJA+V3UzYSLaAvVA3x1j268WYAO
         x0OLnAn9EuE0rh3YxNgTK49rrif6HOFyZBy8LR+GHndw9LjoPvZx9HgjpsxNN4bhjv+F
         X18H5avdEF0XTSoSwvsdJIxORA0oI9ny1/p92s6IfLangz4M7iuNeAV8qiLQAkIH0UK1
         JPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043362; x=1796648162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=rwo3JPMbOPaeNieHiZOkTWPykxo/7kDqwX3ibVtM7IxL+dAvFRkgqFv50Y9LywV+cN
         4YAIbgdENVU/UFQEA6jCMCTAkusEOetoJ2jI/k9MTPrN1Nu29rW2B29nLpP+vLVbS9R8
         RhZgJplUnRDLV1jMVgpKzsauCBWMoqz4jVBYH9wP84yxsyiAdb+weWbt4PBm5XXSPQMb
         8a+RftThbj7H0QpuxfD0f7tEV0sg8N82UzwgQNl69Uu/Y6J6J4ZO9FJ8gHyzhoe/LGSd
         clvuBlJclsL8s1lTdInaf5kKwL3TpEk50dQoIBPttfPfJT7k8bkTMbZ7BdUr6y0RwuZG
         vmVg==
X-Forwarded-Encrypted: i=1; AL+hErEF5irboEr1xPshr3ttgyygEGi1fz8mlk42R1cGIAuwzkhvOWwXwrNv7YkxSZ84n5iaQTkDd4ADOH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sFhLCul79UT9375aXlPh60c9MutFqoPcr0TstcCp9axRZc79b
	UMvjP1pRy4IS2rUjljkSjyWP8Mu6Ywnee0Hn7ND2aOU/nkxQjT4O715TRRxPh8lydsU=
X-Gm-Gg: AZFdTZeQEAm0QJxbpqN5ufbSkTUy/uLTEJnV6N+e5BULdI4PvomcMN/FQBDHChKhdPm
	shWbKRdz5tcMUfvQrgNIjlqqatlSPICmi/zijyKO2fGtSFfxaMYHRlWCem3HFH66Qzw2zhVfDq6
	Ay2RFiIq1yrPS+VkZfOTRJ3Bl8cwEXpQle/BBphXcjyne9hJZcrJoeG9fI+f59DJXUyTnvBNCbf
	WAr0aaaSaZj9ipVqTLCLpNpnE1R78IJZrZU6551fKOyMMxbOFQOaUIqxpCXJM41nl9UHW04J2nL
	hOanOqDAqZIm2v9++Wh1qbUKuicJaetyTOoDBPty9rNgMLre+WTrnTaZat3pQbPOK6xca1JT1JP
	TufHDfbfaIQKBQrP4D60bUFOdzmQray2W6yB9FjEuI65uHtYWfCeewbJ1KiuK95kh6IGWmL3JZ4
	uSZ6jDSc8i6k5KExE5YNytu6DT1o29spFWDMub9sjH6Te6GMdCfON0iT3ZnXluGrHWpKKl93W1M
	iEgUkEXHA7wjLIronx5A2fJx+5HVqv5I5n4ohkw8HwhHyL4zS6ct/2buyAdq52NM40B3kjD9QMt
	z6VwD5dADbiiMEWf6G/JM59A87iGQ/Cde9vvln0WKdR2rgGbjJ0BbA==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr699158915e9.35.1796043362425;
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:15 +0000
Subject: [PATCH v5 03/19] perf cs-etm: Turn on context packet timestamps in
 per-thread mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-3-f1bcc4d18c9b@linaro.org>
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

Practically this costs nothing and preempts future changes that will be
made to support decoding trace in order with Perf MMAP and JIT events.
It also helps keep samples in order when we add support for multiple
per-thread mode threads in the next commit.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index acfdb3f53821..47b4e386cc53 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -453,13 +453,26 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 */
 	evsel__set_sample_bit(cs_etm_evsel, CPU);
 
-	/*
-	 * Also the case of per-cpu mmaps, need the contextID in order to be notified
-	 * when a context switch happened.
-	 */
 	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {
+		/*
+		 * Timestamps are required to interleave samples from different
+		 * CPUs.
+		 */
 		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
+	} else {
+		/*
+		 * Disable periodic timestamps but generate timestamps for trace
+		 * synchronization. Even in per-thread mode with a single
+		 * process we still need to correlate trace to a specific mmap
+		 * around execs, which can be done with only timestamps of trace
+		 * synchronization.
+		 *
+		 * Use MAX to support the kernel widening the field in the
+		 * future.
+		 */
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", UINT64_MAX);
 	}
 
 	/*

-- 
2.43.0

