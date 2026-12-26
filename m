Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278546;
	b=plIbH6azrNhsh7qYMwFwO65+RL2F7qr7gOQr9CPMB00qrazgzCKs/8DhkCtIGeb9WPNw
	 wFFqieVLkTjvHvCSbVj6UtzPudSWD2w9Vz/d49Jv3LAjNRaieKKljMiKR65f9/8fHl4cq
	 LmdHvEcBaR0Jnu5cWM6CUjuCqUn34YScXZR8/vLKH4ZqtRnHR4zDhTZH+n4OpKJV76dou
	 BrbiXmrTrxrA4AfPA+yu+Oa9FC1fXEwSqhbSIxo1xMVoyDv0XAU5UZAoo8QHAowq/PlRa
	 vtqKt/FuAUhI9wmpA2Cd/lWyZr/J6sUP/yUa/odPYErxaaggcy4/tfxHza0+WL8H2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
	b=ltdHQrv00KaPAcOWvFShbF3TAuM67E/UYxvbCn1httV3uDInl9/s6/0YnTZ2qzanqK8M
	 ghKEmdOKJZO4Eak4jTk5LIloW+ls/vgKNLVY2YMZ3IyPfnhNe6CKGd3zYv1BaP3UH1KHG
	 hOqSAFChllE0emmuBhtFWokmCBshK1eZGxMo6CvTU6eTqHE92rQViDfx06giO9MvfOuJV
	 KrnDTUAkNHTWjT0PRF0l9gW5HtbjZHsZ04S8N5G44kjBdoArOP5OYv4nl47zDVD8lM4Zf
	 V1+6O9Pl/RFZYgRy9IRE5s87kZMIvIkpjAXXuVmajOB56dgVIx0B5OvvEDU6wgx3Unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYwb6zC4;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E81606A320
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E81606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYwb6zC4
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f76f7542edso28680565ad.1
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278545; x=1798883345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=FYwb6zC4WiWeRSJVDG9GeEPxLKuDe4JHf6rP4PwwDMGSt5TIiaGAUxaIj5VGD6XEeA
         xiyVEBUjDF7hdbh0oqlhSLwrXthSG3TZvXRbEAr1+rI63Yc9nRMwk/m13tQG5VeU+sNX
         SCFr8ZGcoHLLnjNX0CkIEu/Tme5HM5z7jb6PRQMbX1NvIVP9UlHPqMwN1VrAJ3DeMGim
         xhrDSVzpYWwScveRt0gu09+GE+tav0NEYXM0OQCbGxn5CpqHcuJoj1g3W/hJJY0pZcI2
         smmp4Y9veHfV+dtoGM9EvxTtCuikeylfNK3MAwnRT/NtEY1oVKxGbXZCZCGDAleJ2pOJ
         vFBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278545; x=1798883345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=WNJcv+x5jGkQ6aGASNuXQHFdrR1WZ2aMJqjNMW9BhQ+BQLMc080E2MrMwxgpR9Hnfg
         fxNTYi00Uposn0u2fFDverTpBVeyA0xPbBWJRTfbzz4YwWbW1U1vl1S2VlF3pFIQ82LE
         5KaJi4ZLTFQILCRHrMf0igdL9Z22XMj621yQB95k0e0MrHsXCrKdY5Qs/mu/QFpP6rya
         pZOjGiZtMzXTCWT8zuGacOPpr+N/qXqY0FORI3j/uIJE6rbDY2YSin2S9nknOyCAlzxj
         2hp0ON+5FwCq178eBKsoVeDA0UNimz5CYZhIk+LjwAtZs6d8yvZ6pmXpjQfC+pn9jckh
         XX0Q==
X-Forwarded-Encrypted: i=1; AL+hErHFI9m00yOQuaGsui+ptCb+V8LHn5AG8S4oJ0EBaJbxkrhxAQz1nbAhbWtjkHseIXIV+QF+zOQTg3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtrO2I4n8yAjDA6yVdTCAQALO6YUoVLxuqI8Jffvh3M9ZhcD6b
	pMoSHSzd3OrvhBKqdf4RXTnA7u5js7hk7Fp8/Hd8DUMHyrW1Bua9tBDW
X-Gm-Gg: AZFdTZcFPOmMrvOKkzTr91ZJSoGBK9wSr2PiUc09LBw+WBGLhb6cq/MG9CpH1BI+8cC
	2M1qt1RdyZCo6UaPvC2nfqu1yKs0JzFBo0B4i2nAprSfJat/Ha0OqfWET9oXRXq2k+Tf5AEVja+
	XyDizK4AYvt6NwfmXfBszf5xa8/heeqCBUG5VyE6cAiTr7Uk4Kk8wTr+q6ri6SGci05nJwgr88L
	1A6K04JXFuXfM3NCYrLy5zi5Cd7GS8A7wb3vE4Vx0rTGWiuafqdQ6aaP75uO3txOs3/BacslnP7
	jDnObldntjETrYNfeF0Qvfd8gXVraIRGkMPFd70SznFVGmRYlDKJ98N6uMfbHNaN+D/uNM4NB84
	fZZVxTqIuNT/4FLuqRspCic6KAFb0A7QqDdWKFRNevuqc8Ngu9qaHMRBR06CSYnujnc/rMszSWZ
	GyDdpDr4C4PwM2sJL0bD1lLVkHSNtt6s5IQcJDqDUbhpwM3iUZ3kIfKr8w5O8B3zmnAT2nQdTSk
	C6iLcw7Czt5LVSaKEVOTH8HtPyq4AsJfrEhxOMmXIziOCThabHVfEqbVOY1Dr4tI6g8t7Zrn3LA
	R+21QpilbHdbZOdT5COrZ6Lh5FS1OKn1pyYp+JymMuV0bPamkkEYkUDbUW/CWpdhMxGwHTOXBa6
	lbCGYV2Czp0xc38Cao5ImkIpxahUi+77PPGO9kUVYP+8hpozQiVUL3OX24xViPzlZ
X-Received: by 2002:a17:902:f78b:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f77210dc6bmr116779345ad.1.1798278545141;
        Sat, 26 Dec 2026 01:49:05 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:04 -0800 (PST)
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
Subject: [PATCH v3 09/17] rcutorture: Report completed synchronous writer waits
Date: Sat, 26 Dec 2026 17:47:57 +0800
Message-ID: <20261226094805.1081268-7-kunwu.chan@gmail.com>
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

Count completed do_rtws_sync() operations and report them as wgps
alongside the version.

Read both counters after reading the current object pointer, just
before printing. Otherwise statistics can pair counters sampled
before the per-CPU scan with an object published during the scan.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 397220ed70643..8b53a68865fab 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -204,6 +204,8 @@ struct rcu_torture {
 static LIST_HEAD(rcu_torture_freelist);
 static struct rcu_torture __rcu *rcu_torture_current;
 static unsigned long rcu_torture_current_version;
+/* Completed writer wait operations. */
+static unsigned long rcu_torture_writer_gp_completed;
 static struct rcu_torture rcu_tortures[10 * RCU_TORTURE_PIPE_LEN];
 static DEFINE_SPINLOCK(rcu_torture_lock);
 static DEFINE_PER_CPU(long [RCU_TORTURE_PIPE_LEN + 1], rcu_torture_count);
@@ -1808,6 +1810,7 @@ static void do_rtws_sync(struct torture_random_state *trsp, void (*sync)(void))
 		  __func__, sync, cpumask_pr_args(cpu_online_mask));
 	if (dopoll || dopoll_full)
 		cpus_read_unlock();
+	WRITE_ONCE(rcu_torture_writer_gp_completed, rcu_torture_writer_gp_completed + 1);
 }
 
 /*
@@ -3313,6 +3316,8 @@ rcu_torture_stats_print(void)
 	unsigned long nmigrates = 0;
 	unsigned long nups = 0;
 	struct rcu_torture *rtcp;
+	unsigned long version;
+	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
@@ -3343,10 +3348,12 @@ rcu_torture_stats_print(void)
 	} // Same for "j", for the readers in NMI.
 
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+	version = READ_ONCE(rcu_torture_current_version);
+	writer_gp = READ_ONCE(rcu_torture_writer_gp_completed);
+	pr_alert("%s%s rtc: %p %s: %lu wgps: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
 		 torture_type, TORTURE_FLAG, rtcp,
 		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		 rcu_torture_current_version,
+		 version, writer_gp,
 		 list_empty(&rcu_torture_freelist),
 		 atomic_read(&n_rcu_torture_alloc),
 		 atomic_read(&n_rcu_torture_alloc_fail),
@@ -5200,6 +5207,7 @@ rcu_torture_init(void)
 
 	rcu_torture_current = NULL;
 	rcu_torture_current_version = 0;
+	rcu_torture_writer_gp_completed = 0;
 	atomic_set(&n_rcu_torture_alloc, 0);
 	atomic_set(&n_rcu_torture_alloc_fail, 0);
 	atomic_set(&n_rcu_torture_free, 0);
-- 
2.43.0
