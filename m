Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997187;
	b=2x+t9JySG2w6evKfdR2gu0rrVE4PhicqU80IF/oROaDcd8DmqK1iDK/nDMvl1/yqyjBn
	 M/r843bVvKuotuC0Q1bqh4FTzDfFHC+wjpJBNEtJN+X7r06GzrhJmvEkRvSKqtEb4aSx8
	 jm2Ft4qhQ8lHme0Piak1j3miPJ4rkhoPXwsoxRuWZEGMPfXelQFTC0iS8nR2zbsKzGd3A
	 3QXCQqgjBif524c2MXvp/mjUElmOHxV5fBCMQD+ImIdB26AH6fUNEmxb1nUsqxL0klNfS
	 w116LikB9Yo0K5vdzhUHIgSdrjjlVXTSLh8lFEzfhwe1xR+Cfy325GRdN5faqWiVAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
	b=goEQ3pCwLDkP4Rdi/psFbPSsBPtbMdyfKtnwKrlPwhjLGo1zt25J71sc4dvbs+aZboue
	 LE9n7kVZ9W6YFGSO+/wWGMYZ28u3IFKmBKQxbk/9KkDX5ocQUu1pLGCqXwBpjnHQNaZmW
	 6pqYhclSVmFWSvshr/3ugiTwmM+uFyMIK8Ev8SonWh+IFSlLXEIqfikqK22+BM1bJDQIl
	 SthMv1DPdwqq6gNbNQYdKv+pLQcWD3Zk+1n+WpY6yb3UX/0xuNrS6XsZ4jGUrcqicYCCM
	 0T/LvUt79Af88D8eU/V52AqdwNRBEKr8iW6gUWrKjY+7GRir+MhwvaXz7w4x1D9uAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HRduDa+L;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F739606A336
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F739606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HRduDa+L
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso636926b3a.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997187; x=1798601987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=HRduDa+LINQgR5o/Ij1UyTXaLiHOQEmJa0cQkg/Sm27WdNhKHsOsu73KBkj7efSzWB
         zW2zPre4S6TM8jXdMTcmvp6Ft2jKMuiVM9GhTi/T/BaaOwEaZepBsOk7KzCkZLnKyFjy
         VFqJrX8Qkpou5iXWBWvsLuBhyddeA4GbUzQ4kn+vMjhM6gLDuuMX9DZDt6HcTmq9dPUB
         aiZthy6LlbkYe8v6v7zXPuUIyFJxtJo6bA9nKRrVg0fwj7Kt99A4swawtYgFYqxoTD/J
         V4kmiUwbrjC747n+5CGx94JrjXfrf3dvOt31TBOCLXMHV79B17j8QqSJIXmSqN4cgqqv
         PJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997187; x=1798601987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=S1+PL+duNjwjpM0QECwZIOHmYebZ/tqUwBLxvNA5Az6QH6UTxAk2ceK+f4KQftL+2r
         8jpac4uojN84kDPgla0/Ap9f8QfcXcBDmQR9AgC6wvhIfxrZotiuqO5air+D6iMYOQ5W
         fCWB9vteVzpCZHI+zP4LNliwL5N0ya72Ft/u5x58D5aeTqgDDCltS94dlBzs6gZjPns9
         CwV+equq7chL59cJF6XfqOLd/YTeWw8t4CQLJhmlnoJPQW9HCyKNkVThVmMmSYG1Qzxi
         fATM8KEDuq6Yk7jr3j0lJXAFgh4+uOz6WCT4Gm/w1IsGniLYcF3Gt0br5Wi31ojFsYDj
         7Isg==
X-Forwarded-Encrypted: i=1; AL+hErH9dr11HHN/njZhXqWp+xMwpAV0md4vOmcIsD2OdleShkjdu/c+iOv9pkTqaiwxNsoVIWI4ZGXjAx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbVTsz77SYdH79iH5yHfcNlrVvN/Cr2xKO/0FJSuRy6W4JOemV
	JDEqRlDfVp6Cly2QOp6q/N3+OF/LsynBldZ/qrvWJXPotbGg6yv/QcZCw4Gy/v+4b+o=
X-Gm-Gg: AZFdTZe/ovLDTuLIDUBI8OLa+QA1Uo9156uYm0p+TJZz8UfVvX2B74dAn9llM6dAVco
	S+JJzFvzLnBYMks8/ekcVGPYUWqUXcPDi6LEI6h4dtuUFNXw23pW8w5MzwqkJHPL55Cp47C26uZ
	y5lxIxEHRI046T0NhFxTfkKCZ7kHAzX4C/G2drq1M8p9uPASo6PhbMgw+7hJdRR1X6VtVIxrJEQ
	OZx9DFOZuI8Arulr+S1xUHNwvmXKFqZ+pMQpwMurDLv1mM3xohscN/XScMipkogI5U5IhQCmTdM
	sLpjiCLrgXrZ9zHHHQNeAcUiPb+X2IyNB1mGK4uhDVRkp1ZQJno9CL6PEjt9s90h5KLt0eZeXWZ
	darDQ4hJuhqSbdvug6NyDDHwmmpQP3KUHdHp+YmhDDZli9X/L+wQ8ckh9odjurJsgTUaoYQzPtQ
	DusxjNpN47UfMQQVsWGynSPx42o0UadcynZAQCUt3qLgjthA47Th+Yej3oGXKAJI62IHaUAu9gC
	NdCrvbk8Nj4jOXTc5sQXhoopZnnMQMI+Z7rpv38I1pqC12r/yW1vHX0H6IcZ76AObzFjSHX+5f0
	ck5HAYqhS7j+P83TIG8BFlUFy0yBn94Kdna7APs+nB1To6gjfI9244c5AGDrp+otxN2a+0MYD05
	iPNjm8PU6QEBW
X-Received: by 2002:a05:6a00:178b:b0:8e1:af82:d3b3 with SMTP id d2e1a72fcca58-8f274dca1b5mr3987804b3a.23.1797997186545;
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 01/25] resctrl: Prepare CLOSID selection for policy groups
Date: Wed, 23 Dec 2026 11:38:56 +0800
Message-Id: <20261223033920.69380-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

Policy groups can use request IDs beyond the ordinary CLOSID range. On
systems where RMIDs depend on CLOSID, selection must account for dirty
RMIDs across the wider range before those IDs can be used.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h |  2 +-
 fs/resctrl/monitor.c  | 28 ++++++++++++++++++++--------
 fs/resctrl/rdtgroup.c |  2 +-
 3 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277de..3228fabd9 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -417,7 +417,7 @@ bool closid_allocated(unsigned int closid);
 
 bool closid_alloc_fixed(u32 closid);
 
-int resctrl_find_cleanest_closid(void);
+int resctrl_find_cleanest_closid(u32 first, u32 limit);
 
 void *rdt_kn_parent_priv(struct kernfs_node *kn);
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464c..6cd5303ac 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -232,6 +232,8 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  * resctrl_find_cleanest_closid() - Find a CLOSID where all the associated
  *                                  RMID are clean, or the CLOSID that has
  *                                  the most clean RMID.
+ * @first: First CLOSID to consider, wrapping around to zero.
+ * @limit: Exclusive CLOSID limit for this allocation.
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
@@ -242,31 +244,32 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * Return: Free CLOSID on success, < 0 on failure.
  */
-int resctrl_find_cleanest_closid(void)
+int resctrl_find_cleanest_closid(u32 first, u32 limit)
 {
 	u32 cleanest_closid = ~0;
-	int i = 0;
+	u32 i;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 
 	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
 		return -EIO;
 
-	for (i = 0; i < closids_supported(); i++) {
+	for (i = 0; i < limit; i++) {
+		u32 closid = (first + i) % limit;
 		int num_dirty;
 
-		if (closid_allocated(i))
+		if (closid_allocated(closid))
 			continue;
 
-		num_dirty = closid_num_dirty_rmid[i];
+		num_dirty = closid_num_dirty_rmid[closid];
 		if (num_dirty == 0)
-			return i;
+			return closid;
 
 		if (cleanest_closid == ~0)
-			cleanest_closid = i;
+			cleanest_closid = closid;
 
 		if (num_dirty < closid_num_dirty_rmid[cleanest_closid])
-			cleanest_closid = i;
+			cleanest_closid = closid;
 	}
 
 	if (cleanest_closid == ~0)
@@ -1876,8 +1879,17 @@ static int closid_num_dirty_rmid_alloc(struct rdt_resource *r)
 {
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
 		u32 num_closid = resctrl_arch_get_num_closid(r);
+		u32 idx_limit, last_closid, last_rmid;
 		u32 *tmp;
 
+		/* Include request IDs that can have RMIDs in a policy mount. */
+		idx_limit = resctrl_arch_system_num_rmid_idx();
+		if (idx_limit) {
+			resctrl_arch_rmid_idx_decode(idx_limit - 1, &last_closid,
+						     &last_rmid);
+			num_closid = max(num_closid, last_closid + 1);
+		}
+
 		/* For ARM memory ordering access to closid_num_dirty_rmid */
 		mutex_lock(&rdtgroup_mutex);
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507..ca8828fe5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -192,7 +192,7 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid();
+		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
-- 
2.39.2 (Apple Git-143)

