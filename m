Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997244;
	b=z7OLtKu178cJNpfNpOsD5870H96sVeACf/ws+N//jttXgWAjcN4QU8nc7A6ZtHUftY81
	 twh/pGPhUJd6GpiM4zxZpnGAsoBZDTFEjQfuUyznjb1e682BFkWgiqDrW4HtXgg94xt5K
	 2lpnwUtggpflaBUBHszV4AJtoxaHboKBWeeA2UM26y/xJ+rkG1TRrC/QkKFlxPya8ch2q
	 fG94YVXFnmsn5y1VwbhcMPNCiTgJzwKC1rnDvyi8upsYLc4nOh6ET1LBx1y09Ij/jch0Y
	 F+vTJ3saLSIp0PCyXd6IEevN+cZfVdMru+MlUgrt3+/GtvcCfRg/vmqxBewypzFpMbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
	b=jlEwngHZ4czIAieSqKly2MsjP3eX9Kj2IZUN4kbnCGPEc41N+rDUXZxBp3TFZOfSJ3/4
	 DceRNla1sQ4Ys1yPjmGu4Nzeq+V8hcezK0Ec/XgQnTG3tkea6/ogcNO8gsEfiiPMIKK4D
	 6uSLfM5qT9gH39NHQki89V0w1xo5jPkBFOFrbXZACsZ5FNyPGMp73So4Vc+Ew9mqZxwz6
	 M/fY440QQLnW+fBh5AFEA2sbx9XAzQmLd7EBlqzMw4rGwciUm447K9YieHIwvtOKxWoeX
	 JR/o1F1ZnAXooU0ptEOGJ/EER6hyr6YHRrMqog8cVqRopnXe7ks95ANJukQGMCcN+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O5NnswJp;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26323606A334
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26323606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O5NnswJp
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so900073a91.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997242; x=1798602042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=O5NnswJpVtirMeDC61fWWboyKJsjYifkK+GvDDxgkgzn5Ov6/s8LY/jLby8pqBL3Tw
         79h5deCaREVsEhXr12N0O5S7dNoEtq5GtVxUsRcvuj8kpFJ29dFvXBP4F9bSH/tWiYS8
         BDHCh7xPp50MnA2lWjwpzKRUFb7935ont0k7Y1C2j7OopyqY6ycsBcDbb1HT2yz3wtiM
         N3l7GfrW/NUA9NTNRXZgCcepw1yNdju/GxVjLEq4n2FHnUD+rADB0Uj9iDQB/ZdAFsrt
         euu+wBF1n/cZA4q+epabn+HbwGPeRKkWlEMffGsvcexfI0JxkDqvoI8Tr+cstUlsNBIG
         nNIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997242; x=1798602042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=bbTnFqPR0OqvyLxJc0ZaQHNCIx4jfDAYS/FdIkMCO4P0hOm2HRuTRiwtplamK2cQfZ
         A9gHrzZ2Ax8VkwG1NFDLcTbrzUjK722hW2P7DQBas0PYQUk+jPl+EfYPLTS+lX7dbSak
         yNYjAbH1qDR9AYnLjWo8x0Dk1KmrstRoN/qv5kn+GX/fjMXvAKLNArge2VTAcdeu5pxb
         Tv75OMubQ3CbQvyZP26x+3QAc8bY1g5d6hiQTWDto6Ek1J/9a5FrPrn0LEtjBWgcqSoq
         WzqFOh8+ftYnP9BKqpKmYaLJLOfqVfryV1JzcPclBYe63m/9ilqis05+VD54poyn2Jsy
         XmxA==
X-Forwarded-Encrypted: i=1; AL+hErGK4jxGlkNr9/wP3Cv4XDyLM57TLSm8XpjBtKIQOYVlXFADXoFJBmEsvMkXg8KE3IWPjg5XnLjnV50=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6toKhsOgSTex9aqvAXNbfYffAUF+qEv52jvcKceFzZDD9MxIz
	8jUWYYP0OHyTVttxJHX4+FXSAIWUt6R9QLfI7rbTT3uU78I06sDSvaAlFzsVNmFKPek=
X-Gm-Gg: AZFdTZfY7cZTiPH+vPp2+fr8/Tnt295hVF0EP63R2PA69LZuXr9BQXTiVlpT97s3/PS
	c4pcB5yH/TjZCJXkp1eekNCXhkPBlJeGKJw4iQoBDCB7YfJ3d9zj7+QBZ+3bMJXXKcU5m+QRfHc
	CIs47qMJAPQqEqtBkX38+/sdZPM/VXc1k0pST0JHURqk3O2WMykJCKZUFYPCie50uNmHvMCt0jN
	HuEFtVoSCu3EsqsO7mKc5IXbVqGcYQzGPHxaR5b8MpYFG7+GmXclWENAwIDCGoVqR8qFL/syiSo
	DH3j+OlQzxXgTpAOwEH8s1saiQ8Vjc+hPPX9KAU4n0D2l8fq9J7kmVa09ZJ9YNQ+B5G+EqTmxTd
	mTsGLxfycQhWc4ctncdO9KtPy9huLfFUTuLdC9H5uJGcFaMPynpVNvJrdF0Hpi+xPrqORajl96s
	w07MXR2nIiOmRUaD4uHF5Cy0LvhVa/mqb9VW4/l4DuuLgzZ7RhVX23RZpA3Nx314xnQsFNUtH15
	1xMRrKwLctcEh40+6+W3iEF93IISNYAecsjZhOcwnXBykc9SgsxOzB1DEGeQgmKDlZjoeBEfoak
	b+aJL5J2a4W3NyyBacF6V4enYu8khJ/F7mQ60BrkYuX3A4z4uvWrs6v9U1gqGgwy+azebXSD5EA
	jLW/zWLvoJjtJ
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr3983631a91.58.1797997242400;
        Tue, 22 Dec 2026 19:40:42 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:41 -0800 (PST)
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
Subject: [RFC PATCH v2 07/25] resctrl: Report errors when group allocation reads fail
Date: Wed, 23 Dec 2026 11:39:02 +0800
Message-Id: <20261223033920.69380-8-cuiyunhui@bytedance.com>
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

A failed allocation lookup can otherwise appear as a valid default in
schemata. Return the error so users can distinguish the failure from a
group using its default settings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c | 26 ++++++++++++++++++--------
 fs/resctrl/internal.h    |  2 ++
 fs/resctrl/policy.c      | 12 ++++++++++++
 include/linux/resctrl.h  |  3 +++
 4 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 718cda02a..3d39139c1 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -399,13 +399,14 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 	return ret ?: nbytes;
 }
 
-static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
-		      char *resource_name, int closid)
+static int show_doms(struct seq_file *s, struct resctrl_schema *schema,
+		     char *resource_name, u32 closid, bool group)
 {
 	struct rdt_resource *r = schema->res;
 	struct rdt_ctrl_domain *dom;
 	bool sep = false;
 	u32 ctrl_val;
+	int ret;
 
 	/* Walking r->domains, ensure it can't race with cpuhp */
 	lockdep_assert_cpus_held();
@@ -416,16 +417,22 @@ static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
 		if (sep)
 			seq_puts(s, ";");
 
-		if (is_mba_sc(r))
+		if (is_mba_sc(r)) {
 			ctrl_val = dom->mbps_val[closid];
-		else
+		} else if (group) {
+			ret = resctrl_policy_get_config(schema, dom, closid, &ctrl_val);
+			if (ret)
+				return ret;
+		} else {
 			ctrl_val = resctrl_arch_get_config(r, dom, closid,
 							   schema->conf_type);
+		}
 
 		seq_printf(s, schema->fmt_str, dom->hdr.id, ctrl_val);
 		sep = true;
 	}
 	seq_puts(s, "\n");
+	return 0;
 }
 
 int rdtgroup_schemata_show(struct kernfs_open_file *of,
@@ -455,9 +462,12 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid ||
-				    resctrl_policy_managed(rdtgrp))
-					show_doms(s, schema, schema->name, closid);
+				if (closid >= schema->num_closid &&
+				    !resctrl_policy_managed(rdtgrp))
+					continue;
+				ret = show_doms(s, schema, schema->name, closid, true);
+				if (ret)
+					break;
 			}
 		}
 	} else {
@@ -968,7 +978,7 @@ int resctrl_io_alloc_cbm_show(struct kernfs_open_file *of, struct seq_file *seq,
 	 * either CDP resource are identical and accurately represent the CBMs
 	 * used for I/O.
 	 */
-	show_doms(seq, s, NULL, resctrl_io_alloc_closid(r));
+	ret = show_doms(seq, s, NULL, resctrl_io_alloc_closid(r), false);
 
 out_unlock:
 	info_kn_unlock(of->kn);
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index cf5f5594f..b04b84e9d 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -336,6 +336,8 @@ int resctrl_policy_add_info(struct kernfs_node *info);
 int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
 
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 073444dfe..735da62f8 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -202,6 +202,18 @@ bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_doma
 	       policy_ops->supports_domain(r, d);
 }
 
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (policy_ops && policy_ops == s->res->policy_ops && policy_ops->get_config)
+		return policy_ops->get_config(s->res, d, closid, s->conf_type, value);
+
+	*value = resctrl_arch_get_config(s->res, d, closid, s->conf_type);
+	return 0;
+}
+
 u32 resctrl_policy_request_count(void)
 {
 	lockdep_assert_held(&rdtgroup_mutex);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 6b2a69a08..7bbdb9a0f 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,6 +353,7 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
+ * An optional get_config() can return errors for effective allocations.
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
@@ -369,6 +370,8 @@ struct resctrl_policy_ops {
 	int (*apply)(const struct resctrl_policy_update *updates, unsigned int count);
 	int (*retire)(u32 closid, bool private);
 	void (*disable)(void);
+	int (*get_config)(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			  u32 closid, enum resctrl_conf_type type, u32 *value);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)

