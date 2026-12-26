Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278586;
	b=mCfNcvnEs7kf6SnZWQ57o5k2dIIJBq/9v+uhEa3qLibxe+GYMZ12yioCA1J4dkA4lCVK
	 ka9+LcAxDfH7hOx5YOWQfhWWiWMtibu4oeb0+PhpiGXWRxDOxp+rTEM6KTl/mysqHMBZa
	 EOqXcXTIY0+wF5Q6YofMDn/9v2Krm5szbcBLkw1IBxcslpYxJvAAxXmSk5j5Btu46Ffaa
	 U8zehbIraX3gaq/NdA3qZdofESrQvYltONekmmaGVlG1fETqqHiIxIs0ZXm2bxZkZ+rJe
	 32jcZ9KTA5eYbhDnYu7U4VTqHDMeiEGJFigq8/i5u7whcqi6wftdtERvLfwy+ZuzniQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
	b=Xt89QEFYO1PJWOPN/4YSkt/bY1F5pnr1ppczk2wsS9t+JC3373jJdKDrAAN6DnwFgNu7
	 Tjrv5n246Ll1KWmpSxWoChWzAZTRH7Ysui0quEW1NWlDfFPPUcXT5V3KI3mo1ldGjCeD7
	 9DYdixegzxcRrI1G/SVg9CbLGiV76xf4RzqrPQMDFNWY96pgd/KfCtZpo3H4aax11Nv0n
	 mC7MtIwQQ5mVDILLqz/3JXJnqE6Aj660MZHrFzLtF8bdQeniS19nZjuooou0Vz9fm6mxk
	 E49q11MHyToThDGI6Hpjr7fWgUMuljDLefr5e3C7sAq/u6SKj0Oo6Kzf0p+Zdpa7g3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgFnorC;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96ADE606A322
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96ADE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgFnorC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f79ad9e321so20873355ad.1
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278585; x=1798883385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
        b=SQgFnorCbZGvDdrrCzg4sipGKfeSWZFutrirIi8ppOR9BROIMZZlMzQytVUU1twSGd
         aTT+CxMQglHNxuoorw4f3/fFDcFMiu+IbkibpFjFojSzCM60f/2wRs811mDBUs7G7a0V
         RT48v5d2+NEbikVa9EifcwyCp4ifudZp60bRLLuFZmvhaE09fUEPFAzAc0fspeLRR3Mb
         8BmuJrPSgxIEqdbRNxjkGRbmVqmXzFy9AH3Z6Th4yeD0S0gFZc7zh8RUL5xrr1EWyjE4
         w8E7zl8d2qYjz3xb1CgPRYlbyyXeewR7awXMNcsIVvXbJCyG5OK9nmhqbV0T5wQQq7Dk
         t7wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278585; x=1798883385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
        b=f6gf+oRGEXsNZfYpc3w/5s2XquDM2tPmFcSK44g+2ig/6HUenTGgBf2WSa9A6aBBgO
         cZ93vSLdM+3S15697oRJzLexpsUxS2aZSqbpZ4ivMBU8cNB1g05w5PZn2qYr1rd8xpkg
         KMMANN8xKfrVSs324BUCQ8AqEe6lwKAGMYIG1e3ewQ0sU2EeVosnDzMd4ClPUJEabdOg
         exYxE5Qx/5xfC4r6wuKhZ1PRWtRm0OzAd0i1laiv0AyAo8lk9okm5cWFraZkK1jpsLpR
         DZLK9Sxm9xZg7leT6yXeQCf5wiaDVxJdNMpH5rrnh1J+y77CXilT3stnpdIQSlchWkCd
         sEXw==
X-Forwarded-Encrypted: i=1; AL+hErFZxh7+L2CuzZGQcpb40OR9btjkRnaYmpSfCqYMpG15Cw6gAMpdhEoN6JTygrZ9as3TKA0d7x6zLGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHChjoghzY2TwbdtCAEMVgzB3NzLqSip0xW27RkrXsXMkYgmjzQ
	P8NlxMNS5OW/+STGMGj45Z3dk3glBByGYTfbSDk03Qw/xkP4Wix6F3Fm
X-Gm-Gg: AZFdTZfpYfP18mm72Jp7c3Q6/cVGQUtphubw3SvNNoJroa248wZTC75bLZRwTwmUx9x
	mVe7VA2lHHafMy0V+EVimFFko42+6pib1rMvcnn9THHPn40TdhO3m419D0dhhcBRl1hfKQ1+qHw
	KEfJX6z0n5pj3g/zk/ppNnJ3oSc/Bn8hrryYnvkqrA4qNV9vpYj4quz5EKhW8GAMzoKxQIK0r2+
	lPQOCsiMvd1HH5co4xDMv89Nt9qTwvHyJ7shtTGcQqP6QOEtApC970r4orGYHBVO8kgSw/blJ5g
	A/la4H7HWsGcqRq6gH9cqQawN1+idAIxa7tYTQmZssNOySV1tF++G5IbZXK6T59DRQAO43nuMf9
	L3y9sd40zMQBFZPQTigqiNQiNbmPfFEePRtSlbuuxXQjD4Tp6R9WCmagO69r2E35qtzBScd+eIo
	FHhqjlKOroQmy5JuKUq2MDbXZkaIY3jbex35CAR6HoW4IKDQGPzAshBZuaQPstPZXNJlZm/NTvE
	4ZP+Ylju0OW2xh93+qQ37TSm9sZH3cLre90OzPU2Mmjqr6XSVDcnatJ7kNWD67QRgHV7fqxvqYa
	UjyOBd/Pa+8mnD0TZUox0nfChTXEbGIK3/2r4wP4qGD6F+Umz2nfODVuBjCeS4svlKJ6wqLkrdj
	AYht3QVS5pPTp/Yqk35NYTLbl8v+vi5sJOglPbZ2Dwo1o8t6i0/iz7dJnkavI5c0c
X-Received: by 2002:a17:903:2284:b0:2f6:82:fb9d with SMTP id d9443c01a7336-2f771d4aa4fmr123199295ad.1.1798278584910;
        Sat, 26 Dec 2026 01:49:44 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:44 -0800 (PST)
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
Subject: [PATCH v3 15/17] rcutorture: Test NMI console-log boundaries
Date: Sat, 26 Dec 2026 17:48:03 +0800
Message-ID: <20261226094805.1081268-13-kunwu.chan@gmail.com>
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

Console logs can drop records, duplicate results or split lines.
Verify that the checker requires one complete NMI coverage summary
before the matching successful test result.  Reject logs that report
dropped printk records or duplicate test results.  Accept a split
periodic histogram when the final summary and result are intact.
Check malformed summary markers, including one followed by a valid
record. Also check successful runs with syslog-prefixed records.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Test syslog-prefixed records and malformed summary markers.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 30cb68094e296..84f9aa3a3e820 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -117,6 +117,74 @@ srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 ca
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check duplicate-test-result 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+srcud-torture:--- End of test: SUCCESS
+EOF
+check incomplete-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check failed-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: FAILURE
+EOF
+check missing-final-summary 1 both <<'EOF'
+srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 2 nmi-reads: 3
+srcud-torture: NMI Reader Pipe: 2 1 0 0 0 0 0 0 0 0 0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-final-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-separator-then-valid 1 both <<'EOF'
+<1>[   5.000000][    T1] srcud-torture: NMI coverage:reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-colon 1 both <<'EOF'
+srcud-torture: NMI coverage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check bad-summary-marker 1 both <<'EOF'
+srcud-torture: NMI coverage:garbage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check valid-summary-after-malformed-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check summary-after-success 1 both <<'EOF'
+srcud-torture:--- End of test: SUCCESS
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check different-flavor-success 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check printk-records-dropped 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+** 3 printk messages dropped **
+srcud-torture:--- End of test: SUCCESS
+EOF
+check syslog-prefix 0 both <<'EOF'
+<1>[  6.000001][  T1] srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+<1>[  6.000002][  T1] srcud-torture:--- End of test: SUCCESS: nreaders=4
+EOF
+check split-periodic-pipe 0 both < <(printf '%s %s\r\n' \
+	'[    5.000000][    T1]' \
+	'srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 1 nmi-reads: 3' \
+	'[    5.000001][    T1]' 'srcud-torture: NMI Reader Pipe: 2 1 0 0 0' \
+	'[    5.000002][    C1]' 'other kernel message' \
+	'[    5.000003][    T1]' '0 0 0 0 0 0' \
+	'[    6.000000][    T1]' 'rcu_torture_cleanup: Invoking srcu_barrier().' \
+	'[    6.000001][    T1]' \
+	'srcud-torture: NMI coverage: reads=6 samples=6 too-old=0 calls=2 callbacks=2' \
+	'[    6.000002][    T1]' 'srcud-torture:--- End of test: SUCCESS: nreaders=4')
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0
