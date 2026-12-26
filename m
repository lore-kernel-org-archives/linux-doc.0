Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276468;
	b=GRgOJHARm4b1DR8aMdMzZsgxKFTiSXXuNq1KYDOLAcq1kZij9pVzjD8nSQ8950/DkDwM
	 wqh6qs2lTam0ld2EHcY8kF0gsaV7uWfcaB3/uKi4ux8lGmlQizdQ9uphITDxzVvAz2PiM
	 zPECrVFRJ1/MxaYdqgVx63PouWYx0B+DUZvDrdgoiFp5o+sQSzBENzoPd1enjHQGwwDVL
	 LHAoJk9Qd+fxR+i+VkcnJNhRDo+wwayhp2Yw1ZlDvXpDsbNPdUwSj+d/TD3pGbykHLFQn
	 h1DDjGAXLHlb77bPY+w7pnF45hhRNncy0cUI4hZpdDMYOQNXYqdn+zt4A8gG3y1g0og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
	b=F8dzYk2bf7dXEarbnMU8jPWAXtjkSFl73GNUA6CJMwIA1t6qrNpIwY5+LBBebboGJr0G
	 LlfjcDPxxO4/djXzrIDUmSenufYqoOSMs/8QaKjSGfSqURwDMifcW4Wclx6rPYwMLws3O
	 rDTzghlBIlDmtAw9zRBnEJiBEWP7pQ8WGSuiJw6dWbwcEn3ZEeiLxNaW9fcB+8cXrc8RC
	 rOzpaVA3u37zyFWpe0IXzmteM07ePRa+YO3CbErmIr7YgSAlIC6ShnoxG+5Qm6KSrc32F
	 GlmQv0H4HnOsn5rXWEi9XxQLGmZ/yJN0kJANTH0gBIyhww3F1tlf01wSDPd/F5BAs4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F39F606A32C
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F39F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7a7d28898so18814895ad.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276467; x=1798881267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=FlpqnTfcyp0gdHd39Gw20wzL6lWn7Ia02LT7DWvnrQdLmQy7qO46GUZ4QeCoYYsmkS
         HZd1zktsL11LfO6+Q9HaPmCFLxPK8Q/hZpUyHcmOagwu+pcq9wc60RVInZj7YSpgLdk7
         f6LP8L8/oAgtiefne3VbER9lgCZXZNWqEINzcfnU+sots3WUp7krIH3AbPca1gkugecd
         QeVWZpPoBhqOk7mh8/1QnVLhKyB3KTQR3/RSv3obNi5k+8TOLVijTMlcI/OL/sf6Wjhh
         RgCw8iDv/TJ097h2fs1hUGFnlb80cEcPYp5VHuWGLYu6AQNruXW6VW/FPEb6nnrlc16l
         KxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276467; x=1798881267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=s1YPu3NUPKoGjuyG0GDO1YJGngnzcJytWlOCzhpME9jUXGqHeTJxqcconS8ngeAsag
         7KT5GdIl3Bg0DcHUYSY/yPdFZM9pYhleNfCIbqrakX7AdQmoXZvf+reWqHeNRGJ0XDH+
         jaM+DomXHQgWqYkqA94NxMU0qfJpgIxiKEoBlnnUHNJqg1iCV0ipsG8ZV4mV+4T3nmUH
         /YJZg92ypk1meOgXk1hD7Kno8c9Gj4g5pNahGP0ExLg6zSNreR2Aib+gZWD3BPHJz/ga
         Jifi44EMQZymbJhSBR9xJ4GxeS4NMJXXmUMuKKYW7vpyKo+d0kSq3UzmIsvUIj+3RpZz
         bplA==
X-Forwarded-Encrypted: i=1; AL+hErGYnK8jOxDAePVPnftlP/Gt6AsUKME49Cs5v6RQux1aYA1MKZdrWbanB8R1w0NLvPtD+IwPyUU7yEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPGiU0POIO5fUPIqEshE5QlY0BHMm1I8ecDD/PVAIUmdcfDQ2E
	8/Q6tKznN1iwkcASlwM+Ldt7D8ofan75mkyb0s6QzDnNK1sIoRtKwOa9
X-Gm-Gg: AZFdTZfaRPsukJm3SR1/mTFULS2mePwV8NX8Zprus1APGDlGteJAtOAqeme+UA2Z4Dv
	sM90QMjr2F2cIMLdVjD7IEdafnz6RiWIILCSRD6rc8K8MS6dMl+hPmnG4PAm8MqbAhvOyrNjY5Q
	tcf1OfgdAkiiqW0ydFUTHXEdvtN2KftEKl7TcJ3pwgt4DjVqAqhnF6NjhMii6PypD/EbILwVtBj
	zfRY9IlxH4yYY/JLl6bv46S/RWs/R6K2LeHy9JCCPl+sijQa+8x4xSmDJNejtS7AZx+MtRRH/gQ
	8wHTDHKodd6s7n6QTUczIUwfjTamjoi876uWGoOXA6rFMiCliGY31hINBsyIgU2Vm7ZNPw9Mxp3
	se9UZTG3yG8jgfNIZ72v+wRMwy5g9X/UAi6Sh35izOejDfD0Xndv/2qp9Cq7SCbweNkTvzdAdZ5
	/A7UDoTwBVcGrkGBSMqJCOgpfUSe9cbVXTR7DXENUVn36+AjZ+sADLjfuLbQXk0r3VNOIMUhWW6
	xPAE3LrDdt1CKJHfZ4Xm4wc/XezgerWeg77mvg+PjjVj5a5++FKsDZLjhlDhSYfgmE5lPTzqLqp
	UPRdvbEx56K4fzloGVO7qmGXanuqRrZJMfCQpvLwjUaiV3Qp/3XlqOPtR+je5JS1EhstzFsq1Q/
	b4H+s6dstiRuXMOby+bb8GK4PVgCMwCbzj5l2VuwsbcJi4IngvSkImwpM2YF8ynjNSw==
X-Received: by 2002:a17:903:230f:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f77210e902mr128553075ad.18.1798276467391;
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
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
Subject: [PATCH v3 02/17] srcu: Let GP completion take a size-state snapshot
Date: Sat, 26 Dec 2026 17:13:40 +0800
Message-ID: <20261226091355.1070781-3-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc1635..16b1a6b677e13 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0
