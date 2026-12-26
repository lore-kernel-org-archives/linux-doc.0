Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278553;
	b=3JE4iV/2N8VxPgmOdn2tDK1XSnRGmW5Llxwh77p75meLSYZxNZedM0Fqy/W+gvjEjE8s
	 lbE2ONgRyINxcoS8q3ADIk8gO4lx63WZiTSw3pQ3K9CUfmZxoSZ8p3vqgqCTE4In9QZHe
	 kjqIEq13TsN7HUu2ejDREeD7Nn0/zHdOzwga7o9kwSBIc3t1E1tEPj8+vQhmnJDSzMu0t
	 IkDqVkdFedQvqJkzIOD9snOePkWpJhAEjKBOgl2MQ3EvUDcibWrZcYU0bD1O/ZL3QWSuc
	 rcqyqfihQr7c74MD4J69GWEjqKh62alLKM2aFZVlNgYcoSYbOKuVFlH/85JkhlZEMbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
	b=uMfDZzYLK+Oj5hlKcmt+h9Pq4gIdUTBcjzz7+HBzduJt85WdkiPZHXNozoywB2+yAB/l
	 8gnSDLlW/AgSLV6c0MJYA81W9R103F484xjvFM16rhtVhTEyMZXu8YK9sLLwIafPuObgK
	 eZVBy+CVrl56EXcB2QTs3f8+3j0enr2Z8Ymhv6bovkv1efI6Hfh3qiYpQ4KQ2S3NdQOhI
	 sHATPt2vTag4IJvOJexRnC1UH7te0vhYPWfO4bm2LEhnKsQjadAbWzQ6OQkHjVEEo8tRa
	 2rXySdVH2uRiGxLq2pxhLNwVtw3hrzHVifro4w6Ro1SDstrKx1ciVy9lwQL9sYtn6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3460606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3460606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f776e574d7so35188015ad.2
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278552; x=1798883352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=i5R5XtiRrcBAoIYAtJ6DAL6Bq6QtL4Yl6zlZqNIO66yVYeyVEssdNtG4LBBuRUN4iF
         PcPNzckHzbf8anQMSIDkO7ScxPqLukbltkNHYfAlfshuv5i5lyB4uH9S7mXmep6cO2Es
         TkUw4Jgxd0CB3qeeMsuXDj4d6aDThic8OCUgWFAT7R+SUdD88lUQk6baItJWrG5Toe0L
         K0P11dpoHtkn7SzDqDbfOmD3PomdRstYJI/wCfhLMWwOO22oR9qrj53g7w3s2rojwRZo
         sS7DSzyz9I5pFCn0QLigBCQ0DZdwMxBIxj0EcQgeTKPE47izi+qqHJzICwY/nnoMpgER
         JqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278552; x=1798883352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=nzh217EugY07PPucwI4cBciss2yEvLw7itmOCj5gLBg8YI3ZvT5rjLvt/GTDBJF8Ym
         X1k0EZXg1fidgg4bjIT4i72kivIxPTRZbPrY0M7op9/k3yHiomVRVVJP4AvVb3WbUcfD
         6E+tBb7aH+Wb1cQtLx71GTqwnkvFNQ4L+Y0CANlywPeutT7e+FDqEST79IGr+jfN0Bw1
         Hc42xWp4fziGx20ZEVFbgIcH1O9XBEr08z9qPbtyCgLYECdmCTsqt4sa8tCF1tOTATXp
         dwGfqr5Y/sOuD2W7kXaGquw3FBdAJQpKZPwYnkcexsjR2wWDGIVA8g9YbTLroJOs+ISk
         S75Q==
X-Forwarded-Encrypted: i=1; AL+hErE1Im6JHeBXxb7Ci+7NF0H5twPJaJgKTCzd9DIg4QGmtLe4Ul+ILv91LLoWA9OaAkm9if8yFB58UA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESjnrOPQrXJY5wmBpJfgJwwnaRuvKR88tHe1xfOg0I/dne3EIq
	3/mkRPg1A+NksYP12/MPRi7KXpYvEWblrH/Aw50JtfTFpWjwj0OtAQMP
X-Gm-Gg: AZFdTZfiDyRPpUReHD3TKXwNz2pJnL9IZ24zMa9YOjkNrjvGLoNRtgzrNaNAh9jLpge
	irnlqDwTs2i9zJURJ+N6cbCh3n1H0jVFfZNXEdltFQK5MDLwjr3hoLPG+4pL9CNOL4zQ/2WO/yF
	VNKiDcioFK2+/EvfAvrH5WvLuidheplFMmpgpfaWPM8PFynJKfWZEzHNK1w+NGQ/fwhzsS7gMm3
	w3OgwA6i1HsNWG7YWtZ1Dqscd+PeiBqrLYnqmphGT7WOb4CKcZ9BPLBHsDnhaHeNfPjDXpxrhh5
	xQZjQ0fcGezhPGr5BGMEdmq4wvm2Fu9pbEtjpZybILIphCm2JuhbfRCUXoPHR88wvkTuSeJOETS
	TY878l3WFiumfD+GQ4bECeGdRUYvjOtRF5OSvLZPJATQC/4vkqNSQ/sUZ4v8MZn04ttr13+xNKo
	vbBTnCGjWvvJZfULurSAfzUdOb6w1q6mSMwuT6HfkRNOL/6P663qS6OgoXPPao7C67BZRvEiMTi
	kz0R0OP4Cne5EaKthfgLaWxabT32xy6NkUsH94fT+i5Tsrla/KlqZAz4fmvkOeVov/3hmuKC57o
	brLNxoijQdvzMOrmI+llq38UGndfFhXkf5nqKGpJ6rgPLbY3u2/n1m1RPgJUlAHVGF1h/n7ZEax
	YoMMp+S0iPLuEYSxPOnqmWKT7DrY4uCYxwbTPgCRbjqlgeXsuYUr2lPnvWoK3/xDi
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr120630365ad.20.1798278552241;
        Sat, 26 Dec 2026 01:49:12 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:11 -0800 (PST)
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
Subject: [PATCH v3 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Sat, 26 Dec 2026 17:47:58 +0800
Message-ID: <20261226094805.1081268-8-kunwu.chan@gmail.com>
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

Use the version and completed-wait counters sampled for the console
statistics when checking for a writer stall. A burst can complete
waits between samples without advancing the version.

Require a current object in both samples. Otherwise the writer can
publish its first object during stats printing and make two idle
counter samples look like a stall. Keep the live pointer check to
suppress the diagnostic once the current object has been removed.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Require a current object in both statistics samples before reporting
    a writer stall. This avoids a false report if the writer publishes its
    first object while statistics are being printed.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the stall
    detection condition changed.

 kernel/rcu/rcutorture.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fab..9781b7164b94d 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3318,7 +3318,9 @@ rcu_torture_stats_print(void)
 	struct rcu_torture *rtcp;
 	unsigned long version;
 	unsigned long writer_gp;
-	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long rtcv_snap;
+	static unsigned long writer_gp_snap;
+	static bool writer_snap_valid;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3435,8 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (writer_snap_valid && rtcp &&
+	    rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3459,9 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
+	writer_snap_valid = rtcp != NULL;
 }
 
 /*
-- 
2.43.0
