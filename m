Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278526;
	b=c8CKRXF7I0oa1VECAVlo9qFgYvjVWCHutwteLKxSJu/CZGYF6kHl4H423/9rytCRcwhR
	 ZGsTGTREHZpyVZ2pj8rb7JqHSLty6/qNXNSrF783LuEZ11BQg6EL2I+VGhmWvrg8xie5b
	 KoKG9thFIe5OaW9kJpr97Y+P+L3tNzZpaHQT/ID0lrKnKyAetAQbIVVbSQ+d83W51oX6i
	 CgfUu5liCWzhGDRQ0TjMCGe2iXOLyQEPdixfI+S4PF8edLhhzssyn5vq7KxpcCqA/vNf8
	 J3oymt0sFUHRPnfVZKOTnbg25h3KP4fG5sfdBT8jbSw6Ivs8z3CEz6FfDMEnUyyZd4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
	b=FXC+o1YkZv64fte7SmNXJjLbYJoY5Tlnws+b24gI4kiLRfvNEhO23z/hQBTmvZohMide
	 FogF0CISSZuTm0RpQfaJaaqsUS0PKtM9peKoLdQSO1Vp4jtCU/t+d3D2blrQ8ryBzkkzI
	 FtskHnllOxOqSP+jRwdREB+rSKddzSLD12RPoOdwm/UpSYOlTbT0B+QY8SLrr56XoQeEd
	 TG804FY5mpirGYIhNB37HqInDcLcelj7Ghf1FgI9s56Pd6tXgUikCPq+5mWf1nR8SfjGG
	 O/DWJcEZGUn1V+RMW3mCdCbA9HIlXbTHjG/hRcGgyjmrFNnCJ9bi4VztfDL14X9tJCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F2F606A322
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so16240085ad.1
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278525; x=1798883325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=lV2nUAYVHVgGl8yq1k+KdgXJFX8I12wmojAVESMv9ccRmZOWrclEYVjsMCOZw3R1Vx
         mh05qXj8MXAEyLfO7RwaE23kF7ShvxJk71UiexK27dlQWp1Kk96pbte5VhtyMysCvfRM
         l1ZMQGHN+t/1V8UVtRC6EaxxCPPlNGagkN/Q5TmU/XLdlzc7uYsMRNOx0pomabn6yoju
         OOCbUConKWdHD3Hl2Dz6XxlwF55gJoyB7S27ef+z1XrlhhK23YFy3fCVONVCnUrn109v
         +dW7EduVGu7K073yiHrBF6hOcHqocNoukXUlnnbrJKWYSlfKkzGG3RE5EmHlJ1XRidun
         wrfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278525; x=1798883325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=cG43o+krnaaMGCtA/dcmkN8DkIl5axGo6Jdw1YUx2kYhMqIlLwM15TcT7zUD/93E3F
         yutFxj3G1cK7qWAhc7x0hasWZG/c0+ZDncEgmPX1n1p73WqZrRTMM47QEKHazqk/xWIE
         zylKhhMdLEUBe55uhbR9PFHN4LLi95nUnI/GxCTHfd7APzRHyPlD52E/IrTnZizrny4s
         irQeqbG9ElL3YdwparySOU/a9G4VzGtJxVbEkVsZF9SKMnroIJ7DuzQUBweuJyP8w7wl
         IwjmM+Q4wkgGLBbIOb6exMzbKcA6QqFgUsYI4LzCvczFiFDQqEHDFHV1clA821aKCTIx
         6DJA==
X-Forwarded-Encrypted: i=1; AL+hErHs7PrEHqMxWKi52R3DwS5vipnCJBnZf2GJZe+16VTFyUUT1W3fbhJK6UKXo+s2vfQ6z3ZXQsaQ6XY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6/8UyHCnQXMCkqfIeExeOOPMxgbPOfRZuEe/WFNuZxOYPwRCD
	GVsRgHA0M1GtHlK7wmXXvFEUshIXG68fRmWJ4gazfdcHazI3/i6bBhM1
X-Gm-Gg: AZFdTZermgoWYZyp1yntvb2nkpZaNtXpMGJCFufAFxLAZteBKL8+BaSm6V4fXRr6zxX
	tRgTVAa8n0wDOO7X2t4djgMcEVQ0xs01dkLAO5S0/kwWtjgqNK6S34kZATPpenbWcnbcEgoPgFp
	G9HYtTvjywebpu0FbvmGhnF8sS4/3hLVmv05sjkFehSYBk4LL7Cx2W9ZpYTcyUo7Tl2BGf9h6aO
	Q2q0F3d+spVqd5k4s1usPZINKG00ViANP+MXk2yOA5nJDMSt9pa3u1Figp8ooaG8zhaY4chr4jq
	NBh2IUW4V8ONIUH8p5byhFVnGa9zgCs7xtf+mH2H8BLl1puwuXMkJv6x3na0LLXdNOnq7pJ3YoA
	mxZ5OZYdFwJAJXq75dDBakGEL1tZA2Yxm5TYhgxhfn6C7tq663Iijnh8JgFoO0aNSLKYQGc8+bh
	h/2W9CHgjhVmIATvtH3rxQefx4iJSOkpm4XM0oJR2J9Sa36HspGXYzGq7r1sc/jt2epyvzEus/k
	dGchyW9HPHt/3l//RBv12kY+aIkADkRyR9mQSjP4oUNz3V96Wu9Y/jjiwcerqH6jQXgnQR5bA6B
	XC9nd+uXJxMEA0mqqhQbp4tb1fgaDkPTLKbQQWKkCaNS6Bb/zBKHy4E2FtL9mPOmLDovVz51V9U
	uBeZDUSe54lURm62EJC0JjIEtMkHnTrwoUAXr2EgoKUxClz84aCBSTA4rGjFuBLaHhg==
X-Received: by 2002:a17:902:ec8e:b0:2e9:57bb:72df with SMTP id d9443c01a7336-2f7659c80fbmr96443185ad.28.1798278525553;
        Sat, 26 Dec 2026 01:48:45 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:44 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 06/17] rcutorture: Compare console version counters exactly
Date: Sat, 26 Dec 2026 17:47:54 +0800
Message-ID: <20261226094805.1081268-4-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter. Reject a missing final version before comparing it with
zero, so a truncated line cannot look like a stall.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Report BAD SEQ instead of GP HANG when a zero version is followed
    by a truncated version field. Add a regression test.

 .../bin/parse-console-progress-test.sh        | 16 ++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 22 ++++++++++++++++---
 2 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index d230410764525..0b500b2ae4bfc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -81,5 +81,21 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Adjacent integers across awk's double-precision boundary.
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
+)
+check legacy-truncated-version fail 'BAD SEQ' < <(
+	stats 0 ''
+	printf 'srcud-torture: rtc: ffff888012345678 ver: \n'
+)
+check digit-growth-progress pass < <(stats 9 ''; stats 10 '')
+check large-version-regression fail 'BAD SEQ' < <(
+	stats 18446744073709551615 'wgps: 1'
+	stats 18446744073709551614 'wgps: 2'
+)
+
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index be1e943ca4d51..22e9a3cdef5cc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,40 @@ then
 	sed -e 's/^(initramfs)[^]]*] //' -e 's/^\[[^]]*] //' |
 	sed -e 's/^.*ver: //' |
 	awk '
+	# Compare decimal counters exactly.
+	function countcmp(a, b) {
+		sub(/^0+/, "", a);
+		sub(/^0+/, "", b);
+		if (length(a) != length(b))
+			return length(a) > length(b) ? 1 : -1;
+		if ("x" a == "x" b)
+			return 0;
+		return "x" a > "x" b ? 1 : -1;
+	}
+
 	BEGIN	{
 		ver = 0;
 		badseq = 0;
 		}
 
 		{
-		if (!badseq && ($1 + 0 != $1 || $1 <= ver)) {
+		sub(/\r$/, "");
+		vcmp = countcmp($1, ver);
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
-		ver = $1
+		ver = $1;
 		}
 
 	END	{
 		if (badseq) {
-			if (badseqno1 == badseqno2 && badseqno2 == ver)
+			if (!badseq_invalid && ver ~ /^[0-9]+$/ &&
+			    countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0
