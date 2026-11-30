Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043365;
	b=LQnHXDxipLcsuSDkz8PxRv2no1tnwD7A+J7VxfZVUPIpESkzppNCd2sk8ZBY64POFiC8
	 N3Wf/isZS7qOqeH5oXluuzFcsyi8lfilMhhPvpO2se0ZYQPnCvGLNFFeHhMsDeJL7NiMu
	 0GAfd0gXv0HCqGijYcTvOPmNfdYF89yZWfxM8NftMUuC6A6RyGebRu9YhI69b23IRF8qr
	 teA1tEPZ0chgx5E4uio+M3bOoWsQXUze1Bc21O25f/IETzurB5EjCxENWKmoX56HLXU9g
	 j+oV0AGoFd554N4Ya+g8FhQdEK97clvVpbvLvwTRVT75uNrgPR8KFi7+PZVHhfna0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
	b=zp267P8yG6fb5blDE45oiKJSnTlcsvUdl1Mn+XBe/GxEEcc3FJOFxcZkMw/St3O5Y0kG
	 Aq6CMRCa0e9OqByfSxD8mNcsFLiQKoplDKgucgH1bNbicF7LfzGvK2KnrAkoEI1pwlFNN
	 hcUffEGDzolyTBop+UXL9JvfDhbh87EY2ywgMohLrSJYaen23E5aBmIEPLbCo39nMzI6e
	 ++CGK10foCRieeU+7nQKZoJ83Iz6LWQBW1TBRfEqvjS1N9+7ZgghAW5iJIm6fc5IOHq6A
	 ZDfpwHmE26iJ+JvSUVT/7unBUSUfxcUIfckci0DLCPDrc7KAlwWM5CMWlQQpS+418fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tv7bbTO2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EF4606A33A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EF4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tv7bbTO2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so51678805e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043364; x=1796648164; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
        b=Tv7bbTO2yGvQgCrE91Dl56pk2C9TM2cPisF6Dnnj4RcB4sd7uxsrCPj/U1DoVy5yNR
         Jnuui+LxXiGsSGuv4i32vRONqs5tTpsv+uQOL1Z5XZ34FIP3azRmOO2+9AnxOPwbHEMI
         1VnZRSc9G1iofuu1bz1cknQRW2Bwi0oUWQXLcBocQeUMqGIowKMQHj2hvCDP1SfT0Nhx
         gC/7taPjiuerEaCAHI7CaUlZyQHU5hRn0OGdd2g2ejyav3xvWGBmXBBKPh3HNJa3AB95
         yST+d5dG1/j63ah7BStLaBlJmluYuoyIbXhiBjet63P09NB7tsULquoq4sipNZ/rAYB/
         2lUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043364; x=1796648164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
        b=nETpRa9eP+No8rTteAYZh7YZ3zsKNAmoSLStEfF23tH5Gf16ExYq6HgjrbCjOVkP4i
         pW8ATFbkfh54yRG84K6xMOi/824YC70kPMysHAHtXOLMPrdTIxynfN51NqOvlizuLJOC
         JXsnDAnmtg1x6yoO3o2yubArLA3be8bWzGP2HeVNgV83QwAH9Noqup4fD/ttBbd1RzOG
         hqjRqVenruBgzpt9p/GRtnvYl5ttbbjKMoSSFXkuYMCSVKvnW3VnIEF4xGWoG+ACbOko
         6bbxaLYd5l3nT0hZWz7Miqx6Z1v7seQWj0DKf9+0K9artlhc3e0ZeOUungWw4npXHVQn
         KoFg==
X-Forwarded-Encrypted: i=1; AL+hErFj6IFbf2AzGjDEPg0ltVgeujFY/jnk6eM+g/JxTz2TH0Lsxw/psj/cGudiZUj3du3nYRigTQ9FR9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZNBB03E2xgArj7vOzUTEyaGDGWBvTLfNL1SyWFzr7wS413HNA
	VvY7jWs2d3pFiizTksXWLYNNMtWHt/80848a+/N/lvU4stCHRe+98u7vMgJW5jB2YKE=
X-Gm-Gg: AZFdTZeDjJxJwtF7zTgXhnUecXgueRc0fF3J1GoRfkuJVwuvZUQ7ia+vQTbhIG9TM7Y
	OFH7Pju3BmyVctJ7J2FOqqKiV80FM0XuPUthFeZ+zG+v1T2+3hApHaGiUuiYldYR/cMP7//UozX
	7FbOnkewETkHZhzlJ1mKKb2RYTfcDqSUQLdqTwpxK8rUJ9DNNdTdqW9YnVp2MSKARDUFKOk3+r1
	Oy8mMYyQibQkUnWx2xHdJuBdjqv2Rz/+UROk8Zi9WoRKI+xz6i1BKeye2W9IrawAxAYViCVpMLB
	b7sCoSP8V4ODMcTXDpz/wMZaJrv9mJcRzcnigIoSBGZAz+DDmd2iNcnEZjnbUuTKIJ7mrSDQNhi
	vJtcsorNN1Al91G1xlq9ieoUCK1FTdeXxBkbElOq4G/O+qKGeH2360RJ9Cz8YtCwUmoGYB+Gpqf
	SO5yjTobK5TsCI0KvWMkOf0tvIS3vP4f64/DgFIA+JwFfuGoixryhiIGA+qgKqtSBc/wOGvZ370
	Xj2xi9C6ff8OUhJPKkmDgcY1ITCTPKQ5tH6s8aYPtacuKbqyM88qxrptIPm+j/ZsdEv4Q81EVBs
	WGVIOKiRLlAiTgmcKy8UcJrAke8oHSjYpyyjhZ/6eTP7F7dpNQ8NjA==
X-Received: by 2002:a05:600d:18:b0:4bb:9001:1aa with SMTP id 5b1f17b1804b1-4bb900102b8mr501863055e9.10.1796043363707;
        Mon, 30 Nov 2026 04:56:03 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:03 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:16 +0000
Subject: [PATCH v5 04/19] perf cs-etm: Use per-CPU queues for per-thread
 mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-4-f1bcc4d18c9b@linaro.org>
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

This makes it easier to support multiple threads without creating a
decode tree for every CPU for every thread. It also fixes the CPU field
of synthesised samples being incorrect when the CPU can't be retrieved
using the trace ID in unformatted mode.

It also simplifies by removing a special case in the decode path for
per-thread mode. Per-thread mode is now decoded in exactly the same way
as per-CPU (apart from pre-initialising the context).

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 6f981ea53ca2..1045960cb126 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -296,9 +296,6 @@ static int cs_etm__map_trace_id(struct cs_etm_queue *etmq, u8 trace_chan_id,
 
 static struct cs_etm_queue *cs_etm__get_queue(struct cs_etm_auxtrace *etm, int cpu)
 {
-	if (etm->per_thread_decoding)
-		return etm->queues.queue_array[0].priv;
-
 	if (cpu < 0 || cpu >= (int)etm->queues.nr_queues)
 		return NULL;
 
@@ -436,11 +433,7 @@ static int cs_etm__map_unformatted_trace_ids(struct cs_etm_auxtrace *etm)
 			return -EINVAL;
 		}
 
-		if (etm->per_thread_decoding)
-			cpu_data = etm->metadata[0];
-		else
-			cpu_data = get_cpu_data(etm, queue->cpu);
-
+		cpu_data = get_cpu_data(etm, queue->cpu);
 		if (!cpu_data) {
 			pr_err("CS_ETM: Unformatted queue missing CPU metadata\n");
 			return -EINVAL;
@@ -1304,7 +1297,7 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	queue->priv = etmq;
 	etmq->etm = etm;
 	etmq->queue_nr = queue_nr;
-	queue->cpu = queue_nr; /* Placeholder, may be reset to -1 in per-thread mode */
+	queue->cpu = queue_nr;
 	etmq->offset = 0;
 	etmq->sink_id = SINK_UNSET;
 
@@ -2197,6 +2190,7 @@ static void cs_etm__flush_all_stack(struct cs_etm_queue *etmq)
  */
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 {
+	struct cs_etm_auxtrace *etm = etmq->etm;
 	int ret;
 
 	/* The current block is not finished */
@@ -2225,6 +2219,29 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 	 */
 	cs_etm__flush_all_stack(etmq);
 
+	/*
+	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
+	 * different threads. When the TID from the AUX record on a CPU changes,
+	 * re-initialize the thread using the AUX record/buffer fragment TID so
+	 * we can start decoding even if the context ID packet was cropped or
+	 * they're disabled.
+	 */
+	if (etm->per_thread_decoding) {
+		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
+							CS_ETM_PER_THREAD_TRACEID);
+
+		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
+			thread__zput(tidq->frontend_thread);
+			thread__zput(tidq->decode_thread);
+			tidq->frontend_thread = machine__findnew_thread(
+				&etm->session->machines.host, -1,
+				etmq->buffer->tid);
+			tidq->decode_thread = machine__findnew_thread(
+				&etm->session->machines.host, -1,
+				etmq->buffer->tid);
+		}
+	}
+
 	return 1;
 }
 
@@ -3307,7 +3324,9 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 
 	if (aux_offset >= auxtrace_event->offset &&
 	    aux_offset + aux_size <= auxtrace_event->offset + auxtrace_event->size) {
-		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, auxtrace_event->cpu);
+		/* Old per-thread files have no CPU (before v6.4) */
+		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
+		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
 
 		if (!etmq)
 			return -EINVAL;
@@ -3320,6 +3339,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		auxtrace_fragment.auxtrace.size = aux_size;
 		auxtrace_fragment.auxtrace.offset = aux_offset;
 		auxtrace_fragment.auxtrace.idx = etmq->queue_nr;
+		auxtrace_fragment.auxtrace.cpu = etmq->queue_nr;
 		file_offset += aux_offset - auxtrace_event->offset + auxtrace_event->header.size;
 
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64

-- 
2.43.0

