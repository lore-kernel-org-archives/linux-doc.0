Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176546;
	b=forCTZ/r78cV9uci5GiRHfpXGCjzbBwCYkbhu+3d7sAuM9VV1pGk7U5WllMVsrevk+Wr
	 k30t0rUWZmBpbve94YBX41kpLeo2xke+02Y33X0id4P7DlHnqwpb89OtTiE1WT0Xdqfd7
	 XhjgDbLFbGLmjsbHT4Zsewknz6dfd2RV9O9mV/pstEBIg+ATTYXS++5uumI51NI9EO2LU
	 A4KgfMjk407RUP32ysEzcftm9zm60XdT1kFHuy+9Ul7xhz85Mjf7zvC3dvpKyUQueUwll
	 ci50C9k2U0RJo2glBrglXCLKnrXY75yYTaQdUI3pNGColb2kaABiraHAKTKV79QqYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
	b=UA9yS+F9lJhytMyMUwpOglJJzjHuKvPnPequnPqbEKf27o1EQK+fhJeshMspmgP2SNGa
	 CbqN5FP0Znn/oK4rLVYbbWAV0uVBbk757YW03Iva1Cp3VSaCJyU/om69xJ+geVshusqQ5
	 ySmJ7Uf4SdPujy1igYRZHHBKDhDoGF3QsYtlAQlFpdcHgHMXRs/SB76m52LIJYOn3hqvC
	 kPZ+v3RZMIAv6xMnHd8LG2nOyZzFJZbUa424bz0I21oltUQzroPuM0rBAkMZb/OVVM8UC
	 CG9XIg1SBr69qDSbMJvJ5iiWGs7ew3FMhwj3JY4eI+uG2PEgSHQXpHicSeEiMNOFolA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5554606A329
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 15:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5554606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso820858a91.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 07:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176544; x=1797781344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=QyH+izMYDSF0DHDSlv5g4uJukGVrqc3sdBfyixvakaxmhHej2JwFFkgInv9iH0KDou
         SpjvtFgqFrzwsU96M6HTJy3msoK8f9gpOABl2+dCan2MqZsw9aMJZLacOdukd9AF8UTk
         c1T2ZZeMsFhwPI/blAyVHj96pEBEfl8moj6kght5y0wCpzFuRq7YJTj3ZmMRGIL5Jei4
         35yWLGNOavV0yohngT+m3watzdNth/FZ8hZ8G4y8PMfXh9XUBdHi9S5Y/cSjAtGvL0M7
         daOadywDV4T4QkcsmZmHX0poqlmmhe9tTl/3uNvLl+HQsAicYAcJmTwTPLgSAxTQwjy/
         yIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176544; x=1797781344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=0ZEa5qwpprUq/cdZe0yKkQFJ8AERKgD18BCetU6lJ4GewU2Ee2/KYQMgHpothdHKR5
         IF+5zzUxzF/TyKRe2y5oQDXHGn/BkiX9APcu+bisjDkgewWRCGx7SQLRp0P5FgL8lfLl
         D5XIHvaMZ7+lzYjLTpWlWPD5noCqBRqxfzcsR5ozFysgQrUSsj5ZA+1NXNCEkAxUmAB5
         2AKlvVUldGUKXiTv9embpkgJvWZ27LW2vTarkkjTpwpv7xAVkI4R1H94yokpgbtWwE1F
         a/3+hQb+eB9mJ8lbFzzsZ16RMahVENO53BkTFeUUYv4TGtRmpqAoSVYFeYHIyMe8z9zR
         Gyzg==
X-Forwarded-Encrypted: i=1; AL+hErGL+PRFGLF3OevXgVTeZX0Zuhcyr41kYFEL0+UXyObIn1Y/XsmcqC4dfYnbzXu03joH+nITCc6e0wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWYt7R48cuCbf1dv5cv7Y/2mhJI28WXxCjuYMNyWhnsOpHbcw2
	mtbQVV9IoN4gZytj/iHprTgRofDvEFUgCmyoT6U0Zmojj+kWbAZEH2rC
X-Gm-Gg: AZFdTZcrOpxM/ZblgoAtJYOkkFi4mhXm3NzvQtXd7IBe1B/AvOahlaFwERcFMkhNKPT
	wExwwcL3jXDK4XmGZkjmBBPoUM0z22CcUzTNJBJcJfnHpak+o8AClvwMfxgOl1HspzDOMiBBP0v
	otkd//p3C9K68aCJhEoiR3Binak59LqDR2kzPFV/3PFpfEU6rLD0F7dRwy+VBmwb/chEBptWPMn
	Z0jlxWIgloB1+mSLYOT4ym3rRAMDr02lSQSltnDUCqvLUqgzPmxWekBssIuRNoNV59Qdbg321rT
	gA+3SEtlm/hj635GWa5qluBPm4/+2EwSSfUqWz/LxkcJB8469uTHjn43nfxCAj7mih5zmfNuXWm
	C7gzO+g3m88aGKElHFxwbd0dAiqwBaA8PIhdXmXxGojgSmU1hLRsykNi8GhAG93WHGDr35amdSk
	+uvsRNeTGmef9TPU4Le1iM6YTlA8kiKnenNCUE0tjQk/4xq99bmWbq1QgIGWcjyFcIZMjs2/Dp9
	Neg+LO9OtoEfzJpc4EtmLY2KYLtxyXvPgn725spUSDzE89tL1B/lr4d8DnY4+8dJkIN9EmZ6PNL
	pf8QuUuX9FXGv1sAf1rll6cKBRR3p33f8N7MyIDq+CuzpX3vPmZLh4g0oT9Voj5XbRqSOVC6fDZ
	hOR03
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr2992465a91.30.1797176544038;
        Sun, 13 Dec 2026 07:42:24 -0800 (PST)
Received: from mac (ec2-54-46-109-165.ap-east-1.compute.amazonaws.com. [54.46.109.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm11046614a91.2.2026.12.13.07.42.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:42:23 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: shuah@kernel.org
Cc: corbet@lwn.net,
	rdunlap@infradead.org,
	linux-kselftest@vger.kernel.org,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: run tests when timeout lacks --foreground
Date: Sun, 13 Dec 2026 23:42:09 +0800
Message-ID: <20261213154209.56642-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The runner uses nested timeouts when /usr/bin/timeout is executable.
BusyBox timeout rejects --foreground and exits before starting the
test. On Alpine, even a test that would exit successfully is reported
as failed.

Probe for --foreground before invoking the nested timeouts. When the
option is unavailable, report that the deadline is disabled and run
the test directly, as with a missing timeout utility. Keep the nested
commands for compatible implementations so their signal handling
continues to work.

Tested with the installed runner on arm64 Alpine and Debian. The
BusyBox path now runs passing, skipped and failing test fixtures and
reports their results. A long-running fixture completes when timeout
is incompatible or missing. The GNU path still reports a timeout
with status 124 and terminates the test's child process.

AI assistance: OpenAI Codex identified the issue, prepared the code,
documentation and changelog, and wrote and ran the regression checks.

Fixes: 651e0d881461 ("kselftest/runner: allow to properly deliver signals to tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 Documentation/dev-tools/kselftest.rst       |  4 ++++
 tools/testing/selftests/kselftest/runner.sh | 15 +++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525cb..fa718453e 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -241,6 +241,10 @@ one would use::
 
    $ ./run_kselftest.sh --override-timeout 165
 
+The runner enforces the deadline with ``/usr/bin/timeout`` when it supports
+``--foreground``. Without a compatible utility, the runner executes tests
+directly.
+
 You can look at the TAP output to see if you ran into the timeout. Test
 runners which know a test must run under a specific time can then optionally
 treat these timeouts then as fatal.
diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38..c51fcbecc 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -46,14 +46,17 @@ tap_timeout()
 	# nommu doesn't support timeout command (missing fork(2))
 	if is_nommu; then
 		echo "timeout isn't supported for NOMMU"
-		$1
-	# Make sure tests will time out if utility is available.
 	elif [ -x /usr/bin/timeout ]; then
-		/usr/bin/timeout --foreground "$kselftest_timeout" \
-			/usr/bin/timeout "$kselftest_timeout" $1
-	else
-		$1
+		# BusyBox timeout does not support --foreground.
+		if /usr/bin/timeout --foreground --help >/dev/null 2>&1; then
+			/usr/bin/timeout --foreground "$kselftest_timeout" \
+				/usr/bin/timeout "$kselftest_timeout" $1
+			return
+		fi
+		echo "Running without a timeout because --foreground is unsupported"
 	fi
+
+	$1
 }
 
 run_one()

base-commit: 1d31c4e963b8e341d86f218b26c75bcd1107b79a
-- 
2.50.1 (Apple Git-155)

