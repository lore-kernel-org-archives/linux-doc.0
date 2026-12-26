Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278513;
	b=GY0hwqoHwSt3VDwkybXvkEdlo1G2EZemMgUgi5N5TGNisGM8mztCf5iWPet656BkZ/Mn
	 S8vnQacY6nSAx0QeXiwi1v0UNJowj1DdF1RdyzM5d5nfhO5iu4oOLNuTl5n+bidHNZLIq
	 KuNfPEWxI+/X8hQXdXtfFnkxpyKLpCE6bX642Ul4OXFFtCY2tybDwXql8xmJPd+qYpBP3
	 j+gPJQUlfN1ofSdsj+FQWJRGeLfhoINDNndHJLWUSfZ6F0Rbt6LhgMT0Jq7lnRJCHkBZ4
	 2S8qvkN0OSwEv8EBLrvh4ZbPmUFZMDV5lb0tbAE4HrjgwFQyjWOklPmiO+mUZEKCUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
	b=W/xCUD8W0zEV092Y2XSRmhkwe3k+c6gU7gz9PUeDZoOPYLLQTCZiZ/d0Y/XaueYiPgiP
	 UaTC70Dm9vHjtZ56TvnZDyGsN6b8gKwZu9K/J9C4klZ5/vBUJrfSXkcQeOg4xx31NIFGE
	 uwjvfdTezm7sGbkSl9ZI21pbjcoc4fmLjdtHv5EUzUCiOnPs2k8lRn0+/592ZCq96hZjA
	 ItqIiGUkh8PvaTDJOnKTHSzW9PD9c18iVJAEKHCwVVw89TfQnVKBWwOPP/inXnYHiQMx1
	 z1lWVYgo208GfWJqouuBtH11ZwL1T70E8IcB+RWCfoBhj6KwRVaYLI3OCxJbl46uKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03214606A322
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03214606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f717c96531so24047215ad.3
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278512; x=1798883312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=nIC01O7LhRfReEEADM8EMgO+U/CQlmIRZWD3XuaXw0qB64SFXaP4qIkxfSEuY6WerP
         S6JZxG2vaxCB9rwc2O5Pjegua0mrs+1H4E0xV+oJ+cfKI2/rKyrYr9MwXK7ugaDx1L3F
         5U9UJeravU0alHKnloLLv1BDFQBeUb1M7Am7HXZCiUnC6QTn3YVEtG52xPlHkbNS9ZOT
         UGX+4F/HQPZGyM9l0vEUATIpzi9CcjWobk1yes/j+O+g0FZGjiXT1ETysWglhLe0StZb
         zXquBO7TTfn60kxBAlF6LN3UVwj1efwXhcskNdQfCYWIGY05T7zlUOugQ8msO/Oxtx0D
         aspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278512; x=1798883312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=gBm4ji2z7IbMaLAFPNTOEjBuzuLqzGWO9MXpxFNkhPg0TIGgbd1NSKUjYbRd182OKs
         R6yup7V1dJeDPyCR4OsjymJ7Eu7VA3komIjg+aKDS24a62PmtKNqswQfsRRMJf9ylvjz
         vGKiJeuvuzZ3IHaQkt/0sqA+sge4bBwSdrLtT4HqLFJI6GAEdg6iBMrcZlyYoB/oF560
         LBEZrYqz1KrRac9Th1N79+imTaW7s4QvAnYEXPRRjhe/6tPOajUfnOqtnp1C+oKRyK2Q
         aPGk9LzFE3gNycRurDVZ4cZcxtarFWqQrFLrmHjpCJH+nUtamadlj1oaffv6AkaSba+0
         H8TA==
X-Forwarded-Encrypted: i=1; AL+hErEjPBNF4liuz4toPXQpdnV+ayqPIA/kPZFdOFSoSSPwArJHijUa65jkMPAhJW1EYYjgzyq2+8ywDM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbvjnC8eqDIOWK1yXYbotP2WlxwITpjgXHb6TrEj/CnzxbkQZj
	BLuh700wnGCrqVT4gdFrbvRCGNLl9lQjqlWnKz42MYrUfNFMJ7+xtEf/
X-Gm-Gg: AZFdTZdqiRvn4BNK1cb4WorKK1MdSSzyEQz/tIhqRw+4bfm+Cd86AeSMYU3oCT7N01u
	e8gBrbIGugRVmVppBilORHtfi1S5687z6yMBp+B/zVZogVVrKKiJqs/HB8q3GwmjdM0//yeHVEp
	Tcq23CAHKr3HVVC38mOHG8PptpWRHKPy3zYneaVpSTzh1dFr4xWr2IcvAUA/UFlJybSmPtA4uMx
	NeelI4ydXFNdWu9nHsI6epoXdldZeYXH3rmae8Q/TZ84zNCJAdaF9BxEXQ7cega3CWaHLsGySF4
	yWAR9GB0eJRHwRdiu4n0qbEaidP+s/gteVI6G93lWOzdfsb2LmRqTPmWmmwQApEDc/dcrgyMiha
	mZNG6R02jKxwdYGuMg1ctNxkj3Xm0yatiIeA4GenVvyIf+mt5d+fx5DblyVdPTcQwwjBQQhHZ4E
	3Em4mg2CBYDB5uNdpa8TuAnqbOmP1He9t7pzaxvxQvJQN91wQ2gbU0Pz4Q42thGkK9hjpPFiCdM
	I3Yuvc7Qqw09+3vA+CqYJTg/9UzaWi1YYTPcjbyf7QvwfUYWbO53mj567GefDG4GyVW/l85lepS
	RQpV+nAkCjTUL3zaHQ9E96B9F3nr5EChGNbWZcGKc1G+hMGYhLGEi/ZDtstJyZ9zhpZEo2g6vtt
	+/ezY8PmH7emC6C/w0vllFVmPl+NF7f1FrrjJaTAEQ9maZdn1KOpdJncncYVm5/nB
X-Received: by 2002:a17:903:46c3:b0:2f7:2cf5:b83 with SMTP id d9443c01a7336-2f77210e247mr102918395ad.17.1798278512275;
        Sat, 26 Dec 2026 01:48:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:31 -0800 (PST)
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
Subject: [PATCH v3 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Sat, 26 Dec 2026 17:47:52 +0800
Message-ID: <20261226094805.1081268-2-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index b3e479fd511b6..7421ec22cdf87 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1741,6 +1741,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 	unsigned long cookie, delay, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1748,9 +1749,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 		return false;
 
 	/* Pending callbacks are a hint to use the worker. */
-	for_each_possible_cpu(cpu)
-		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+	if (READ_ONCE(sup->srcu_size_state) == SRCU_SIZE_SMALL) {
+		/* SMALL uses the boot CPU in srcu_gp_start_if_needed(). */
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
 			return false;
+	} else {
+		for_each_possible_cpu(cpu) {
+			sdp = per_cpu_ptr(ssp->sda, cpu);
+			if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
+				return false;
+		}
+	}
 
 	/* Reader hint. Ordered scans follow GP start. */
 	if (srcu_readers_active(ssp))
-- 
2.43.0
