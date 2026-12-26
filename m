Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278533;
	b=a5tjbTzt0Z7l01P5a3SqDP8VM+73tQpDYmBnuR0DlXMr72Qr2JA5d+yg5h3JnuD+aWaw
	 6Kk+KogXyqVebXD5H9RqbTQdCZLRxcrB37UzgAExM4qwVUbUKO/2kBG1xkkft4Lms3z/r
	 F1eoFZZmaTrG+Lyngh2vVhW9Llx37cT8fJYRoYqimxvAUF/KBSPSjvIGYFZT5oNvJXNMN
	 5gKsJsssgzO1AJq8nr8ub1/G++AoWb3Oa/EDNR58R0fFJT6n6z9+zZaY9R4Gbkfd3XE4X
	 7xii3jfqUYyeYMqDSbmAhWjMsryBnJlE+srDq3mIDaH1P37laqrbpHPeO8g0Xlvmgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v1h57EbzY9moU5KkQcsl7DYbUrts67XqkXYxav+/po=;
	b=KjB3VQc2a8mZKvGWwn4ER+j08bZ4SxOO6It36fYxU3Mb2PhyTVlRwu4M9cWdZeLlKzpJ
	 VG9Zk+npM6tdEB8kwRmZ1t9xpNFpzDKrp/EhiCUs116FlebM8HcVs94fKDKoDA5nIrcuY
	 OhUEsqYsfS9Yj1H4XzYBhO3QwcIuI1Q0QWGgeVD7dAc9bW9lUzmNvtkX63yflhKeInT5r
	 g5grnVWk6j8NpydihQZ1ZFhvmZE2p71refNHDdBmTQI6t8A6KFmyJJEygeiZAJ4lswh9w
	 Lxg55/Hr7xk/RaPLoOJAsef3RCKRdTdtk7ao5xuBTutBJVY43kXeBqCHwEW2bNIEu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY1U1+6F;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE27606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY1U1+6F
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1d18fbb98so27020225ad.3
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278532; x=1798883332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v1h57EbzY9moU5KkQcsl7DYbUrts67XqkXYxav+/po=;
        b=eY1U1+6FKhtUJNrU1xgaO6gd26k9lziBsjm/RatwAaGem90CmH4R+fi6gBkCU+tnqc
         NUN7FaYnoXfmHsKBp/pjLhyp7/GE4i1w9Rm3LW1kgJrIHpMXIAMhrNOgsgx+B8JyatfC
         +dBl0zkWTKRVcnBiEtjglg/0wDcba6gmQaB/lEfbLYRKacC/7qblru45EuaBI435lSfd
         zN7c75Qha5Fokx0uspVGIgJiug0sz62NYvZ7JvqdhLWIsOJXjlx6/buMDZ66xH3JeC2B
         7RU72t/M5Y90wn9d3AneACxpeLYMr86itkQSO1QyumqOAMrj5Z877B6/EysW1UMLl0OO
         hgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278532; x=1798883332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v1h57EbzY9moU5KkQcsl7DYbUrts67XqkXYxav+/po=;
        b=vHguuMMRG4pDNfAFvASqyYYP8/lumd3A6fnj/OkR73zJHruSXpJrSOcPtm1qT2Juum
         q3e1f26Tfo28zwOAbtP7lstZ14JvAngi6F8GErl2Lz+nyQFnnbAVVHJhSIHR/6Mkry6s
         sO0GJQja46zj06gl8r8UHj6aB/6wNtXJvLYB2yIo/wrCZ2gBxRRpXMpr7hhjjDEtutyR
         lOhnbgo7Ys/4naEmVlD/P0p84gyxMW4bxLWOop6E0WrtnRyzzGwxEj9j5GesTmZMHWEL
         UwfYKdf80jxY2WA+BftphI2I5oM+Bnry3+s/ZKOow+55HySdWoSRFsA2x1LsrHsEzvgi
         BfrQ==
X-Forwarded-Encrypted: i=1; AL+hErEfEwZl5Gee/Wv3+5FWE3uzpDeZWI/icC9AbBKT3ok4SGSqr68yXIltSf0rjjVBJ+zA8P2/N/Q795E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP4zNVjnBosk1/jclCnogWSrp6Ro8/8+UhgbOdEQSAdxLJqPmA
	PK6kALQWZl4vWimYvoGi58Yv9yRgAw5PUchYgsOyifueLGyYWLB/Mboa
X-Gm-Gg: AZFdTZezjZ7eHyVx48UET2dRXjk6BqzbmCg69d1DNQlKPgOSOtvKrg/HzAnRA86pLwK
	QOZGpqS3NSNXz1To6yCHmhGGIOGhI1JJ3CQMgLZjt3LjA3VvLpGTcwJuY2k8662Z+3WLvha6mMh
	KvkDgr8E+2qFvx1UFGu6XmyfDH8SApjx8p8Dszj/d5/jK0YGdTBMEvNQ2vbqDPofH8fglx+ZMjG
	WKugxpNsItvcxqYYxuUuOObwBlpfCLj1ITsSvf+zTO0Tj26OtvOWW7X8vDnS3U6LDkFXOY6liY1
	Lk2Mz866bEDVP2evD6qfGGzYpw5UVoFbu4ybKaJrZb7+RWL4QVkyx4afZtcP0V2igbRlz4/FIsI
	otQ4MSh6YOyaGBR/OBRs6Jlu3WF4DmUSw0kICN66c9zB0tIMRhbU9uRGEmc/+ZLHXkPX6Xk34UH
	Bu4prRggCHUgGMCwO4JhRSPy+iaUC61Yh9tASqUyPSf9T/94yKusAudKs0c4tAKPLcMHES5owzE
	nUAWs3eiSz8vy2YyAmJ1r+LQh58C4t5knh8BjyXN9N+PlGGnVClXOv04AE9ENsWqV9aY0AmV2b4
	MFscnKPbpnAzccqIYyL964bcbtmgKtXhH7QThyCbqJHw45M6hO+A/5RZrU9cc9fPQ6gBoYPyjIN
	sOMZOkWWKi331pC0kGjpzyUSuFvDfevtwpLJrgYT6bQT3itDqA+S+nwI7Ph9auH5G
X-Received: by 2002:a17:902:e944:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f7721618e0mr120923885ad.55.1798278531931;
        Sat, 26 Dec 2026 01:48:51 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:51 -0800 (PST)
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
Subject: [PATCH v3 07/17] rcutorture: Recognize completed writer waits in console logs
Date: Sat, 26 Dec 2026 17:47:55 +0800
Message-ID: <20261226094805.1081268-5-kunwu.chan@gmail.com>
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

A burst of expedited waits can span multiple statistics intervals.
The writer increments ver at the end of the iteration, while wgps
can advance as individual waits finish. Count a change in wgps as
progress when ver stays constant.

Use the first wgps sample as a baseline. The writer can publish its
first object while both counters are still zero, which must not be
compared with a synthetic zero sample. Keep the ver-only checks and
test startup progress, stalls, malformed fields and counter wrap.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Use the first wgps sample as the baseline. Add startup progress and
    stall tests.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the startup
    progress check changed

 .../bin/parse-console-progress-test.sh        | 46 +++++++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 31 +++++++++++--
 2 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index 0b500b2ae4bfc..09e1187933c19 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -81,6 +81,35 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Constant version with wait progress.
+check burst-progress pass < <(stats 106 'wgps: 840' 73.381162; stats 106 'wgps: 845' 78.506285)
+check first-burst-progress pass < <(stats 0 'wgps: 1'; stats 0 'wgps: 2')
+check serial-crlf pass < <(
+	stats 106 'wgps: 840' | sed 's/$/\r/'
+	stats 106 'wgps: 845' | sed 's/$/\r/'
+)
+check burst-stall fail 'GP HANG' < <(stats 106 'wgps: 840'; stats 106 'wgps: 840')
+check burst-stall-then-recovery fail 'BAD SEQ' < <(
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 845'
+)
+check burst-initial-progress pass < <(stats 0 'wgps: 0'; stats 1 'wgps: 0')
+check burst-initial-wait-progress pass < <(stats 0 'wgps: 0'; stats 0 'wgps: 1')
+check burst-initial-stall fail 'GP HANG at 0 torture stat 2' < <(
+	stats 0 'wgps: 0'
+	stats 0 'wgps: 0'
+)
+check burst-malformed-initial-version fail 'BAD SEQ' < <(stats broken 'wgps: 0'; stats 1 'wgps: 0')
+check burst-regression fail 'BAD SEQ' < <(stats 107 'wgps: 840'; stats 106 'wgps: 845')
+check burst-nonnumeric-version fail 'BAD SEQ' < <(stats 106 'wgps: 840'; stats broken 'wgps: 845')
+check other-flavor-progress pass < <(stats 106 'wgps: 0'; stats 107 'wgps: 0')
+check unsigned-wrap pass < <(stats 106 'wgps: 18446744073709551615'; stats 106 'wgps: 0')
+check unsigned-adjacent pass < <(
+	stats 106 'wgps: 18446744073709551614'
+	stats 106 'wgps: 18446744073709551615'
+)
+check counter-decrease pass < <(stats 106 'wgps: 845'; stats 106 'wgps: 5')
 # Adjacent integers across awk's double-precision boundary.
 check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
 check double-adjacent-regression fail 'BAD SEQ' < <(
@@ -96,6 +125,23 @@ check large-version-regression fail 'BAD SEQ' < <(
 	stats 18446744073709551615 'wgps: 1'
 	stats 18446744073709551614 'wgps: 2'
 )
+check padded-stall fail 'GP HANG' < <(stats 106 'wgps: 007'; stats 106 'wgps: 7')
+
+check missing-first-field fail 'BAD WGPS' < <(stats 106 ''; stats 107 'wgps: 845')
+check missing-later-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 '')
+check missing-first-value fail 'BAD WGPS' < <(stats 106 'wgps:'; stats 107 'wgps: 845')
+check missing-later-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps:')
+check malformed-first-value fail 'BAD WGPS' < <(stats 106 'wgps: broken'; stats 107 'wgps: 845')
+check malformed-later-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: broken')
+check negative-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: -1')
+check decimal-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: 845.5')
+check compact-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps:845')
+check duplicate-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: 845 wgps: 846')
+check writer-stall-diagnostic fail 'Writer stall state' < <(
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 845'
+	printf '??? Writer stall state RTWS_EXP_SYNC(4)\n'
+)
 
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 22e9a3cdef5cc..d7912c5319631 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -82,27 +82,52 @@ then
 
 	BEGIN	{
 		ver = 0;
+		wgps = 0;
 		badseq = 0;
 		}
 
 		{
 		sub(/\r$/, "");
+		nwgps = 0;
+		wgps_bad = 0;
+		for (i = 2; i <= NF; i++) {
+			if ($i ~ /^wgps:/) {
+				nwgps++;
+				newwgps = $(i + 1);
+				if ($i != "wgps:" || newwgps !~ /^[0-9]+$/)
+					wgps_bad = 1;
+			}
+		}
+		if (NR == 1)
+			has_wgps = nwgps != 0;
+		if (!badwgps && (wgps_bad || nwgps > 1 || has_wgps != (nwgps != 0)))
+			badwgps = NR;
+		# The first wgps sample establishes a baseline.
+		# A change in wgps also counts, even on wrap.
 		vcmp = countcmp($1, ver);
-		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp < 0 ||
+		    (vcmp == 0 && (!has_wgps ||
+		     (NR > 1 && countcmp(newwgps, wgps) == 0))))) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_wgps = newwgps;
+			badseq_has_wgps = has_wgps;
 			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
 		ver = $1;
+		wgps = newwgps;
 		}
 
 	END	{
-		if (badseq) {
+		if (badwgps) {
+			print "BAD WGPS torture stat " badwgps;
+		} else if (badseq) {
 			if (!badseq_invalid && ver ~ /^[0-9]+$/ &&
 			    countcmp(badseqno1, badseqno2) == 0 &&
-			    countcmp(badseqno2, ver) == 0)
+			    countcmp(badseqno2, ver) == 0 &&
+			    (!badseq_has_wgps || countcmp(badseq_wgps, wgps) == 0))
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0
