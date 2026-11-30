Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043379;
	b=3VYfAB17bLEPwhNCz+DxjcDYZM/yZJZ/1RYlR/pUFv9y0QY5mWND3wWs+f/oE4whuCL0
	 iq4DTlEO9cItUR80n3Twxr382hxFAw1b2X3Toc8ifukaBvfGPVoZRdeBhWdF0EBfcstYf
	 lLnDOr/AoCzJLwkhuuAB49S8k4gkmHp/H7iEUCVY2RkmIIG+fAXH7UeI+NO2ieWLuBfYb
	 nvMnmFhbIqF08StldiL19iqm6DBiPlTs7dvlDyS+dKFf1REKwSAUDqymJbv/rQNhEei1H
	 TEMsq0mW4VymKHALc40Ez1+/u0dLZYSEq+AyV9FWvzYe6hcruerpE9PEv92Pv+E1DCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
	b=fmnXwb3585RSu9KS1SieTfB34H9kMBPUx99M2Mnlw+OfC3tXisSh2B/DzerPSCDdDG9y
	 Geq9sAzcrFR4AOOFmtSWS2Zt3v7MFyfFgQu6YkSbnlF5usuknvHeJq7cyITxUa1+9haPC
	 pEST4VIn7VYjVh65h2Eyg+cCzZpYzA03r9MJTd18iSIcMBdmT+b8ycmPhu/UwWoZBCXuv
	 /mXbzhWRAJdJdyfhq5jbuQIzclqdDIZ/b2yPSGFhl04SXfVfsg7mmLpS6yvcFot36rJ8F
	 Myq2yjGxj8F3pfWMmWjYCh/1JrHDRtkcP4DvAwQF4xy/3/E21xgi4YvDKrpfQvhP2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dl5fk+ON;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636F860A380C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636F860A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dl5fk+ON
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso98705715e9.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043378; x=1796648178; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
        b=Dl5fk+ONECWquD7rH8fqTm0IwJI7Nsa3flUb74FKSe0Yg9UILPjz0gVwcKkY6y1c1v
         Psol09FdxC0lutFx1mDyK13x73VmGuLsesjV2YnSM4EwJfW9upMcUurH2/zHMAwz58tn
         xeUV4iyWoL+1BTil2TiSE8HIUHFSDruXxi6q9GNoobUV5mrbJcJ7YR4sBtu/gesQR4Q8
         4sJ83Jr1Jim0dR9RYYve/i1P5WcqgkuISrgJjQ9FJpbEhC0QBBLYdQ7GHRHDDhlzSuBZ
         r6zKguF2tusY0hXe/2H/W9kugw5XHukEvL7jIfa18xmADGSpZ4mQSk48oJPEH2xUhHkn
         BnLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043378; x=1796648178;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZW+FRdzvT/p/aouMIfUaY9GOcbpuSIFHLcP+36Vm3Y=;
        b=pOXwglqKry2MIvEsIixhcsGUlI4gga8fT02eSjGkTOfzAn2IWAUv8Rw5pm2/pqhIad
         qg+n9E5E1roLhMVIKR0nh3o1PneROOgezLZLpghVWtvIuE+lepk48KcVC6L0ppjF+wxS
         oU5dk4ntxhmhooMsq6m2BVYGY928AjCXcl/3JnZHo4Gwtr82/IkF2hQT8BPt85JNr6QO
         egN0eCRqM944pR5qOYW24CklfMZvTsp5Ytj0gC6+VHJN9UQNlu7ov0tO/OuABZ0q6Q8o
         PoA5OtuYPRfPPxqX+UgmwlRFzmFq8ciztSB9JpQyPRQqCOywhQQNs+8JX7jRer67XdVA
         QMBw==
X-Forwarded-Encrypted: i=1; AL+hErFAE04EfdWywHdw1Chq3txBekvd/wjABMHzonkrdtF4zwrKWuHxJLYYj9TIDDUKDztMzdVmPWEtKLk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jKp4jeSS327Hkp1lfHTjk6PTm6WvWAKfFoWyQ9sHfCGo6z0su
	C1sx6ik3nLEloBwBDDPgSJ6rJJEGvyosegcl+zzTUNNfhmTI/9Pur0u3A2DH3pKugoc=
X-Gm-Gg: AZFdTZfYQij+nkDnwokJDdOmhSu8UBUeU0ugMH4hnCuxyMnYamq1rG2ZM7OriBAV16e
	R91F9rUZ5xuNwaGTxaHmL0Fvkk2j+lUIFZILrURXaoPm9O+xS4MhaseGvVhOsYB4sPwqiY4FnNo
	P3C4xB5cm7Jt5kGsKjA4eGxqAZ/j5wfENh7rOaEFuNl6FwqRNKV+1tMKlVf9Em4L4r42N9kcW4l
	QDaRVPsNmQV6FiOC/JDJGG/SPyuDckLH83Z4PQBRW4anByY8nRhAhHGHu5egJQDn/FgIXruyE4T
	y6mywJafwz/QKdhrAj57p+KUnWSFz0zPvc/1m3+MC4tCydcYkS0EBJbxDTpKUiXau2+JgFxnem9
	swOLR8mleVQcwGH1G3PWt17koNd+U9tTC/5uSTDQijkftS5gFh+tf6nNFrfCQ2+PeGSjcHs6KN3
	RA5TvtpyZ/CDmyY3MmUzfUvhys8T3g7sRYo/trt1Aef4HZ0R0EmdBe+B3BaKShIPgv86x3Q+l79
	ZaciNmVv6XDoBQ1mi9EtreREFqYKJ9p5/RNNwx4JedlRyOcgGETamWHbwJVRs1SrHkt0kZmfLEU
	qKFFDZhfCx2MwLKWgS0X8ezhzYRVBgAW
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr167846235e9.7.1796043377682;
        Mon, 30 Nov 2026 04:56:17 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:17 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:27 +0000
Subject: [PATCH v5 15/19] perf auxtrace: cs-etm: Capture wrapped snapshots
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-15-f1bcc4d18c9b@linaro.org>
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

find_snapshot() isn't implemented for Coresight, so when a wrap occurs
we only save from offset 0 to current head, modulo buffer size, rather
than capturing the whole buffer. Coresight drivers currently use a
monotonic head pointer even in snapshot mode, which gives a lot more
information for taking snapshots than a wrapped pointer. It means we
don't need to search for data at the end of the buffer to guess if a
wrap has occurred, and we can go back to saving partial buffers after a
wrap by checking if the next size to take is less than the buffer
size.

The drivers will always be able to generate a monotonic head because
TRBE has a bytes written counter, so even if we stop generating an AUX
record on every overflow, we can check if the counter indicated an
overwrite and offset head by a whole buffer size if it wrapped. This
forces userspace to read the whole buffer rather than between last and
current head. ETR and other sinks use software double buffering, so can
continue as they are.

Add auxtrace_record__monotonic_find_snapshot() and use it for Coresight.
A monotonic head can't be auto-detected in the default find_snapshot()
by checking if head > buffer size, because before the first wrap a
monotonic head looks the same as a wrapped one. The search would then
falsely detect a wrap when head is near the end of the buffer, and the
wrapped pointer fixup moves 'old' and 'head' a whole buffer ahead of the
driver's head. With a wrapped head that doesn't matter because only the
offset within the buffer is used, but with a monotonic head the next
snapshot would either save already saved data again or drop up to a
buffer's worth of new data.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c                  |  1 +
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |  5 -----
 tools/perf/util/auxtrace.c                         | 23 ++++++++++++++++++++++
 tools/perf/util/auxtrace.h                         |  4 ++++
 4 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 5e7d09b7170c..84a5d7392a5f 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -922,6 +922,7 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 	ptr->itr.info_fill		= cs_etm_info_fill;
 	ptr->itr.snapshot_start		= cs_etm_snapshot_start;
 	ptr->itr.snapshot_finish	= cs_etm_snapshot_finish;
+	ptr->itr.find_snapshot		= auxtrace_record__monotonic_find_snapshot;
 	ptr->itr.reference		= cs_etm_reference;
 	ptr->itr.free			= cs_etm_recording_free;
 	ptr->itr.read_finish		= auxtrace_record__read_finish;
diff --git a/tools/perf/tests/shell/coresight/raw_dump_stress.sh b/tools/perf/tests/shell/coresight/raw_dump_stress.sh
index bea70d825596..c9459ded4cbe 100755
--- a/tools/perf/tests/shell/coresight/raw_dump_stress.sh
+++ b/tools/perf/tests/shell/coresight/raw_dump_stress.sh
@@ -48,11 +48,6 @@ read -r size offset last_idx <<< "$(awk '
 # everything was dumped. Allow 48 bytes difference to cover 3 frames: current
 # frame length, a partial frame and a final empty one, all of which aren't
 # dumped.
-#
-# TODO: for a single snapshot, offset should always be zero. However, we
-# currently output AUX records in snapshot mode when we shouldn't, which
-# increments the offset. Allow for that until it's fixed so we can test raw
-# dumping.
 decode_size=$((1 + last_idx - offset))
 if [ "$decode_size" -gt "$((size - 48))" ] && [ "$decode_size" -le "$((size))" ]; then
 	echo "PASS: AUXTRACE buffer length matches dumped packet index"
diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
index c7c30adc76d3..1a69a102db6c 100644
--- a/tools/perf/util/auxtrace.c
+++ b/tools/perf/util/auxtrace.c
@@ -751,6 +751,29 @@ int auxtrace_record__default_find_snapshot(struct auxtrace_record *itr, int idx,
 	return 0;
 }
 
+/*
+ * auxtrace_record::find_snapshot() implementation for drivers that don't wrap
+ * 'head' in snapshot mode, so it's already monotonic like in full trace mode.
+ * No search is needed, only force a full buffer read if more than a buffer's
+ * worth of data was written since the last read.
+ */
+int auxtrace_record__monotonic_find_snapshot(struct auxtrace_record *itr __maybe_unused,
+					     int idx, struct auxtrace_mmap *mm,
+					     unsigned char *data __maybe_unused,
+					     u64 *head, u64 *old)
+{
+	pr_debug3("%s: mmap index %d old head 0x%"PRIx64" new head 0x%"PRIx64"\n",
+		  __func__, idx, *old, *head);
+
+	if (*head - *old > mm->len) {
+		*old = *head - mm->len;
+		pr_debug3("%s: wrap-around detected, adjusted old head 0x%"PRIx64"\n",
+			  __func__, *old);
+	}
+
+	return 0;
+}
+
 int auxtrace_record__options(struct auxtrace_record *itr,
 			     struct evlist *evlist,
 			     struct record_opts *opts)
diff --git a/tools/perf/util/auxtrace.h b/tools/perf/util/auxtrace.h
index 9d86f8366ad7..980acb2dc687 100644
--- a/tools/perf/util/auxtrace.h
+++ b/tools/perf/util/auxtrace.h
@@ -607,6 +607,10 @@ int auxtrace_record__default_find_snapshot(struct auxtrace_record *itr, int idx,
 					   struct auxtrace_mmap *mm,
 					   unsigned char *data, u64 *head,
 					   u64 *old);
+int auxtrace_record__monotonic_find_snapshot(struct auxtrace_record *itr,
+					     int idx, struct auxtrace_mmap *mm,
+					     unsigned char *data, u64 *head,
+					     u64 *old);
 void auxtrace_record__snapshot_fixup(struct auxtrace_mmap *mm, bool wrapped,
 				     u64 *head, u64 *old);
 u64 auxtrace_record__reference(struct auxtrace_record *itr);

-- 
2.43.0

