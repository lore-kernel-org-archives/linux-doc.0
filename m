Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278539;
	b=IkzPHlMSxm/6RDfJBoKSoWVtf87CzjF53bQzh4SnU7MW3dFDsQ08j5oPKpjgyJv+aaO+
	 VXurABtPigRee/H9JOWqFikyrARpCtx9lnJBNhfTQfRb/7UbSuVya88ay3DPp5zoedWcZ
	 hg90Cp7xi+/uwhmPoDmBwwBcFCWoJtrqPWpiGn0SxkqdWWUpFh0y/2wHl4EDAmiyI+Xt1
	 vgfQ0G+nm7yyR8lKTCCrujjh20cwUZkhS37rvOt1Cw2wivM++lehWQgxdSkbWgE3v0XPN
	 vaFojHB4NHf81nvi6LfR35qfJQaGwyFqZ1QGrU78Q9H32h9+EvjS8gbjLmlrtu60XNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
	b=bjUkALtS067otn5pHClB9G8WmQn23IzkrL2K5N8rRidVREQQHj+QOC8aGA+6GZ2pwsqf
	 m7jk96goqnLDdLyv3R0EZbZlarl3wzb4W9P69HQI0Fxmcg3rJ+KTCJtWt888imfVfd57d
	 LRMVa4ttLd/eB6xcjfEWVNKlCKh+MT94NRS41mvfWetjfolspR4Q0G77H0Ysh3a9xaR+/
	 JF9CyVUrKaPQu4GO35EhYKlLgR4Px/p5cjfSAcmgUpsYzB2mzQ6kyzEBWryf3VK77q0Db
	 l86ulAPnpXs9pEfUOTroyPqGS8Rjc3F39AaWK324NmGlFQxN/QXxOEY0vbWOK7dHjsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O9DG/V/q";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F774606A320
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F774606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9DG/V/q
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f717c964faso33509905ad.2
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278538; x=1798883338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=O9DG/V/qHX9m3+kWEAop4QugXOiVjOVd4zCa72DKIFERGG6OrFnGd+s187x2UU8pxg
         7//0r3LRspCoy1L7kVe8CuwycxHZ5BbASAEatpAVeCUfmupAMDx9mryDWmdwiIHlwXv/
         novkR5ASmiaHrtoFKKI/q6jPF28tixMtMl26BTrsF3N02OhGK3S9mSl1+DN68uKJNnEm
         tz1utMLuvgcVKuqMObhBLhP90LP6xWoNt8RjljdMXOxFZ5TPzGWi4wAoI8EKZhf7rsYT
         hq7ZF9DlbB6woxeTeFjRxJi/TpwiJdYzZ9pFdvyewVvKozk97zjNDGJ8ZqZj7RWpGBwA
         U12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278538; x=1798883338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=Mc6X1VJudQQzZR6Tx2hbQOJ29PEu2G5dFYNlM6MpuxsZLuFJ2iLUgUCa+1QqyzVRbl
         Go7dyc0uXcSaGxNbFuLvPUmMwsYinyqxOMtC6JWNHz+jk4/FMifUEyPsajm7cCtOHzzY
         o6A5Y3QT48CFzXBdogosLfdTaNk3RlGaNKBQD0XSdLMGJ7nJO3+NH8z0T+o/nL02gczI
         jp1Pfs61xC1i76wOTjKJZnfF46PGr/de6tGhLG0bsgum/2IfwUDaJjRb3tLnrIDlUE8/
         SIPluXy91W9yd7SCtMFX7QARSF5B6HD+jtg2lRWaCJgSTOz4vqE4fjquwrgnuhti7Rnz
         UA2A==
X-Forwarded-Encrypted: i=1; AL+hErGE7qC5kC+eL1VFrGQS46ZiE95FPCdx6dk7vwzuUlmZxQWYpKUv0RqvUPmwIK26fw6OiXJpfTRJU8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr8pR1wHQl9gckTzBORa/3R5UIZrSlZjVxpwVLGkGtSzkXEivD
	nheyHa3gh9ncg1PfkR4G+BYA/LztFpZJUGXgbFqWWZRXG0kVVRfOFI1R
X-Gm-Gg: AZFdTZc1HVd8EmCkUJKeNdMhHysrQjri7Wc6bXj0YYjGJ6saZ54NL0Gp7+P4tvU13UE
	gdkCsOUhoEaRkoSbCKTJx5vWhAofK47IDvm1Z4ACpUYXGrWsmbLi7FDGxjlfM9W2+VjvV4lzTsK
	VVZHxVHYWxQtypxpe/sL5Zw2OQ/WiSNHki72jSzet62FKXUvlPMsvHSItBqStaOJybbrYA4WWWv
	nhnzRKxp4NEhI6NL6UXW+4PZt60qCD+mLcQgHqBHtrI84gcQsfHLFF5loH8RLEc66wv8q/Q8U4z
	C9RasGTMKgGxxY5/xblv5I4VLMUQ1b4PjZbdmEdvYTkbF5d/pUTjKznvoQgnDwtlawOdchNUcBy
	fSBgASFZEobkjm1o1a2pcTCcYNvixynPK3bLiXQRl4xaOP9q2Ru05afR4dZw9pY7DVYaDoj00Ap
	tjJVBVuIy4GcgNdJCm+zMv6nXWx/mu9nKLN+O8SGlscfk/RucakwKPJWM+gqZHGjeVB1hQda5JW
	KfIE4im4mLfZHHUbTpHjt0gUV7Pq+GNunj4MpNRs+2ahC+gtzds31sbgc3pCL5x2Ur0QMxsrWME
	mTZC9C4EDbrK1sqpHO0XxGswn1oembIYL4MhChOcGGZI8DaEf6k32UzatNPa43VpPi6uHcgiUp4
	ov3TdlE5xEslW30pX3PLOrqjp85qcMn66vc7V0WFGQ3+cWcZlpP/YFj5uhMl0tA/G
X-Received: by 2002:a17:902:cec9:b0:2f7:2bd5:6df8 with SMTP id d9443c01a7336-2f772392652mr129864105ad.59.1798278538054;
        Sat, 26 Dec 2026 01:48:58 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:57 -0800 (PST)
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
Subject: [PATCH v3 08/17] rcutorture: Emit the version with the statistics prefix
Date: Sat, 26 Dec 2026 17:47:56 +0800
Message-ID: <20261226094805.1081268-6-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Fixes: eea203fea348 ("rcu: Use pr_alert/pr_cont for printing logs")
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Add a Fixes tag for the commit that split the statistics prefix
    from the version. No code change.

 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc102..397220ed70643 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3342,16 +3342,15 @@ rcu_torture_stats_print(void)
 			break;
 	} // Same for "j", for the readers in NMI.
 
-	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_cont("rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
-		rtcp,
-		rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		rcu_torture_current_version,
-		list_empty(&rcu_torture_freelist),
-		atomic_read(&n_rcu_torture_alloc),
-		atomic_read(&n_rcu_torture_alloc_fail),
-		atomic_read(&n_rcu_torture_free));
+	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+		 torture_type, TORTURE_FLAG, rtcp,
+		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
+		 rcu_torture_current_version,
+		 list_empty(&rcu_torture_freelist),
+		 atomic_read(&n_rcu_torture_alloc),
+		 atomic_read(&n_rcu_torture_alloc_fail),
+		 atomic_read(&n_rcu_torture_free));
 	pr_cont("rtmbe: %d rtmbkf: %d/%d rtbe: %ld rtbke: %ld ",
 		atomic_read(&n_rcu_torture_mberror),
 		atomic_read(&n_rcu_torture_mbchk_fail), atomic_read(&n_rcu_torture_mbchk_tries),
-- 
2.43.0
