Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043371;
	b=P0FqU+9a7ScKbJm1md/3ZKyEtAv89MGZjLqezxB2NXpsIys4TIqkuGgTk+WfdC/uobIH
	 6q4CGPsOtPTIMgRnDGXMOQEqUcQzovLRlKEeUH2nN9UPw0OfQGr42Uf9STWBsNbIU5dUg
	 eQNA3S4hdTr0nu/K/8HzeItx7WYHHvRbG18B9mK/zFBrXzz1lYST6H3U27RYgzJhCtwRF
	 x3/0h//dkb7z4gq2QrwoaonIefCKtqc6p6VQhRpU/hfLFv6+IWVX+kwAxy8HfLcEcDuwk
	 5rwksyeuMWF0cG8PRkl5sp5ZveVDsbLFMLmchSL9CyZpRZYdts0aiwYPeawP3nDi+KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
	b=HtEhcflY+HuevHdHROlwiowUWH3qZyYhTrb6nOQfb1So9qfUjCgJH9QAnd+iQEC35IYP
	 KcY8mEJuvaI+vApP9FQf5Ql5+MS4PZWuj3df+uKEZg4qrApGtBNbH+q2g3eF7bTpHXCwM
	 8C/2Wn4zL1H31YBosRqbNL5RBXp92UmHMe7q71+kCVgBNfd6xidfMeupCLODvdFA9jgT3
	 EQI7tRddKHXIIgX6Eo4TSqeXytrBFhxYNlG/Jz41mpPucKBc3YUghDLHc4BcI1gpQRPvn
	 gx8SqdSkuiKhrFE2wX+7bhfH2oaAdNqDdcCu+QKX4GmfXRyvpZ8CGE07ixxeM2K254A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="T6ed/U+3";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833F7606A69B
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833F7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T6ed/U+3
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso74550475e9.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043370; x=1796648170; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=T6ed/U+3vKGYFMLNnv67q+85oF2YQSXt9cs/8ePcsBAPH2/knZrbJl6yYyPIbPccMB
         OT30DVbD1GUowHgmGvNRI90+Hr1hkTK+siR3ZPF5S9d5PYkT4iRJc4P8JXggChJdQHYf
         VoeTjAO+vRqTdkXJaPL1xKQT/Q93V6WtF7TGn6LvjLisMaw/NjpJGRjMsz1eNntWe0w4
         /HbnnN6MmRewtGwsiI4gepCWtsBwtBHYO8P9GCARRYd9NYPa5daDVeQsgYC/73Stq3iZ
         zlLJDEpdomgADtG45KPV+WxkDGtODmXKN3XNzbYX519yfEKGMUzD2P3JoFooTcHxvzps
         /JLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043370; x=1796648170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=oKoS51IDISXYZ3PXEDZHi1pKu/H476eADBAtQ50zg6TYLR/vosDUouLYPkEMhXisqK
         XICh17duPyJzdB6bOOOm08DloPPSfKoGyIlkMoe2bTmqL7rDnuFK+3lbYYKADERJqfR+
         HIl8BhCuUOtzuN+d4fMzErF9h903PvDJmGC0E/CgzKFRGwDDz9hF2oVsyDVHeaswHm8R
         E5CCoJZ8ARUfThvwVBScGID7mNBuvLKRiio2sSAMfE0Sd68SwCbK7ZLyg9sALLrtwOIG
         sLNk2/31PeBhHzFZhVZrV8oQDNg1UmRzu1EI9LaNzl2ix2mxc3+/4ZJzAePsi+TtKfRi
         zoFQ==
X-Forwarded-Encrypted: i=1; AL+hErHBiTkn6SjeXDE8MavA3f4/2Tl4JyJ8bgvIpM/OJKJvF6b/U32ha+y5JuQKP7M7vnCzuJE4KRNSMzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oif/ppnT9gXTvMBSr/LGxgvygZLanS246L496r7OM78elqG5B
	FlADrJ0iJuvIFzpyRk2rvcWJGnG1ZwpitI70hr7VkXcljzutAoN9ROossgl1o0cMdWI=
X-Gm-Gg: AZFdTZdB3RNc7qFWfKo/GvexXwFMuUlXK6Kim5ibMj1O+Ucz0E+5VQ7PePcF36DbnV7
	Pa+oqrFtwMVWxitXup6yaNkBzEOtxib9w5XQAEAw0sQi7iwtp/Q28GBonTymws4SuWKy4l51nRU
	d9T/UUKL4QI4qEyjMmhE5ak4Sly4v8GWoMIQa9XKOjxP2A8BaIRIKKtFngXjW/U+PArlr3pVXD1
	Mdg7cA2RM1Zrig+2Ox3dcj6Q5uQihXoHctyYriP8MSDLPdF2uVn/nEkhey42aHDvqJ99SF4L2FT
	i9C6Xn3rCM432JvKS9HMZCUpoH38TEqLz8Ggf9Ylcv8XOkaTEkDmQMuhFRNrntiI265a2290Pe9
	Ko2OlCUwOJltZVS4+kWVfjG7nHWV2DsKX3nFV+DEjMfZmkVKTSKfW50wy6+PqBL2d6b6czcZdrz
	uNoNNNJEJWiEw30H5sxCptpXpgcXnkhr5SVBwl3aDAT+vnl1VwtWLGEcN357NY45K4D5m6IYdIs
	Kw943I8QcqSgPIOKaqz+IRqBvFuiWu41hePzVVFAyPOtshZEjHtt0O+DmZMIpJpXpWxghXoIJ8r
	bFvzkaR1mMuOVGu9bkLn3tYwovb5m1jM
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr680869835e9.13.1796043370094;
        Mon, 30 Nov 2026 04:56:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:21 +0000
Subject: [PATCH v5 09/19] perf cs-etm: Increase default timestamp
 generation period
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-9-f1bcc4d18c9b@linaro.org>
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

The original purpose of timestamps in per-CPU mode was to roughly emit
samples in the order they occurred across multiple CPUs, rather than
emit all the trace from CPU 1 followed by all from CPU 2 etc.
Previously there was no way to change the interval from the minimum of 1
cycle, but custom intervals are now supported by the driver.

Drastically reduce the number of timestamps emitted by increasing the
interval, which is more than enough to interleave sample generation.
This reduces the size of the trace generated.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 47b4e386cc53..5e7d09b7170c 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -70,6 +70,9 @@ static const char * const metadata_ete_ro[] = {
 
 enum cs_etm_version { CS_NOT_PRESENT, CS_ETMV3, CS_ETMV4, CS_ETE };
 
+/* Default timestamp period of 256 cycles (2 ^ (9 - 1) = 256). */
+#define DEFAULT_TS	9
+
 static bool cs_etm_is_ete(struct perf_pmu *cs_etm_pmu, struct perf_cpu cpu);
 static int cs_etm_get_ro(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path, __u64 *val);
 static bool cs_etm_pmu_path_exists(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path);
@@ -458,7 +461,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 		 * Timestamps are required to interleave samples from different
 		 * CPUs.
 		 */
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
 	} else {
@@ -481,7 +484,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 * timestamp tracing.
 	 */
 	if (opts->sample_time_set)
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 
 	/* Add dummy event to keep tracking */
 	err = parse_event(evlist, "dummy:u");

-- 
2.43.0

