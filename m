Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278560;
	b=FEaVjGJSPs+n5WSL+cvKljlAUv5xXkoSg8QfGh8Ip6hueMLFGAOv+shdXWGbf3ckcmGD
	 iO3MtmX/Rj8m6RI3Qm75WcKZCNSiw5nuhJ4veK672Vl5LbDA7pECk+ppUFeQzv07bvMMC
	 jsEScctz1uatosR/TcJOX8e/J6n17FL2oOIsbs+R1wvQv2fVThnDwqrMGW0zfb5MGLlby
	 VkX/V86PUA6vFWICNhceEzs55TGguf4Uszrmn34XFvvpV/p1/fJwwRJpTl2PY1RRVeVZ5
	 Drb7ZQZwr3GPkTJpvsGalLTWrS1WIHvc3o0uNYr9QReb2x9wqosE3CXMnct9gZYLGyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EE4goYo8WPpW4j+sBW77EjNdff1mglsTuvWO/g2HuQk=;
	b=P9cxxWQYHKAzh76bLkpCD/khJ84EnaR7ed6YT8UAPR4+41CsrE3a3U4MlZyAO3azQ3qz
	 EP3tdTPvFz1vxhRbTo6dPy2bD0kLRZd550Lnj2yeCbqt1kUyFcsuhw3Ur1ry9G9CX1ELN
	 uv6i5YxpQQwVTQJ8OIe3Tig14G/56x5qImsRyb/wWqgi+yn09DKu9a5evcJ3MZPP8ABrB
	 acAY2Gy21F/XacOTvD7tQMCYI5zEMIx6gOLxfftO/6kAuU0/CFUnpBKvhUJvJgKAk3zRf
	 zQAVy/Iwmm19H0NKcDeZtm358S5NZZXa8S5S3ywK0jqMDYp+T9BxI9M9/qLfiJ294XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUIvK4TK;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2483606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2483606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUIvK4TK
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a104417eso33910725ad.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278558; x=1798883358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EE4goYo8WPpW4j+sBW77EjNdff1mglsTuvWO/g2HuQk=;
        b=wUIvK4TKupYBZAPUbd3RvT1Q4X3D9Yr5s75idUEs2lt5zEBVntmGcxT3iukYsb/7+e
         RfBHKo0vXlVaOnmmja0UX2WQPt9BM74GyenQEaUtUWa1+d2I5roB7sVdkEFC58azmygq
         TrN0i7S5eiFxaFXLKMuU9BOoE+cTrUkBW4XOzYflHmDvWSytu687nf8C9eGOxI8Zq11U
         AdvvP/NRu2FNVahMmN5ejjtgUSFPIWHIFNtPhC9FD+RjinL36PpTLJgSfyegi1Gw1QBv
         cE6HL3oPF32+Lb+JUG7v8YC0egcpU+vQbcrSNrAj8A0lTpj9WL3+d7pNRGtW1IcR0JLi
         MGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278558; x=1798883358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EE4goYo8WPpW4j+sBW77EjNdff1mglsTuvWO/g2HuQk=;
        b=2Z8RwQHw4c6+6ooTJCqPp8dAsYY/fxDMrilOZYkTi9nbJS0H6EwzPfWmUV1PjQqMbl
         Rnh2fTppaG+A222E5IsCzt2AsTOaZrr0dcRgIM6sKzwADLse4SWBNKgNxP/bhDUdGC2Q
         dMFzWxoBNWhQxYLhfPJcVnEJcSBW+ODur/iqPbH7qeCrpaMdgdyLfiIKfDMB8Bl1ZtcU
         nyeaVdSxUTky19ChMJ9zmMyQNXzTyCYH91Zlw0bz3Lzozy/s5GeGq+cJRJHo2TECSGu8
         Owk3fsLw4OtsyrXfI6a+91PVdbXkpQ0vPEpgHIjs2YjLa2s6OoyyNt7Elk1gkiZgunNJ
         xkAw==
X-Forwarded-Encrypted: i=1; AL+hErEPKSO0hPS0fRzxOXE41NfJY6MHU643a9ZNFNH5M5AB8oFx0hC4mVgfVvy4X/yQxFAYAWZT5oOxt4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgnRtnQpxj9NhEibxhAl0L0l56U22OjX4rJfZEGXCLk2WFDjX/
	g5/LBlIGXF5qgNy9yZHn+EoxMS/DsVCRFxoua0X1zN+QzIbL1xRLSLJ6
X-Gm-Gg: AZFdTZeWaSDSu6bPTnn38+opZ2tfiybLgnn38tl4XORSLenKWptWqOdgfdPp6Ny/d3u
	3LhSeL2TgTHhiFwgCb1PJbRWnwVgNUNe670p+hQl2rC6H3o84OuPGBV6DqEW55NkUnfpXjKwCfS
	ApaCILtxTDqg29+YOsjf6nlPIfegLnfPwtRvXABpPR6sx0E3n/vw1Frf86p9rL0sZ4KC9CMGx3k
	ojelZ6ny01e/9eagA4w8bypgKB389leWmsUALeDpHT9mZl+mDs0W1MXyKcGGiX6T8oP7i9EHi6l
	Akgbdjoo7AoQpnTPE5pam4yCUfd2+zxw2w6V9fCHTjk9U8SXEuL8yoe/RxiX6fsPoK+cG/cmAZK
	xiNr0eGYEzowLJJ78+KJqmZnUIgltSxDbWGH3Ryx/j6xgkOKkgwLy8Y38502fDYu7dhtTkTVWLy
	AXDd/8cuNtDTPqEfxLyzjUxRe7beaQe6EJz611qrRyqVAxcdwo02SU58Jz25nnC3pAj6i3Gl8am
	yht6ulI3klyoA2v7nfSjNXwZP9SgXk8Cz75XMfCBpfcIPFNXphoacf4mjcfg6rdStZQMOE4Eoqh
	Kq9UrBTSIRNN/iJPLVXT25oanxMStLbyHfEnGDDPKr/56mW/wS6r1ZHbmhcO89BuBMxrU/NzkER
	3zCXARVxHSGgxtuszz+r514wBluBnZf2AnUUTT1jN6iMtNcOQ2Pt+VjYCckIsWSJ0
X-Received: by 2002:a17:902:bf05:b0:2f7:577f:ff1f with SMTP id d9443c01a7336-2f7659eb471mr69397675ad.34.1798278558371;
        Sat, 26 Dec 2026 01:49:18 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:18 -0800 (PST)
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
Subject: [PATCH v3 11/17] rcutorture: Add randomized bursts of expedited waits
Date: Sat, 26 Dec 2026 17:47:59 +0800
Message-ID: <20261226094805.1081268-9-kunwu.chan@gmail.com>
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

Exercise the idle SRCU expedited fast path with back-to-back waits
from the same torture writer. When an iteration selects a synchronous
expedited update, choose one to gp_exp_burst wait operations. This lets
one run exercise both single waits and longer bursts without the usual
writer delay between waits. Default to one wait.

Put the old object into the retirement pipeline after the first wait
and advance the pipeline after every extra wait. The writer replaces
one object per iteration, so the pipe check can miss a premature
return from an extra wait while a reader holds the current object.

Report a Tasks RCU quiescent state between waits because a long
burst can keep the writer away from stutter_wait(). Tiny RCU has no
GP sequence number for the forward-progress test, so also check for
completed waits when bursts are enabled.

Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Report a Tasks RCU quiescent state between expedited waits
    even when cond_resched() does not schedule.
  - On Tiny RCU with gp_exp_burst > 1, count completed writer waits
    as progress even when the version stays fixed.

Changes in v2
  - Randomize the burst length when gp_exp_burst exceeds one, using it
    as the cap on the total number of wait operations.
  - Explain what the pipe check can miss during extra waits.

 .../admin-guide/kernel-parameters.txt         |  7 +++++
 kernel/rcu/rcutorture.c                       | 26 +++++++++++++++----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a49523c52c759..047185af6ad7d 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6148,6 +6148,13 @@ Kernel parameters
 	rcutorture.gp_exp= [KNL]
 			Use expedited update-side primitives, if available.
 
+	rcutorture.gp_exp_burst= [KNL]
+			Maximum number of consecutive synchronous expedited
+			update operations per writer iteration. When the writer
+			selects this operation, it randomly chooses a count
+			from one to this maximum. Defaults to one. Values below
+			one are treated as one.
+
 	rcutorture.gp_normal= [KNL]
 			Use normal (non-expedited) asynchronous
 			update-side primitives, if available.
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 9781b7164b94d..af25b8c46369b 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -102,6 +102,8 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
 torture_param(int, gp_cond_wi_exp, 128,
 		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
 torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
+torture_param(int, gp_exp_burst, 1,
+	      "Maximum consecutive expedited wait operations per writer iteration");
 torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
 torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
 torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
@@ -1837,6 +1839,7 @@ rcu_torture_writer(void *arg)
 	unsigned long cookie;
 	struct rcu_gp_seq cookie_full;
 	int expediting = 0;
+	int extra_waits;
 	unsigned long gp_snap;
 	unsigned long gp_snap1;
 	struct rcu_gp_seq gp_snap_full;
@@ -1963,8 +1966,17 @@ rcu_torture_writer(void *arg)
 				break;
 			case RTWS_EXP_SYNC:
 				rcu_torture_writer_state = RTWS_EXP_SYNC;
+				/* Retire the old object even at shutdown. */
 				do_rtws_sync(&rand, cur_ops->exp_sync);
 				rcu_torture_pipe_update(old_rp);
+				extra_waits = 0;
+				if (gp_exp_burst > 1)
+					extra_waits = torture_random(&rand) % gp_exp_burst;
+				for (i = 0; i < extra_waits && !torture_must_stop(); i++) {
+					cond_resched_tasks_rcu_qs();
+					do_rtws_sync(&rand, cur_ops->exp_sync);
+					rcu_torture_pipe_update(NULL);
+				}
 				break;
 			case RTWS_COND_GET:
 				rcu_torture_writer_state = RTWS_COND_GET;
@@ -3534,8 +3546,7 @@ static void rcu_torture_mem_dump_obj(void)
 static void
 rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 {
-	pr_alert("%s" TORTURE_FLAG
-		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
+	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
 		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
 		 "shuffle_interval=%d stutter=%d irqreader=%d "
 		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
@@ -3550,8 +3561,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 		 "nocbs_nthreads=%d nocbs_toggle=%d "
 		 "test_nmis=%d nmi_calls=%d "
 		 "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
-		 torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
-		 stat_interval, verbose, test_no_idle_hz, shuffle_interval,
+		 torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
+		 gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
 		 stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
 		 test_boost, cur_ops->can_boost,
 		 test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
@@ -3895,6 +3906,7 @@ static unsigned long rcu_torture_fwd_prog_cbfree(struct rcu_fwd *rfp)
 static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 				    int *tested, int *tested_tries)
 {
+	bool check_wgps = IS_ENABLED(CONFIG_TINY_RCU) && gp_exp_burst > 1;
 	unsigned long cver;
 	unsigned long dur;
 	struct fwd_cb_state fcs;
@@ -3905,6 +3917,7 @@ static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 	bool selfpropcb = false;
 	unsigned long stopat;
 	static DEFINE_TORTURE_RANDOM(trs);
+	unsigned long wgps;
 
 	pr_alert("%s: Starting forward-progress test %d\n", __func__, rfp->rcu_fwd_id);
 	if (!cur_ops->sync)
@@ -3923,6 +3936,8 @@ static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 	}
 	cver = READ_ONCE(rcu_torture_current_version);
 	gps = cur_ops->get_gp_seq();
+	/* Tiny RCU reports no GP sequence and a burst can outlast this test. */
+	wgps = check_wgps ? READ_ONCE(rcu_torture_writer_gp_completed) : 0;
 	sd = cur_ops->stall_dur() + 1;
 	sd4 = (sd + fwd_progress_div - 1) / fwd_progress_div;
 	dur = sd4 + torture_random(&trs) % (sd - sd4);
@@ -3944,7 +3959,8 @@ static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 		(*tested)++;
 		cver = READ_ONCE(rcu_torture_current_version) - cver;
 		gps = rcutorture_seq_diff(cur_ops->get_gp_seq(), gps);
-		WARN_ON(!cver && gps < 2);
+		WARN_ON(!cver && gps < 2 &&
+			(!check_wgps || wgps == READ_ONCE(rcu_torture_writer_gp_completed)));
 		pr_alert("%s: %d Duration %ld cver %ld gps %ld\n", __func__,
 			 rfp->rcu_fwd_id, dur, cver, gps);
 	}
-- 
2.43.0
