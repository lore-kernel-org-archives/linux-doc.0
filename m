Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043378;
	b=jg2NGlFvDlt1JeG6BgQbaswzoa/rqLvdZmwpWVyS6qXOjvlbAPLo3aPmOE/kFwvWxQhN
	 PhRxgDoQIlHj00m7dVE7tG9lIMeZq0i5JS+UfN7xXD2pqye5z6vnzpuwEO99N1dz8VqNx
	 e30n1KP5u44SMabu3uYDU0DakvqcXiEQUIn73c9Gge7Ujf9Zsqc03IKcD0lWy4SDy8e//
	 rMLNGjV+OBNHz/I4ggDu2hZNnootECEcDq4OVsZmhGTSaoPNX1ZoNiSab/Kl4Lpw0wCU2
	 ZXQU7YRsNtIw7SiBRjZdVL8CPgsrAUZbGVz4xr8X5tIVw7YhAzIEY05ie/PSzpzPChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
	b=x2viaNT/wvAgxFkITZkhgllShRqsPlU5Fw0AP8HDSYU6cIGhmQzPVe/bmaNATjH25N9f
	 KpzVm0WyKFv3gMRbC4aqT69rKA24eREx/DsqyxCKGlM9T/AmuxxNBI4gqTA3fxwePO1mM
	 QJf1MGhY69KYpuvTCTf5eKg4yBYhvEBXWY7SoawEGM1/cQEok+x7htPi1u5vNJWO0SWC/
	 OYsmEJPjctnpHoFf0fjjA9n1W7Y6GJUx3weTu3cctp0dWS4C7a0vZcH17t+kBV5XMm0Y0
	 PL9mBSGfGAfKTv6O+fEk4wr3RgkpFYZD2MuVNk1cmwnZNzlADqiyuFLlFwvpfwfwCDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocH7Gj21;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87CD606A6BE
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87CD606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocH7Gj21
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so51680475e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043376; x=1796648176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=ocH7Gj21GBU7awmdWSN96SLoM18rDJmrrml1vEuDz6x1eORAYJWhz+bSkzcC+8kfEP
         7fh1YOE12UxOPr6be9wZSCgCsDKBuB15Fvdp43JEiybzyRL74NBL+SmzrKBIlJ+EPOHG
         zOdMHEvqAtNlS/gOb58Xh4jv2r38NZCZIriUQSBon09PDmhKRIcfZn8Tbg3K/HslrQUC
         h80AYV0+ve0LKN/wIRvsI1EntlClKMAUGcQIWgvcl1MtDqQSPCcxo6mWGO5wCbeQpNaK
         fFioq43wAnZ6PkzCZCAmxSZCwyuTid3N9GJAvB3Ri6x7XqL3evSmwTt+d78flwb18mZJ
         /GVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043376; x=1796648176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=r0tt0zOJiyWQHBaqfSvjk0US5TQJcgW1cab1O7ORO50XoAyddwQIYF35kbT8lXbBbf
         xIdfVgxrfl+hDsgOviXqobJM/U85eSNbAeWSqnk5P8jGMUkG9wnNW++D1vaWIrRpq87c
         DIp8BJKP5vULu+sI0/bOaj61Y3OXFV/rqEW1k3E1Zczck5XRIbdYUoypu6gI7fFpoV0b
         HoimdLLmApVzbxhE9AIyHSgEwvwTdpWejNvYf68XlNxBH/CE9cdFxN9HwbUV1wKe0eve
         143Y79Pj0FWesJ7lK2TKOau5hBJ41O3FUKmrqvuHqWIgEmPhts90KZTktzH/UeOYx2V+
         JN9w==
X-Forwarded-Encrypted: i=1; AL+hErHWxPQw1VvLk5aid/efX7F0t8f10SJ5znqjLNYbycfpNxSMGeGO24mZI3i1ehLCJuwN5anOYX/iQ3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o7RTfmXFxlL4VmMrAdxUv9WrpHSC+BzDT/uFqVgHjJeWoDNLK
	Taw2dS5tlKmFcy7iyZHfSAqU2KqcDe8k2yzArK1RV/IJym0EfAe0XIvu1YgJjQVZrFE=
X-Gm-Gg: AZFdTZcE2XYT3otrVzg75VLrUpQVj0TdZNugKaw/NxfbjZFjp1fV6EKMLeIEoAxed5H
	WxoymH/b0c031/azUEos/54w1N8a/6PqwGUaTRETsV/a3hCgmwcdW60i13hdM95PCmbhzQviLyL
	qwBlPBWabbuMhatyyutqWm6YJP7zRZpZENTquXMsvuGUFivg1+rgGxgRdNFlu5cEbR0kNZqbCKb
	IaLEUG+f+Y7bxQuoJ0hGeODmaf5xxmQjkh7Xa+PAdkngv9nB+tbvyH6L0qk7l/n8QMVSlz43Q2j
	ch3SQIKRkRuhzq/zOnjgPbuOnQmvQl/9AROvAICS9LXd1+B2wjkA4KVz/Kd1xOc5FboG8Jhk1sD
	bh24l2+ZVfvTIBTCi4Th7X/w/loG2RTbaXilndHcU4edenXO5JM8/hQtUx7vRyEWj91ld3uNSCc
	BiPAQmZggqvDVvjtYozcEU3zvve7ptVHpaRUrpl1gpocDL51qnboXQDTNgptba/qsR+7ZEUVgYm
	BgVu51qZK4VnUe1V/hCRxpJvyVREtgbQ497l8lmFoyoezLUYuDgg3ZRlYiB/7oY45AwocFgb+xH
	yvB2eM/3YmpDQrXW1Q/hEnHbQ3LDGd0w
X-Received: by 2002:a05:600c:a11:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bb88812c92mr698234405e9.18.1796043376370;
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:26 +0000
Subject: [PATCH v5 14/19] perf cs-etm: Don't print missing buffers in
 snapshot mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-14-f1bcc4d18c9b@linaro.org>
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

The driver produces lots of AUX records for trace data that was never
captured in snapshot mode. Downgrade this to a pr_debug3 message as it's
only an error in normal mode.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 66a2dbc856ac..a75b550f1267 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3380,6 +3380,9 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct perf_sample sample;
 	int ret;
 	struct auxtrace_index_entry *ent;
+	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
+						   struct cs_etm_auxtrace,
+						   auxtrace);
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
@@ -3433,8 +3436,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
 	if (!found) {
-		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+		int level = etm->snapshot_mode ? 3 : 0;
+
+		pr_debugN(level, "CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+			  " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
 	}
 	ret = 0;
 out:

-- 
2.43.0

