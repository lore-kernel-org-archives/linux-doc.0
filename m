Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043382;
	b=uj2n0fUhIqlPi9Aiqd9JNQg4NFi9Q3eydrru/sPIxzPW0XaviyaeaJAWza+K4MU87IW8
	 LcAciatRLaTCZs6ODH9ofXGnhXqA0MJGPq9T78RCYJf9UX1FE5ytd8ZjoAAQ2NmVZkQrf
	 AkrNnMjuxa6vG1ndX/ABMvUAMfH+didp06Phc2p/Gc7sioVi7K7RTBWeLVSLy5gMFkijf
	 o64Wwo0RwKRZ0TOkI+e10FUYiFhkekravNYHYx8olNn6g4auBHwB6uMfyMHAwMa57L0Az
	 QG5GYkm81qawKJIF+ChDJq7NRTelAIB1E6jSlzuArmfCloDgyfRmv9/kFIWFpYanYTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
	b=wBi1FmNTsJVLOUnRdMVjWq5omrpfNSmQPwc7b5ESBHpwmIlBUd0j0v5abrWeJVNt40db
	 yOkTG5VRVoe/UYvcvnPLzt6cq7SfH8uuUbPR6AnGeC+xljR6yIb6Wnky9toytRJzFwS9v
	 RvCS2KDJ7hg+0RSlVEuAO7w7HQ1zYG0APf1T8kDYxX/Iq/xzdELs/NPrsnB8DXdETr0i3
	 vZumfj9cel0614rAbsT6Ra+yHf+oswSkUmUGEFj8QKxJXdom4JGmfUzjrpK39kgSFJ01H
	 9KvS07ltWaLkEC/ivgtxXT9LHobPBU3xme30V7+v78OMZpLrlj1t2vDnTlQSHV3dhmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyYmOERM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD0060A382C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD0060A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jyYmOERM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb606491faso54456885e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043380; x=1796648180; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
        b=jyYmOERMPJBaaTykdwcE+7a/egr9G1q4p+0Zd5gWZvqYjmXmqeyCAkPNg3Mu9EIXFz
         NurXwQyAHkNCy/kv3ovvhUdaTpO436QqQ93T73QF1Iewjv/mt80xwl+QPIr424vmxkhR
         9d9rOu2yhm3z9nFvXpvwhAP98Nw9W0NZqHRGCeAdYpw4HDTK4xk2bsO6VGpUNHfxf9+i
         YVxw2TI+NSC6LsiGbpgoHgTAIlhdklqIQzyFftLTwzbPoeekNvi02JXYuDwiOP1Dp8wu
         QGY0+MOGApEFfXIh4a1Pp55cU58A2cyGVlmDKu62YfD7lAvx5sRImNl6zA/3KTLheuaN
         WaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043380; x=1796648180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PU/EFB+VchMZfy9q7Y3QQl5gRcVp9NfFdbFPAQA+Sio=;
        b=ZyQvgzJ260bKdEsz1spyDKRUWNa45OCURhsnTzI3kzUwlZqfh08pk+7tPMI9KaSBV4
         4yWsa6gabILh6bTYfny+hPQX/T/TPBqnX5UxIGuGy0S6iUFjtVp3w3HTSppTP+s5RTDB
         vQKgIemhSgrEQd5kgcBNBsc5FfFkfCDAG7AF3BbwMnaxqNHlBfOULTQeLx/Stv7bOSM9
         QCIczC65YBuN89SyH4nfOCQpuJTL6faAq902AehR648ZbK6v87fxUTEmnzoNi8BE/mGt
         aTa/q9JfC9sDGSlSmHC5w7gHypF+nr4Q6Bsno549LOMGJlvss1Ma5iIe6cATDr3OoExT
         3BlQ==
X-Forwarded-Encrypted: i=1; AL+hErGICPvcH1qOFkVce5+j1rzMHLRBc36qErhRuI90fMInADJPyP5C4Dbo4w5UKHGMdyZQ0wyAmjXRwdw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qtmXVC70R/3/uz/yqfPupAEAuz/OArJUSna6hF0M2qm8GhCRf
	omTsAN5JDZs1KKMmFxoT65bjR+qCUdLNbTWl2/4XS9RIUtYvmkck3oL/R4S4ksiOhdY=
X-Gm-Gg: AZFdTZdLiLGTVKDZAXJCyZVKp8n/FInRKVob01qh6UMm4pvaKrgYAkiKPG1+nf5UarP
	7eDD4O3Wma6iDt3gwtwNf0XiVtldBaVb7bR4hMtivTP39XPTgH9FX3y3fbcxbFwf4kdKfbzmk9e
	vG4NT268NhC7AkQlI8YiwlTZRMuO8tznJ2QCwl16PYArYjzNzmlbNkAxhl7ZlfOQ7TDbqhReMr7
	0uvjOx48wYJ5gFxXqvgH+ru/TV9l/QK9XG8ZV2uwuBh+VmMRgq9uDkkcEAsUPFGP6wtB1qJdeIx
	eccilHXAIpQCjhNA9mkgQr/65FMKwbh3+fz+sUTOV2Oho+WsgO0YmL3XLlKjmwivlBlO1Af0Zt6
	/jMFmck9rz1v+dES4T0e3INWLb+jeCzjISyiFl6p/v+0FTLxcN9MT+2Op8NJ1iTdR3g6xC/+TDd
	m75ygWd4/PX22/JbpV9BS7n7wPW/qin/EUkReakyKbXtz/iN1cQleGChs0tuvYEOsBJl0kmq104
	d/hdOOLhJ6R63bFqQtUm8YvkvjB6F+cmZTyQVGso2Fv2YQ58VTR67tR52+x+Q4kiA03ZuvSfYAJ
	K2uA+d0KtNmma+TO20cMW8UGfFPB+qNeTNKOgrnjMZsKSS6voIl6Lw==
X-Received: by 2002:a05:600c:8210:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bb887e25e8mr650821895e9.2.1796043380169;
        Mon, 30 Nov 2026 04:56:20 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:19 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:29 +0000
Subject: [PATCH v5 17/19] perf test: cs-etm: Add test for per-thread mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-17-f1bcc4d18c9b@linaro.org>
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

Test that per-thread mode works when the process migrates across CPUs
and that the decode happens in the correct order.

A TODO is left in for when support for decoding in order with Perf
records is added.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread.sh | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
new file mode 100755
index 000000000000..8a1ab9d8f1e7
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread.sh
@@ -0,0 +1,48 @@
+#!/bin/bash -e
+# CoreSight per-thread CPU attribution (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -- \
+	taskset --cpu-list 0 taskset --cpu-list 1 taskset --cpu-list 2 true > /dev/null 2>&1
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" --itrace=b -F comm,cpu 2> /dev/null | \
+	grep -Eo '(taskset|true).*(\[[0-9]+\])' | \
+	uniq | tail -n 3 > "$tmpdir/script" 2>/dev/null
+
+# Check that the decode says it ran on CPU 0, 1, 2, in that order. TODO: The
+# correct result should be "taskset [0,1,2], true 2" but we don't decode trace
+# in order of the Perf events yet, so everything is associated with the last
+# exec.
+cat > "$tmpdir/expected" << EOF
+true [000]
+true [001]
+true [002]
+EOF
+
+if ! diff -q "$tmpdir/script" "$tmpdir/expected"; then
+	echo "FAIL: per-thread output doesn't match expected:"
+	cat "$tmpdir/script"
+	exit 1
+fi
+
+exit 0

-- 
2.43.0

