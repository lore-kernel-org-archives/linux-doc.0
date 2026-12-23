Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997301;
	b=yL/PmuMDWXlxLiCOW2PfAMogZJJZZsKi6+U3D/sfUNAmdI7igaSoqY88Fxspr3c4Eaej
	 ejbWWknNBLvG7Q1gynhsYv9vPXgja+f5GukBuDO9XsIWPWT7eQKpiQfDMrLXZYhAkX4Jy
	 /SrcFWpgzckGqS+OAFGUiQpf4u4zMOaDfsYB1unkzzncf1elKBfZQYQ2VgOmOHPa+q4xs
	 7eVSOiuhZjJ7DGvuP/jgTxqHg7X2xa+XGTlJM5Gz/K6Nv5nFTrjEZVHPCpDlwR/y74K8L
	 HExakBpVHKtPdNNiHg6Lz5qkDCa5SXNZSuPohJJiR6ebEW0zuhQf8Bvu0cBt7eGKkrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
	b=mn/Oj78ksGJJceWDZt8yc1g+XdL8epsCjISF3i9s1RvSRNledsH4oEm78x/OXlvE5eya
	 FasEHSfT842cCoJ7FQIESUN21WMU7TVGbQWEwUErzXD4flts5LmO8mcPkTXHf3sqOpiux
	 va/XYvHob5MTUwRs3r5Zg6t/Zzx7X2OcwHVyun1hoA0UXzZRVZDTtWR8LsxAW5KxeUMw+
	 c+MST2qrdoPyNrkYicvUolJSsZraaEmlLegDBBTCWPduv+doOrI4NC/CqrVZIKl1KW1KA
	 WsNM361ZIb4AAjhrQCav9VGKCZ/5PNFh1dxrTDz9QriKnFKOWtAiaMes98iskgDbtOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jRgMxEJs;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4864606A680
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4864606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jRgMxEJs
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb73499772so890038a91.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997300; x=1798602100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=jRgMxEJsGRNfF4RYvFjBx9MATVE3HB20WVDw0vM+sftoge0Yg0ALjdbLL63qa7YWQx
         8CKnn2rBNZVr/btXa2S9dUwbunH+EXYaJ+Kd+LJgogIxvqc8aM8GHliC+XAFyxypQ6Tk
         lp1sPf7eOCTOczZjobJHzptc5gHMyYWafPNUWhjCQw2VuRxzBQfB3Biy1CT/obQ3ZOcA
         ShAD61jOffrMIJ0Eg7LUHKmW6V+K1ITqgiARs5V4+j1U/sc87LcQggt8dAMlf0O4Cw9V
         oi8Nj5kjiSWa1IIQDPwv6IrSXNb64A9WrmErtmbCsGuDvpPvAF5Bwi7xd/rn2Li0hjqW
         /y3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997300; x=1798602100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=1BmnAfA/N6PP6nv1C16sodYU/iMioBX0g52NmQNhEX4khKV/TXHju23ihIkTy4q5V6
         dF76nyFWv6JOqRj47eI4EMXWpvroUYoTQnK0x5OmqxQSPqaytE/TyutyeiKJjsJIHmEd
         gVnBkDT1eMBqgHiCqjvHbzsSeNsZ+jhh3LnK+wk9leqkQkoviYkKzhIj0IsZYBi3lWPh
         ZHt61pfLY7f1xUusPATsx+iR0JXuwk2aHA+qgvjs3NAWVxuar4oo91tL4c3/G5dxuyWB
         /PEnOjZn0nNed1YHTIPWmg1U6unR4kNK0X5/nMaBeuyvx+W0oCeDfABOrNaE/B5Mzkx5
         jaBA==
X-Forwarded-Encrypted: i=1; AL+hErGjKUY39LtQnaW4JibdyacE83EFYkYx5jdQShRb5hIsUrF2Z2hhoh7FJHoWgKjBiy/1d2/5aCClvOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFehiDszkJgJ4amWGePDNhkKN+RJpqDlVzr2MIIKgeuspJ3sFua
	6kCmAtnKuL4LlkAjkI2b+cJ4ke/f4zabYpBH3kgW9Mfe8B33ESYhwsgolKnp3keCpTk=
X-Gm-Gg: AZFdTZdHUkt6TJF7POqSX5rz/93QLXU8OZFGVchCAYPITydbOnTeVE0KxKvTIvrkOnd
	Ftndw9qYlRnHRvnpxChyKBlkAt4DL3/umEYJ7LhIUUFzJMdd7t3o7jkWWjAaVIIxNxt7ovPsKj1
	UdwQCzjJKwAxgMijd8+yvuHkmZplb3xfPeNU6C2edLbSadAOXJsJozAQOzraVN0NHZdDJCUEHIC
	wmfuF0H2FrkOGnRZCh4VXrVqPXxqaDD5PSwyoGVXa/wr47MzwZeVd5RLVCv9gkNe6mcCEmvslfV
	7SXKfESTQ9YpawuER4ETc4r5XzLsxdRsnG+AcMPrJmEndiaGerE/lSRjWBFmgNTrZyfclh27LuC
	lL1orntnpazS1HLlKoaFGXfZsLN8UM6OeHAolYqqj8YaeeX4tOrnt2m8CI0P1mLE9/TskplFH7m
	uC5fTKE749Zi6FQHsPcyWy2MVlaQWwmMXx8NxnpQaoyxse5IJNRkKbmU6GcvNPac3lqRqx85GiD
	Kr9CY+ZbnzfsDcaT6YDacE+q1AZVGV4PoJ1lv6wY+V1pVlMxRyi/nrzKt0MF69EQVhLkXXcDt2W
	khLXDRPZYq7XcO89VWOeWrUisHTDtoTkBOYxFilec2CRHyoUjXjWTHq3GQhcTMTQFSMJLz+g9iJ
	Qs4SgH6TY8ZRL
X-Received: by 2002:a17:90a:d884:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3bbbaeb7ab8mr3752540a91.8.1797997300055;
        Tue, 22 Dec 2026 19:41:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:39 -0800 (PST)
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
Subject: [RFC PATCH v2 13/25] arm_mpam: Bind a request PARTID to a policy entry
Date: Wed, 23 Dec 2026 11:39:08 +0800
Message-Id: <20261223033920.69380-14-cuiyunhui@bytedance.com>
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

A request must select the same policy entry on all MSCs in its scope.
Verify the mappings before publishing a binding and restore the previous
mappings if a write fails.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 199 ++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |   5 +
 2 files changed, 204 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 651a65c34..7222d1138 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -547,6 +547,7 @@ static void mpam_init_policies(struct mpam_component *comp)
 {
 	mutex_init(&comp->policy_lock);
 	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+	xa_init(&comp->policy_bindings);
 }
 
 static struct mpam_component *
@@ -582,6 +583,7 @@ static void mpam_destroy_policies(struct mpam_component *comp)
 
 	xa_for_each(&comp->policies, index, policy)
 		kfree(policy);
+	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
 	mutex_destroy(&comp->policy_lock);
 }
@@ -2956,10 +2958,14 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		struct mpam_component *scope = NULL;
 		struct mpam_msc_ris *ris;
 
+		msc->partid_ris = NULL;
 		list_for_each_entry(ris, &msc->ris, msc_list) {
 			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
 				continue;
 
+			if (!msc->partid_ris && ris->nr_intpartids)
+				msc->partid_ris = ris;
+
 			comp = mpam_partid_scope_root(ris->vmsc->comp);
 			if (scope)
 				comp->partid_scope = scope;
@@ -3063,6 +3069,199 @@ int mpam_free_policy(struct mpam_policy *policy)
 	return 0;
 }
 
+struct mpam_map_access {
+	struct mpam_msc	*msc;
+	u16		reqpartid;
+	u16		intpartid;
+	bool		write;
+};
+
+static int __mpam_access_policy_map(void *data)
+{
+	struct mpam_map_access *access = data;
+	struct mpam_msc *msc = access->msc;
+	u32 reg;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(msc->partid_ris->ris_idx, access->reqpartid, msc);
+	if (ret)
+		return ret;
+
+	if (access->write) {
+		reg = MPAMCFG_INTPARTID_INTERNAL | access->intpartid;
+		ret = mpam_write_partsel_reg(msc, INTPARTID, reg);
+		if (ret)
+			return ret;
+	}
+
+	ret = _mpam_read_partsel_reg(msc, MPAMCFG_INTPARTID, &reg);
+	if (ret)
+		return ret;
+
+	reg = FIELD_GET(MPAMCFG_INTPARTID_INTPARTID, reg);
+	if (access->write)
+		return reg == access->intpartid ? 0 : -EIO;
+
+	access->intpartid = reg;
+	return 0;
+}
+
+static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
+				  u16 *intpartid, bool write)
+{
+	struct mpam_map_access access = {
+		.msc = msc,
+		.reqpartid = reqpartid,
+		.intpartid = write ? *intpartid : 0,
+		.write = write,
+	};
+	int ret;
+
+	guard(mutex)(&msc->cfg_lock);
+	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
+	if (!ret && !write)
+		*intpartid = access.intpartid;
+
+	return ret;
+}
+
+struct mpam_map_change {
+	struct list_head	list;
+	struct mpam_msc		*msc;
+	u16			old_intpartid;
+	bool			attempted;
+};
+
+static int mpam_snapshot_policy_maps(struct mpam_component *scope,
+				     struct list_head *mscs, u16 reqpartid,
+				     struct list_head *changes)
+{
+	struct mpam_msc *msc;
+
+	list_for_each_entry_srcu(msc, mscs, all_msc_list,
+				 mscs != &mpam_all_msc || srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_map_change *change;
+		int ret;
+
+		if (!msc->partid_ris || msc->partid_ris->vmsc->comp->partid_scope != scope)
+			continue;
+		if (reqpartid > msc->partid_max)
+			return -EINVAL;
+
+		change = kzalloc_obj(*change);
+		if (!change)
+			return -ENOMEM;
+
+		change->msc = msc;
+		list_add_tail(&change->list, changes);
+		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
+					     false);
+		if (ret)
+			return ret;
+	}
+
+	return list_empty(changes) ? -ENODEV : 0;
+}
+
+static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
+				   u16 intpartid, struct list_head *changes)
+{
+	struct mpam_map_change *change;
+	int ret;
+
+	list_for_each_entry(change, changes, list) {
+		if (change->old_intpartid == intpartid)
+			continue;
+
+		change->attempted = true;
+		ret = mpam_access_policy_map(change->msc, reqpartid, &intpartid,
+					     true);
+		if (ret)
+			goto restore;
+	}
+
+	return 0;
+
+restore:
+	/* A failed write may have reached the controller before it failed. */
+	list_for_each_entry_reverse(change, changes, list) {
+		if (!change->attempted)
+			continue;
+		if (mpam_access_policy_map(change->msc, reqpartid,
+					   &change->old_intpartid, true))
+			scope->policy_mapping_failed = true;
+	}
+
+	return scope->policy_mapping_failed ? -EIO : ret;
+}
+
+static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				  struct mpam_policy *policy,
+				  struct list_head *mscs)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	void *target = policy ? (void *)policy : xa_mk_value(0);
+	struct mpam_map_change *change, *tmp;
+	void *old;
+	int ret;
+	LIST_HEAD(changes);
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return -EOPNOTSUPP;
+	if (!reqpartid || (policy && policy->scope != scope))
+		return -EINVAL;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+
+	old = xa_load(&scope->policy_bindings, reqpartid);
+	if (old == target)
+		return 0;
+
+	/* Reserve metadata before touching registers. */
+	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
+	if (ret)
+		goto release;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid,
+				      policy ? policy->intpartid : 0, &changes);
+	if (ret)
+		goto release;
+
+	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
+	if (old && !xa_is_value(old))
+		((struct mpam_policy *)old)->nr_bindings--;
+	if (policy)
+		policy->nr_bindings++;
+	goto free;
+
+release:
+	xa_release(&scope->policy_bindings, reqpartid);
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f09431cf8..523ed5a20 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -114,6 +114,8 @@ struct mpam_msc {
 
 	/* mpam_msc_ris of this component */
 	struct list_head	ris;
+	/* A narrowing RIS used to select the shared request mapping table. */
+	struct mpam_msc_ris	*partid_ris;
 
 	/*
 	 * part_sel_lock protects access to the MSC hardware registers that are
@@ -391,6 +393,7 @@ struct mpam_component {
 	/* Serializes entry ownership and binding changes in this scope. */
 	struct mutex		policy_lock;
 	struct xarray		policies;
+	struct xarray		policy_bindings;
 	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
@@ -536,6 +539,8 @@ int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
 struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

