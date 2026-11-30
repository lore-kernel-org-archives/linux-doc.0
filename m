Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005814;
	b=jDFr7n9+LYkMyoNFySiqpgkQ22XkhHYMn3Hvy/GsRtBivG7eX84e4W7HpybL4rYEct+A
	 m0T2PNkjoV96pHPSL2T0N6CE7d2CCYuOiopmI0KGjnhCL/27My6hu1EWV9bbAHejVAcZ6
	 fMhDbAEKKVO6d3R8r9htNy/sw3BMxEvnoYNisIKdwlYidaTQM0LjWDvmie/tusTO7gxz4
	 OqQKFkYbBz6F7n4RzMdFyYn7WzEiHVKpeixC1WIGBviDCXbvrMG/bU8mgDHmMjDRut98D
	 6kqyhCf1OCEFA2Opx9RTN8D6WRVI43C3kVJvuod/+tWF79kw3Uyi+RsGvQxqo6o9qYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
	b=yjZH78AuZeDb0hKPxcjcaioyqeFu6KBCvXtzX46kduVRfUt4Vx0ou+4peXAxxyG5uLoh
	 3YlZKK+6hcG9DrRkKYVxQaJMdgab4eG1C8/e2HDKJx22xsu+utQTqD5GOdjlvP44ggDHi
	 QaHtirhQHj8OLb/32+CKOy80uiX7tzd/9AV0RofM7SberKcXYyEuYjhQw3BJhochCmO2d
	 ANvn2Xdevh4AKK90cfXtjIc+RJV8IAzOpEfAO5o0atkwLhlEXjp/nZx83cJI/aNKxRYdb
	 7a5HKV0Hs5IMDJ7BPp44xR7c1uwmg/1Yh9d8oCu1AmR5x9mgcNA+xc7f2Unlc8gXzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DoTWekKB;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B479606A327
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B479606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DoTWekKB
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so6448366a91.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005814; x=1796610614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
        b=DoTWekKB36/DtEiRcMZdVRBfWUGfbH4GbDj97R+EcWTJc8/tYMbdUcw3b/4D2IXFmg
         0Is/bb0jfEBnsSMJ7CCGX1n452BMm213jDt1axNkduErPzv6g6BnkHTbBmuNjBPRgBq7
         8Cf+/krKVQPuBfdYqL+g2bg/haC8b3mlsDAvCo4F+VKxr5sQCoN9CakbARQ5dsH+W1nA
         CAYChXN89aZPYKwbFEQDodbjmI1lrNomCMPkGqQYld5J4GbCDb0w9tfbuf39bOIK3bal
         k6TEf9AuJVkVeOmPJcHMzyMfKh8d7asrDsU6tKQe+hTKnPZXM/T5Dao9b+CY4U69R1yq
         +Ebw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005814; x=1796610614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
        b=frKJCDE0QJYqXQfGgjjCgXofV1e3H3b+sLkPqXo9BjGq4f1YnzLQMqwFkPgCOVCXQ9
         uqHgBGcACXqCoajuC7M6iH+loIOeUvhEQXdQXcmOP7AtRifavMXC93eU3LtShqqNaGLB
         snYDUJ++WrHEW5xSmYiME0awq8npwRsrM1UZNkQHoWG0MpKkt9e1ip9/yFucJ6ZImS1J
         EO5pK0UHGF5WinPlSIdvPVRYCxB0q1ITD8avslO0wJvMxvCBnpDoiprIZsUu8P7QGat0
         AUsqyFhvPQPKSPeE0ZKzF9ux6ZKMqD+Cgy6c+EYngMsi1E5nxmZ0lsfOoQnpDd4cpAen
         76kw==
X-Forwarded-Encrypted: i=1; AL+hErGvWRNP6gTOl2752bYJj77HajMXkNFsdXfUJj7bMzv91uCScMvw1dt7O4cgdLB2DdS3CvTEcvTb3+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3H/sIOtugeuh9IXqubCQ/FtNDI3EQkXaVQiyF7N+X34+IcgiK
	osaoXvArpEPXnDrdQ4asp6HTwidGej4vpC3k3tX6uzzIw0r7Vzpkv+OEGGtxsAaCPf8=
X-Gm-Gg: AZFdTZd0qvhXZDSkGYT+MMH0sisjtlYB5YlOunGG81oaqJMx2Ji4btUtfn/IUtGngRO
	H9WH3SXX+ooR2dp97H2i8Kp04wYFdwK3YMFJOV/Wl4QUuhlQRovhUSt7aeOEU7rXS4eAckIAt74
	ijOR8xDlPIUTaZ3STVFS+2u+aXUTNEMavEYwYTCOveJaGvdJPsLai0xnxg8vi+kDrBatWSsUVi2
	PJXyQkh8RRQEQQzeouniq8H5VbUPSz7v5AC0CyJQDStRn4LZxodayW2dkkt6Tlg587EuQQPRZBw
	rmVOBb73jw7FsC6Xccpeuu5AOZUuNUHZYky/hXZVeIvOm/QRw+hTB9QLJ7pVagqtqSrF+9Bumg/
	31G+0u/u3EJEpSFH2//FNQfIeWRtPYRpAdv4OXbGSqFGrtesyAnEPcaD1l2hI5Qfrk8YZWkaBcr
	LP/Ugg/KOyrIKJtMSl0Xeln7DtjIRRS20/jQVw5E1T7JMPL0Rgx9gM9JDO53S5wXnyge+N0gxBC
	pCvmQzLfNjtjokIGue7k8O8QYLjtnrQ0ONK/yZYFBOoNQzEATmRuyvnW3WusqLcNr0IlAXY+9xU
	Oo3E21mQKmEKvfCTd8qdRtRu73warBuyT7Bc5JC9QPFGZ16kziJp+kRDjL1zq5ULG7gwXCugEeW
	fbm8BiIp65uKD/g==
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34024427a91.11.1796005813683;
        Sun, 29 Nov 2026 18:30:13 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:13 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 01/13] resctrl: Introduce interfaces for logical control IDs
Date: Mon, 30 Nov 2026 10:29:17 +0800
Message-Id: <20261130022929.71748-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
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

resctrl currently uses a control group ID both to identify the group and
to select a hardware entry. Request-ID mapping allows these IDs to
differ, while I/O allocation continues to identify a physical entry.
Introduce separate architecture interfaces for control-group
initialization, policy updates and I/O allocation. The x86 and MPAM
backends retain their existing identity behavior.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 19 +++++++++++++++++--
 drivers/resctrl/mpam_resctrl.c            | 19 +++++++++++++++++--
 fs/resctrl/ctrlmondata.c                  |  4 ++--
 fs/resctrl/rdtgroup.c                     |  2 +-
 include/linux/resctrl.h                   |  7 ++++++-
 5 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 46ec3fa368ebf..1c2b20f623a37 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -47,7 +47,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return 0;
 }
 
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 {
 	struct resctrl_staged_config *cfg;
 	struct rdt_hw_ctrl_domain *hw_dom;
@@ -67,7 +67,7 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 			if (!cfg->have_new_ctrl)
 				continue;
 
-			idx = resctrl_get_config_index(closid, t);
+			idx = resctrl_get_config_index(id, t);
 			if (cfg->new_ctrl == hw_dom->ctrl_val[idx])
 				continue;
 			hw_dom->ctrl_val[idx] = cfg->new_ctrl;
@@ -89,6 +89,21 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	return 0;
 }
 
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e26..2cb098eaf22a1 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1505,7 +1505,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
 }
 
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 {
 	int err;
 	struct rdt_ctrl_domain *d;
@@ -1523,7 +1523,7 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 			if (!cfg->have_new_ctrl)
 				continue;
 
-			err = resctrl_arch_update_one(r, d, closid, t,
+			err = resctrl_arch_update_one(r, d, id, t,
 						      cfg->new_ctrl);
 			if (err)
 				return err;
@@ -1533,6 +1533,21 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	return 0;
 }
 
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index a37b245fd02a0..eb3248350254b 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -827,7 +827,7 @@ static int resctrl_io_alloc_init_cbm(struct resctrl_schema *s, u32 closid)
 			       sizeof(d->staged_config[0]));
 	}
 
-	ret = resctrl_arch_update_domains(r, closid);
+	ret = resctrl_arch_update_io_alloc(r, closid);
 out:
 	rdt_staged_configs_clear();
 	return ret;
@@ -1058,7 +1058,7 @@ ssize_t resctrl_io_alloc_cbm_write(struct kernfs_open_file *of, char *buf,
 	if (ret)
 		goto out_clear_configs;
 
-	ret = resctrl_arch_update_domains(r, io_alloc_closid);
+	ret = resctrl_arch_update_io_alloc(r, io_alloc_closid);
 
 out_clear_configs:
 	rdt_staged_configs_clear();
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507c917..caa9fe68308e5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3861,7 +3861,7 @@ static int rdtgroup_init_alloc(struct rdtgroup *rdtgrp)
 				goto out;
 		}
 
-		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
+		ret = resctrl_arch_init_ctrl_domains(r, rdtgrp->closid);
 		if (ret < 0) {
 			rdt_last_cmd_puts("Failed to initialize allocations\n");
 			goto out;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a51908..a5e3e4b3fd836 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -410,7 +410,12 @@ static inline u32 resctrl_get_default_ctrl(struct rdt_resource *r)
 /* The number of closid supported by this resource regardless of CDP */
 u32 resctrl_arch_get_num_closid(struct rdt_resource *r);
 u32 resctrl_arch_system_num_rmid_idx(void);
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid);
+
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id);
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
-- 
2.39.2 (Apple Git-143)

