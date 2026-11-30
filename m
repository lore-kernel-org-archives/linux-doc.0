Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043381;
	b=4yjHD7Pori4Idt/J7oQKLJTDK8ymHMkSvEeAyYnhiaBsHb1FkzOC2fDu/HvchzDIxK4u
	 dc6l9p4HzTLIu+KhLrQNIR+YKl98PzYuJ5cBja/0Gdz8MAqLUgZVhW55NJkb661TiSSn9
	 16WRvFUcABxRIydPmDA2ZcF6NQ6KNo1aXalnRBX84pXDTmlgiLInTG1XqBOJEoLXramsq
	 4sci5HWDLxYQeXbcamWhcSm6ZEXXi4lWDcq9oxWCwcFhSq6vQC5GvgFqk6zQhkj7FU5Ns
	 zF5KAdM0V+cK5fL0HbiWezveGcWMI0eLWZrKO+vgDmvj7aowremM8mZxbytID8sNjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
	b=c7paYGw1hedPzwR2N7v0nb3RLI9tsunvcrzSDrt6wmk/rVcvXFze5aC6ZsbiARfetlo7
	 3IJ63aMClEAKQACgx3WHQbFQtYJLMfXv1AmTnhUhv+NYbcQ6etw7+O2pM2A5Cv4m6yJ2z
	 YE8CshfIvgcsyJEBOA4AM8nx3NfWjJICg1Wm53EpUVhxmDZ88fgf+aeI0Yok3PCKV01yx
	 qKpYx3OyleZzh54L/H6EMzeJhAYasgGeOZxUbsgRuWdernO1bgyWO2TGWX4kFoiyeBA1n
	 izWkO0Tmi46CvBi9dJw+xfloLutS281LphbIVPnTHvYTmtcBUHHPgSfFGPGWeG+7l4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9zpfd32;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A235A60A3825
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A235A60A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9zpfd32
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso55127175e9.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043379; x=1796648179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
        b=u9zpfd32NVvCxIaNEzlKfJN2jDvw0YZLAhAU8d7Hh1JR0DsoEIQwdhgqfb+J267bBe
         S3jnQKpqwUYV3ihG6IEKG6p/fruW4hUDa9ek3i987vCQyxTALd55p3sWP8G85gr6mKw7
         itYHz+APnsfsEKXo+vG8UjP00w4b+uWXHocOOyE2e0KaX/Gm8BjG/5LdY+sgUY/cq3II
         nJkiqnpFeP/Ub+8f1ViNQYeoH4ecmJ+7+Yw5Lng13+Ea1oi/3D1JjyDl2myVbl5PZSBg
         rE+DtkxCSTavpD/WtNaum5YUQPkmJqT2KEwlZWWf/7L6JfnCF2Wd5jnEmMvt/pDpqwer
         tmOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043379; x=1796648179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=whbTqgs97oDae/l8VN3rZCe46dPMEQghZjYTdzWQA1Y=;
        b=iCF4pgjdlm6Gbiwa6KnqFi6HPu7bu0lBr7Fc0/gUIAdBs/8LOZjLm/3F9zf+6+9MzU
         ryv/wSZTK67Bks5xYKG4RKe818QWPKBNzpgUf1WTHlXzV9oyHlXF1m475ubMpisa6y3a
         VGgXt7nNJFMj9sG4GFgj1XlZ3Ij/MbYOlrPuIWG2oit1KIpPHe6eV8qhVBgwIhT/l48k
         wXctPPbzZQdIvbizcGXdEZOVPB4SIuV5VUfOFMc73KT3MAJe0upExw1w0+laM2PEuMha
         Kx/z5Tn78aY66jKk9UcjheJMp62EWj37EvYz9QYn5bDIPsgSErKbIY0HYsIGImjGi//N
         NlXw==
X-Forwarded-Encrypted: i=1; AL+hErEzqwwiKFmhyoOVLQE/biHC8SJ8GXhjKH1s6YddmkUbng6DxT2krqiJUn1hH+zLEMkjhWpcIo1sAmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LFSwOoKSUgCzXc3DweT4JkFBzCsh+j/qkxuwWS6oVB+OWYgPz
	fYMdPB2GiMTL4Af77XWUT5NV1Wybvn1PTZjWsTamfw/Z0mRLsUZvgEM944lE00vGXdo=
X-Gm-Gg: AZFdTZe+qcYC0LwtdnVYPcd6FZcXabXd+H9DNVQ7QfHfF4Lh7sr8HeyzBinx4iQsA5I
	dyz+ezpGEjzhN/lqOexkY6TmrRdIiMlz9s6a/5lO37E38k4WEY3bIBoYzHguApBwEOrp6q+zglQ
	p20HwABVK13PDfhSLEK9DFYeBQg+wb4FeLam0O4lK46DVGbeHZU6JTK9fRKYDtR2HmdINCc8b+2
	2SjnPKIkqUz8cC6MJMxGNUVHCH/rHeEBXU60NLsBYLgJWXkTvf6ptYdfLjio66YkoEffQ4JdkLf
	DN+el0ytm6o1zOXwj4+6QhmCFyz1olQUn0OFrx9pkmE5lfW881NOyPbOwTQnOX8odh11U3Prs4m
	a5vYFmX7/QyTILWtVyvRb7PGAbkZ+8eCXSel2unPjAguBi6figWATfL8hgLZGVSS4V9m5GqukZA
	4Im2nsL1jmCoJLvpGK7WfD/hDZO3hCAPh3zfEZ0lTvr7LYUyP0GIzSGBm9untIbQHrj4LxHEObd
	WCYHytg+APta9grt2JrFy3voAAs/yUb4+BO+/PMSQjr8ulOxvQWOGU/LCztTp2HU4hd0+tRpHUT
	5KkleTEIwgmusfqpRsKBPCRrFaKDSien
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr656669725e9.3.1796043378957;
        Mon, 30 Nov 2026 04:56:18 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:18 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:28 +0000
Subject: [PATCH v5 16/19] perf test: Allow infinite named_thread loops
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-16-f1bcc4d18c9b@linaro.org>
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

The following test will want this to run forever, so add support by
treating 0 loops as infinite.

Convert i and named_threads_work to be unsigned to avoid undefined
signed overflow behavior in infinite loop mode.

Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/Documentation/perf-test.txt     | 2 +-
 tools/perf/tests/workloads/named_threads.c | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Documentation/perf-test.txt b/tools/perf/Documentation/perf-test.txt
index ca58f8d6298f..b5ad77873807 100644
--- a/tools/perf/Documentation/perf-test.txt
+++ b/tools/perf/Documentation/perf-test.txt
@@ -108,7 +108,7 @@ OPTIONS
 		nrloops: brstack, context_switch_loop
 
 	'named_threads' accepts the number of threads and the number of loops to
-	do in each thread.
+	do in each thread. Use 0 for an infinite loop.
 
 	The datasym, landlock, deterministic and callchain workloads don't accept
 	any.
diff --git a/tools/perf/tests/workloads/named_threads.c b/tools/perf/tests/workloads/named_threads.c
index d051d41a3cfe..6672c2f77684 100644
--- a/tools/perf/tests/workloads/named_threads.c
+++ b/tools/perf/tests/workloads/named_threads.c
@@ -11,7 +11,7 @@
 #define MAX_THREADS 25
 
 static int iterations = 500;
-int named_threads_work = 1234;
+unsigned int named_threads_work = 1234;
 
 typedef void *(*thread_fn_t)(void *);
 
@@ -19,7 +19,8 @@ typedef void *(*thread_fn_t)(void *);
 noinline void *named_threads_thread##n(void *arg __maybe_unused)	\
 {									\
 	pthread_setname_np(pthread_self(), "thread" #n);		\
-	for (int i = 0; i < iterations; i++)				\
+	for (unsigned int i = 0;					\
+	     i < (unsigned int) iterations || iterations == 0; i++)	\
 		named_threads_work += 3;				\
 									\
 	return NULL;							\
@@ -65,7 +66,7 @@ static thread_fn_t thread_fns[MAX_THREADS] = {
 
 /*
  * Creates argv[0] threads that run a unique function named "thread[x]" which performs
- * a multiplication in a loop for argv[1] loops.
+ * a multiplication in a loop for argv[1] loops (use 0 for infinite loop).
  */
 static int named_threads(int argc, const char **argv)
 {

-- 
2.43.0

