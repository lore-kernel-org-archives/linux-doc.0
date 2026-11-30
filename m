Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043383;
	b=xWRxx5BfHpplkqutAxOBVRFP3eplA6rHhFdU/G/sChISnBOYC6pCGMxJQ86L+ZJePGxD
	 7hGP8TPTdbFrBGN8l2HaJPV65QAFhfMag0WVmAicCgFIXCLbzCSTfQDbD1XaoPteHfvhE
	 OnLZ9imu+Lk3+Gx+UnDzcvluPRU+nkoFwtUp3va7inl1XR8s9px/tgIXtrCKCbOXMLu1p
	 pIuNe6dvNhLkHRSv/FFp34w99bYU1aD3bWV9bBsrFW2gt/9+ALtepSJilZ45m/BKqdFCV
	 esUfNZXhvLPMz6Qk9wmkpisqOwtSTDisVFyn+cj1e3SYdQRub1OrbkZdftMDKxLncXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
	b=Grf1IvTx2CXxPGdc6FFEmZCdhjtUgrEVfpqzVW/KP1s4zvVRt1Q43lqsGh2/1yfEG5cI
	 EB+f2ZQ3wuUE25i3AobTWeyNGLyDMnA0729CnMMwx1UC9Q3pj3VJaphEeC2nsMLi342rU
	 Hdj8rb6wkn3yo+ZA5NSv55QuCAedSm2NQAuegyz/T8umZjGkHTsDT1GSLdoOpWLT4ov89
	 DD0vGP8kDGWoKJP8XpXe6BlY18kPZSfB/LqatcwVdq/fTLgl70Ix1bgIfwXa5/MD4ESde
	 nL38wWevV4zIioYSjG/3DQI9AngXYjH9YLUespz18XzMPhF/DPX/PNXamrF/t7Fi0HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="R/XmzgCs";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA060A2615
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA060A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R/XmzgCs
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb606491faso54457025e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043381; x=1796648181; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=R/XmzgCsc4wAyxX59hEj3LZNNluR5n2s5hJJFgTd3C7d4xfalVu8jnkpLFdq+JxsjB
         oofHzWc066DpmAKPU5ozDnIyal5OmqPlT0Va3TACnI5k4shhe1FJnRI+ogL0GjtaJqwV
         s6d7I8VshsKBm19xfMsTW2pTtJfywN6akLDAQ00FDNPvs/B7iE8E3dhCslGzEpoFiyQW
         OhrozgOzEHF/Z8J1YahaPf6zOewuOdNB9npsPzh4KLM2UBpiVkz40LZXl1W1lsG3wmQ4
         6mN8h1iRaWRLayNcNZ6qLiKg968ee5W94+w2OYKebyabbXf0ESy62hZ0s32KA39PSK4T
         DU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043381; x=1796648181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=VGkPQ90AMHqHs1AlWjLKpPO/zSMsQcSBFrWaZouk1ONHM2vCHSPruCnAD/0JhD3m2I
         s0luADAsCb422urr9eFAV+ma+NHcWsZEvmADLRYVl+YeYSSZdT+GGvq3luAtUoIcEyu/
         YcvZ4d/5KXM7AQ43J9WqVwlFhBi81OJ5CLkUBIr68dX1sU+1H+TQpb26MAO6tnG9jp43
         eP5cg6h0w8+tziQmAh68MVPTxZbCy1nWYef79ug1TuaZjs1469VSXKMfN2NZ1T7nGuYH
         LXgXDz07jw4ZECu+RBd65+VY0IqL2/kwdKnyjDmXZTVEfk8f16uF1LDNnpYPWD31kn5p
         mkNw==
X-Forwarded-Encrypted: i=1; AL+hErFy+OFaCSDUOlX9ZOdABr23PCdMfZdU6b0x1Tzcb+idyXR1a/bDnOh0bitah7TKjMzZR/HG00KkIkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eGgOxWoveQr9+fwzhLOPXgOOtAY2YWm6gR6xkQlg+gzUeAnrV
	h33Qyv5pMu0mjCqPeVU0jpPQxUCGBz3pvCXzKKQvN6DqQlv2fwmiyiXiAInG3CQzZYE=
X-Gm-Gg: AZFdTZcx4pHMIMX4gHW8FpQCXJqXfmdk9LcSUU6r7BpRDnd/lpwtUAD7QfSBqABQfaQ
	hc2wLQbsWsPJ+wrv5tzc4wNxweR7OYkWR+gwXoio0Wge0JHxsgxymDAIAnt3XzyRe1helzHT5P4
	m70dTS0k5Fm6BhDU9ZysepXcmJ7qF5uIe64nZWGKWqbyqMmHPHcyk9+IPtcG9u+MyfqcU+HC9vb
	4u+KW29brL0M2FBdRSOW3EbtVwk8Y+rhCIeBuDAANiq70q1MohjcHabHjA2L3ikDuM8CURGVOAN
	Mdynp29bV1ViS2/cEumhlcbykO+a9JFos4LUJosmt5HPP0PcRDLUbizv3JrNQlDs5amNALgn5Zu
	Xlx52WHO+6lLauTkjJrhd5yfJiz1V8MGNmIdZ9xGxnuji4l4Y04jIl4OR2z+Qibh24OclBN9ilL
	35foPTW31bFIDsgoSUCQKM+9j6Nr0pRzGsB+efPiD6/hU3zaz58OpvzbpdurPs6TeMey6pDx0ff
	rUd7Xny7lP4Eeb/m6iTAt8xQa/Div1ICgXnNF6QF1bt8H7gliPT+xyMEGyRGnwzXi8PvOL/xBV4
	RNFfsg+3BMhZjRSJ+K4vk2Y+gShO/wo3
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr687408385e9.13.1796043381519;
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:30 +0000
Subject: [PATCH v5 18/19] perf test: cs-etm: Test multiple per-thread
 threads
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-18-f1bcc4d18c9b@linaro.org>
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

Launch something that has multiple child threads, attach to it and
make sure that all child threads are present in the samples

This will only work with 1:1 sinks/sources, and looking for TRBE is an
easy way to guarantee this. In theory this could also work for ETR
sinks, but we'd have to attempt to record and skip if that fails, which
would make the test silently skip if the record command started failing
on TRBE too.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../perf/tests/shell/coresight/per-thread-multi.sh | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
new file mode 100755
index 000000000000..bace76cb6a51
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -0,0 +1,76 @@
+#!/bin/bash -e
+# CoreSight per-thread multiple threads (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-multi-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	if [[ $parent ]]; then
+		kill -9 $parent
+		wait $parent || true
+	fi
+	if [[ $perf ]]; then
+		kill -9 $perf
+		wait $perf || true
+	fi
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+# Multiple --per-thread events are only supported with 1:1 sinks/sources
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+
+# Launch 2 threads to run indefinitely
+nthreads=2
+perf test -w named_threads $nthreads 0 &
+parent=$!
+
+# While parent still exists, wait for the 2 children to spawn
+while kill -0 "$parent" 2>/dev/null; do
+  threads=(/proc/"$parent"/task/*)
+
+  if (( ${#threads[@]} >= $(($nthreads + 1)))); then
+    break
+  fi
+
+  sleep 0.1
+done
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent > /dev/null 2>&1 &
+perf=$!
+
+sleep 1
+
+kill $parent
+wait $parent || true
+unset parent
+wait $perf
+unset perf
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" > "$tmpdir/script" 2>/dev/null
+
+# Check all threads were traced and they have the correct thread name and symbol
+for i in $(seq 1 $nthreads); do
+	if ! grep -q "thread${i} .* named_threads_thread${i}" "$tmpdir/script"; then
+		echo "Error: thread${i} missing" >&2
+		exit 1
+	fi
+done
+
+exit 0

-- 
2.43.0

