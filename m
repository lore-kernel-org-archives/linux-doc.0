Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043377;
	b=oC3q6p4Xgf33L4pLAAQotGrB9wiQClnVw10q9g0odH5ctzLhvRit/rUK86duLRwwGIQm
	 gzvPyQHb6LbpGjTtwPGbt9r5WxZiONTA62NOFdMyZ96Odj9dYeSWmXHdL63H8jiXpnvqq
	 hDfq6sWzb29Y/eh/E8Sa30FY5hR2KM2hExXgl4hHJ8abBs65tzTad45+qP5OuaDV7cKY8
	 lyWUfXHOsMpenHn3UMPiuLNPtceHB34bFKmzxXkq+sfLQzpY+BTucPjL+JHkc03Xdk/Dk
	 yvkKbGKc8Aa9ZRduS0JhAhq1P/Tt9okYBjWH7G9911PZ5Y7kziZXcyrRrjAl4kiezMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
	b=gCLe3eBjBpvg16Avp0saMw00LnklahW22L2BYhqlkDK4M0sncRVHG6xZgH8jOfIoG+ge
	 5XOyyeW+IKeQcaFNg+a+x0T97kXlmNM7VZ7bGhBrrVVMN5fBuFQ0W5Cbu2Xs1Y/GB2hWg
	 wsoq/9z387UwifpPvNLcsNTocSTxDf3X2S9agETslQalo6RELkKHZcUjXfmwZWQkpwxcG
	 HmoSEE4fFJ38W6Ceh1ZVc5CFY4HWgz2hoHzdTz6Z0TC98kJ4/j5XiKvjkgrnfniDbZgpj
	 D/yRW8CMH0FHH7mCFLRnKTsCXJTPN62DUg1dWxe/vqmd8163CPm9/qDR4BcTbz339OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=if5VcS7w;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27C660A3802
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27C660A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=if5VcS7w
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so101431215e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043375; x=1796648175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
        b=if5VcS7wWaESXcBtna057/Po7gyN4wC5MwEwcOp/uPPHkO6vlSWg1zf8CMhyqssYlb
         7Rzciq07IAtvi1WRqoC9EF+lzeAPSxMdL89raflwAIFXbb6MWi47C0FGhbAPfXSaZHeZ
         Nrk05XlH0D6wdMtiYRn2180jtP35RYMBVd8DhdltCRQpKYwvfuPZF6JlKPHeGrNvgkfI
         t6sOXgIsKOvVFBzqU1/GAAtXavD4U+QA97GDJSDTQjUVeHcxQDfG/9f/snj1RQwo43bi
         xEDTpyDnSDlb+zcMlmu3adOd1cuqGZJTf5t5PVa2NK3G620AYUWGirlKo929PgRYXjbY
         uKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043375; x=1796648175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
        b=2wV/VissA0+yUwyFmmfDHp6d4UHYxRUNXLCf9RfODH1I0PjO2IyG5mrMYyVKjQCfw/
         CrDPKA87HQacoeGrlNhmsPPZ++lm/3fralPCjjh/3aI7xJ67Grr6/DztTErJyxxDYdCe
         +lfEhi7MN6V91ekuX4VNy4D4wb6GG32Yyf1rUzhQIPdJSqm8LYgD+v/Fx19eUxkEJ4Ia
         tDdhhgl0HF//L/CYjJPw5PnBovnS13Ui2IpgkfxRVD79xs48Lja7o1NcCsobGmPaa+6M
         +iuX16eL8GQIRp2B9T9stEJUpLNjZ+mj8D1J7Gt3Xc39aN9KnEgCMAqOrAnvGcUzEcB8
         DXWQ==
X-Forwarded-Encrypted: i=1; AL+hErG6wDZJPdukRR6c975ezqhJk93XCaD0GSUpoh0FAfccs5dr8l6z/7bhBU2gehKQ5zjwp/eGNKgwtt0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fRInG2XywHDutx3v2DzCB36We8GXLVHGZ4NyQTjlQrwDHvjCt
	neWrGpCl/+T28GuQDvwv0KFCIH6HRo2Fk0H5+131RR/IVZvsFt5vY91iFrwmzJeDCMY=
X-Gm-Gg: AZFdTZemgCV0i7xipG4M/KkD9eL5pVssyiQvkgL8AaHmAZEssPuCZlZbPGLL7Iw6Mnt
	3a4KFz6rGn9oRgS+e7/E1v/s7OMVDygNZhk05fJ2wc3BqRLTKsfaQou0fG0BX8x8IuS+IoTSuVS
	xPfwmvixXMB0yAbSRi5x1SyOWjLak8V/o3jAdk55/2XQO+zwTDa+0/1Qe1+GGMcH5BnObhlIGh2
	ZrobjMrrjIuNoLOU/efNCoTNwb2711r1RmqI6yRKdPTaQMbDmP33a/PdPDSbWVtNYPEWY6i7Jhg
	uOeU7XP5LdG5w7C8RlaFNYdgDHxG5iZQ6z0UnWKkQnG0cKOlixD21zSfPTzm68xmBRQY3ulu1dc
	dFF1fh0aUh791M+gAleNyZF9NqoWLIhStZPuNvCXYi36eDZm+ieGQeJoY2WAe23UwlCSUjo/ktt
	NXxbE+B2J+oW6y5s1r+iJ5Kn7e3avExHrJi0wuZazs8dsizi0z9qYcfbwU7sAcSx7n10BVKy61k
	5HGgdyxSAioOLWN2eMUfK4QMqr+cFmyYgqYBtL6k+HdDrL8u9o8moa3HGHBdHYOzOXoJaAv9+FA
	qkLDVyF2yW5IQauBmLFc2DEl2PLMdNxT
X-Received: by 2002:a05:600c:8b83:b0:4bb:60da:56af with SMTP id 5b1f17b1804b1-4bb8893053dmr603673155e9.25.1796043375096;
        Mon, 30 Nov 2026 04:56:15 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:14 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:25 +0000
Subject: [PATCH v5 13/19] perf cs-etm: Queue partial AUX records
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-13-f1bcc4d18c9b@linaro.org>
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

In snapshot mode AUX records may straddle the boundary of multiple trace
buffers. Currently we only queue AUX records whose range is contained
wholly within a single buffer.

Fix it by queuing any partial AUX range that overlaps any buffer.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 54 +++++++++++++++++++++++++++---------------------
 1 file changed, 30 insertions(+), 24 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 1045960cb126..66a2dbc856ac 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3257,7 +3257,8 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	union perf_event *auxtrace_event_union;
 	struct perf_record_auxtrace *auxtrace_event;
 	union perf_event auxtrace_fragment;
-	__u64 aux_offset, aux_size;
+	__u64 aux_start, aux_end, auxtrace_start, auxtrace_end;
+	__u64 frag_start, frag_end, frag_size;
 	enum cs_etm_format format;
 
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
@@ -3305,25 +3306,23 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	}
 
 	if (aux_event->flags & PERF_AUX_FLAG_OVERWRITE) {
-		/*
-		 * Clamp size in snapshot mode. The buffer size is clamped in
-		 * __auxtrace_mmap__read() for snapshots, so the aux record size doesn't reflect
-		 * the buffer size.
-		 */
-		aux_size = min(aux_event->aux_size, auxtrace_event->size);
-
 		/*
 		 * In this mode, the head also points to the end of the buffer so aux_offset
 		 * needs to have the size subtracted so it points to the beginning as in normal mode
 		 */
-		aux_offset = aux_event->aux_offset - aux_size;
+		aux_start = aux_event->aux_offset - aux_event->aux_size;
+		aux_end = aux_event->aux_offset;
 	} else {
-		aux_size = aux_event->aux_size;
-		aux_offset = aux_event->aux_offset;
+		aux_start = aux_event->aux_offset;
+		aux_end = aux_event->aux_offset + aux_event->aux_size;
 	}
 
-	if (aux_offset >= auxtrace_event->offset &&
-	    aux_offset + aux_size <= auxtrace_event->offset + auxtrace_event->size) {
+	auxtrace_start = auxtrace_event->offset;
+	auxtrace_end = auxtrace_start + auxtrace_event->size;
+	frag_start = max(aux_start, auxtrace_start);
+	frag_end = min(aux_end, auxtrace_end);
+
+	if (frag_start < frag_end) {
 		/* Old per-thread files have no CPU (before v6.4) */
 		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
 		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
@@ -3332,18 +3331,19 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 			return -EINVAL;
 
 		/*
-		 * If this AUX event was inside this buffer somewhere, create a new auxtrace event
-		 * based on the sizes of the aux event, and queue that fragment.
+		 * If this AUX event overlaps this buffer, create a new auxtrace event
+		 * for the overlapping range and queue that fragment.
 		 */
+		frag_size = frag_end - frag_start;
 		auxtrace_fragment.auxtrace = *auxtrace_event;
-		auxtrace_fragment.auxtrace.size = aux_size;
-		auxtrace_fragment.auxtrace.offset = aux_offset;
+		auxtrace_fragment.auxtrace.size = frag_size;
+		auxtrace_fragment.auxtrace.offset = frag_start;
 		auxtrace_fragment.auxtrace.idx = etmq->queue_nr;
 		auxtrace_fragment.auxtrace.cpu = etmq->queue_nr;
-		file_offset += aux_offset - auxtrace_event->offset + auxtrace_event->header.size;
+		file_offset += frag_start - auxtrace_start + auxtrace_event->header.size;
 
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
-			  " tid: %d cpu: %d\n", aux_size, aux_offset, sample->tid, sample->cpu);
+			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->cpu);
 		err = auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fragment,
 						 file_offset, NULL);
 		if (err)
@@ -3383,6 +3383,7 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
+	bool found = false;
 
 	/* Don't care about any other events, we're only queuing buffers for AUX events */
 	if (event->header.type != PERF_RECORD_AUX)
@@ -3416,11 +3417,14 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 			ret = cs_etm__queue_aux_fragment(session, ent->file_offset,
 							 ent->sz, &event->aux, &sample);
 			/*
-			 * Stop search on error or successful values. Continue search on
-			 * 1 ('not found')
+			 * Stop search on error values. Continue search on
+			 * 1 ('not found') or 0 ('queued')
 			 */
-			if (ret != 1)
+			if (ret < 0)
 				goto out;
+
+			if (!ret)
+				found = true;
 		}
 	}
 
@@ -3428,8 +3432,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * Couldn't find the buffer corresponding to this aux record, something went wrong. Warn but
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
-	pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-	       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+	if (!found) {
+		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+	}
 	ret = 0;
 out:
 	perf_sample__exit(&sample);

-- 
2.43.0

