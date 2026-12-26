Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276461;
	b=fcHoZvJIM0miMTiMibi/wf6/PkGIduwqk7pVl0/pnwMaaM5DqeF8+B2H91qubMTkZUUG
	 RR0SuZ1I39mNNGi7Yfm3XXByEVMQvVtM/ldBPZsWVw+tffaWO9XCcCFzOGCYsZkxkQ7tA
	 dyxUjQQJ+csNvObF4Nyh30oTRDJRjZP3XJYYJnqgMqHoqwG9cN3rsS9WPxb/e2123uF0m
	 OWmqooaOSgbYrfmvknTbmncIDOoJwPqtdW1hYCd3Uzo21Fg4LZ5D1BfF2ZceTo1h+r0Uf
	 DVz6oDRxV9CiJSzrMIuMyfXQv3by3NBmfyo+295poeETtCGHgu2oWVULncqjQ90tS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
	b=xyMphRruBb555KiLGRWqTW7bbynC1roXWukEnMjYxS7izqUx38rfvH1WLMoH1NayJMsX
	 x5LbmFlaMfIce7TwRUq4qsAyfpHv2QKvbmtwp6wGTf76ZQ3rYX+E2aqbC60GLmpVEn61d
	 YsbMYN6xyxiRuKjxIMDmpfy2FnrXqRYdiP2H69ABF3lgSLRfW0pV98jFrMFbctvlYOA99
	 y+3F/b19ycbBZ1AIGdBpxpSXcbuLlCkJBYMDEQcAcqv9zGuIyhZW2ulNwCJvAlVvHzndn
	 /fAJfvgrNpZ0O66SQPBQv3ZR2UfotMGzL2st9wiPzlyqaWXIQavcC1MzANHkRbYDBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6336F606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6336F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso6896365ad.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276461; x=1798881261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=QH59Co6WXnS9uEDTSjqnHomhGEy9akUns4rNP0oFLtJsBZunABA9TE8iggbMzJbWQc
         TqtVucbLMbmfXyb/a7ECDT7g4kMfUlwR6h/Qckdg67H6AKYgrycTUnaFV1SE+sKu9/8J
         wkn1CDuX50LJPz8YRCT9tx1SatzSI/YhVmXnuRzcIzVxJNDvs1eLKt2b2N6JLVMW2UBf
         DxiuDs33rK/dc791+uTpgQ8NarBXQIfLua1YmsH6mvmk3Y9EjXG1dgziQf0H9SS9uLas
         o+XH7FZDcF38NK39BlAp0oUxLMzX+ICNM6Vy/+673befc/veL9K0JpB8Wb9Ju1zJDsdI
         rItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276461; x=1798881261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=1zpOyilRCDWjonyvcqKGkyKgLgUertZV0Vo6kFOPtLQO2bQqmjuE0hsINP7rduHovD
         fS9KtINNphPK8DlzSff8WAKFPXJPHLeZmM235GjOv1xtSrbJmsEFuoNjYgEAbOQMNjGP
         7RhfhjPLg1ZrWuffYBGkwS9bzwNGpbYfcvL4TXGg+kAwSHFP+7aWCqC2zXwaFOTJT0sl
         mNfASP9YIi7fpFyT16TkC4NEQD86S2yGv9xK3xw9fmfqpdc+JGy7g0Ed8H3jOUj3lWUs
         Pno7P0kq6YsXkZStk5X0qKZD7fP3ypjkS1prj7AjkbqU3hWYWMNs8ziBTtPQAB0+RyKk
         1CnQ==
X-Forwarded-Encrypted: i=1; AL+hErFMRBFxivUlX64wR8DUg1bwcCXi93b+l96Q9aOtGDuW/MxkJjYRwIs2NXv8GkLGYV5DMPo8XImhH18=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLolfL7hMdTTI9bUlwEwTR6mtGgJw34kADuvz7IWPtsAuCIOEF
	8YCsbAQ7ltccSewTLWTAGzxoedVwVT1/XtpvMLysle2DI12W9+hza8Wd
X-Gm-Gg: AZFdTZcuk2iI+REWmmjE4l4oIn4d75ACibizVySF4jM3Uqzv+f7dJcGGb9GH+P6mqIt
	DMbliwH6dtt+tLd78zsU8yfq/nn4nL6PHSIYsQs8VIGsjM6Px//X2Tv2nBNAB70BOiNhGf7IMK/
	7koc/DwWceiWy67Cps6E093m1iqFpp8T6MVrORJbFP4Srh0iB2XMHhR4yGl9/VAmQa92cc3bm1X
	4duG7uGEQYWaygn1bCc8kcWf5oDRnNPTowU0hqi4F7pklSrkMy+Tro00bYjld5O0uGqWl7pYGK1
	q4VcpwZewFZt2Mr1Ppzw9KTPcT/lp2V81nyWXE/DQpzQqxMwpCAbN1EpxwdEBVrWZTDI/Yt35kz
	1dnCpam36J3+9wTa0mh8/ihbDI1Yq6Lvxz+Ttq4aWx5ajBQNxtqS7XjdC/M3K+nV4+sjmY+hrNd
	JAPzqL+JRqoUhsKFRGPjCYSMCdAHqYXkZTRWeZEsVJoHESDb30xXzIOBVCOZe7qKIYJmo24Iky3
	/Sm9LZEvGWN/fpIMXV5/C0WnsOA0U10DwBBh0Wum8YzgmKqG0QFp1Bsrl6cVfAgtn6UeoaOOJCI
	xlkYEGAfB5kPMHM59JNiqxbItkV43AItOHfr1IgPpEE4Rtxqey5XZoc8/LfAG5kvMoS0aN1IcAx
	xVeEVGpfLchpLcpATCfAdCbBzAHFt5p9LDHVdbfOCMgq/S+NZg4+30pCZ4fOJYzolgQ==
X-Received: by 2002:a17:903:284:b0:2f7:2f20:790a with SMTP id d9443c01a7336-2f7722fe7d9mr128114725ad.32.1798276460718;
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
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
Subject: [PATCH v3 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Sat, 26 Dec 2026 17:13:39 +0800
Message-ID: <20261226091355.1070781-2-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e5..1ab5a1cdc1635 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0
