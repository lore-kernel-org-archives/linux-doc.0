Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997310;
	b=LHeMwZOrTcccTXupKcLQ1xLPVbXLXWPq1IDSRLCntye83IRVdRVYGiSSaYnsehQnqbKy
	 esUyMkwbpOzne4Cx5yTIDNy38ifjjUIZKq0H3HzdXdPrSwiOPB9HyxxaOjt0b6hQZTKJM
	 b7YnufESyHfbI+igZ00Mhc/EeSvfzv2MmbzJC3HRiSTGMkM0djujPVdZ6YSBblznK0+dn
	 P7+7L0oSvF3nwbSXc9pqFDxUZMfJvVbOoSZd5zVZ66QA5IdMTRDADiR5XyrcTvwKzIVZ0
	 lYcgu6LKYrw5pX779CSjvdMfcudO1B3cM4/5FBTh2cuXxaxJ/iuaVAHvxVlus7Ectnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mIRcGIYRvodLMaQIC/y2dYcKBPh8TspH3L/gVo0rGTA=;
	b=4gjrHt0Cz+2c1HvBqjtRgPhQ+60bzFyQuQ861c4O9M4yloO5981Gbzx3XboyJLVOKqwz
	 NxNepqa0dzLu1KxJ9Gc9TPBkOaV6ojf7clzBGElHkCsyAda3XvFBZn2MI1RjW/Bi8P7Lb
	 PHzn7ICJuqS+/CjNkC08jgdIIbC0+WODwpM4RPvSKAnTW0fdBWOqDlCINtMc13np4nGkN
	 jRrlyzaPud+JPGX2TfDhT6Xp6uDj80sNvJtn0Wwoof2elJq3QS89FRB5cPUG1ap+oIbwR
	 c7laO6SkntqjN1EXy7u5yZkZEX218SnRHqepx2PLEYl1CPRNCAeaA1FgDIKpQCljbYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YnTMexWA;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B080606A337
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B080606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YnTMexWA
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so700962b3a.2
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997309; x=1798602109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mIRcGIYRvodLMaQIC/y2dYcKBPh8TspH3L/gVo0rGTA=;
        b=YnTMexWAt74/oYotaA8Ee921VojZMlOmbnaP2C0NKT7L1S4Jq0fKh76URidqJsACyB
         nB1FC7DmUG9aLyu2B70iFSMQwOHsavz/NPle1khYHGUBvwQm39+7KGRODHdV/1lWeXI5
         tN82gWlxEyTCkNlBo/j4ulTsgNRWuVKsN8NFXBAd2NcqIFzPCz52bpkJX3CF7RXhBcnV
         wuY1+ztVK1zRHpe5e/eht/p2RkcO9HG2AlDDFVKb6LMlOOp6KYCAikQtDaRby8R+VgKX
         h1/sm2ISpV3LaObqD7/gFMEv2wLHn8gB3EvlroP8fwYEf7kGSagCTWIWnRwJsshjJ+cY
         2Olg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997309; x=1798602109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mIRcGIYRvodLMaQIC/y2dYcKBPh8TspH3L/gVo0rGTA=;
        b=i3xvkBiKnZ0xPfC7Ni/cfJBXZvcULNeGuHtC2lsKs7edYiiJKn/GjnHNeoLbAPSTXf
         x6xtO1xzjqoIke4Vgax+GPg5KRz/XHP1zBi4aRo7lGp3bR/wVekuB1RcGLmQWV6poph/
         E8aFV8DlHSxWw21++6YnpozpxX3b1g/jhMqP11A04V0tinhHr1+qUT7cJgs8ELrLQniL
         b4pIySJNtMqOn1g+Iny/MWSxjkI+ClNQ1jzbZGsuMtxPkQR9SkOVgR7mu7qIj2tCqccV
         U2uck9qNAyjLf6bc6Nh4bApwqG0BodPeQeo2SmHvLU+/Yg3mCZUEddTifZM0ySPc+qbp
         Db8w==
X-Forwarded-Encrypted: i=1; AL+hErFwg1d5nF3u/C8gq7alVf2hsQCStF+W4EtAzAbzqCysLkX1IvIqqEsASuTEGFdSjn/86XDOS/eAM1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXG0YD18wA1rH12/GuAKeu6eJ0vltIS8hIi/UcizBGLb3wtQ8X
	17WI1rIfNoT/zT7v+Td19AffLQzFVhVbac9/eM+JhZy0n2sHm82qwOlYwhgEsJypBVU=
X-Gm-Gg: AZFdTZcA0zILJ8rzpJWBjFikgoYdNRKMC8rlsa9YZFPg6Cf5U9VQfhzcIPXRSyhC3x5
	/Q0qTPqsAsMjmZUTPwU4cGWOkh5St3Gp1dfRvp2RHOGr/fql03N2XKvIHSYukhcAwM0cjuF33rP
	8NjsDR7utIZehQIRJYcgVb14rh5rpJs1TO6urR1IQQ8IbTmvAz0HUMlrLvYw6Qtc0HHqiIruGF7
	KC8GL86zpLKJjWMNPTIFedP0kKAjQ0QBddah9a65ZeZ3VpmT4tMEJklDkGelFqJZU9I/b6kf++o
	qONE2HIRpRJwDMBaBuxhJmAzgl0lzhblZv9BkUewUwt4NbGQYiZRCsvuVBsETrjLLOAbkxsCSbW
	BtB/KPfySzxBmI8YUIxCSO0D+GLbTqMKz/QBhehpNGJbZqJJc8egFyWONhxYaG7hb1Mt0tYggeF
	603prWV4tS4Nr7Q+OlbmC4+r5Il1yzU6xW/6PS6qC12cSRk72/V8r6m8AbQQo2niZtj2i0XJSn3
	0bUxjyw1l2d2qnrb97bIwtpngm9AH/TjxCM4vIP5xUHaNemQyjo44QwfLvB46SSY68Q1mrM/S/n
	UTvYOKh9IaA6/p/UzL/Q8QBfzydjWYVMd/2alpvHbgVAL2HvTTr1lALkQDGQwZVvIDOIed9Rrvy
	zuf+C+p9dU22EtQ==
X-Received: by 2002:a05:6a00:4aca:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8f274da6862mr3595913b3a.10.1797997309410;
        Tue, 22 Dec 2026 19:41:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:49 -0800 (PST)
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
Subject: [RFC PATCH v2 14/25] arm_mpam: Write policy settings to internal PARTID entries
Date: Wed, 23 Dec 2026 11:39:09 +0800
Message-Id: <20261223033920.69380-15-cuiyunhui@bytedance.com>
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

A policy can configure only some of the components sharing a mapping
table. Initialize the internal entry with valid settings for every
component before binding requests to it. Updating the entry directly
lets those requests keep their bindings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 248 ++++++++++++++++++++++++++++----
 drivers/resctrl/mpam_internal.h |   3 +
 2 files changed, 225 insertions(+), 26 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 7222d1138..bce7a91b0 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -576,13 +576,35 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 static void __destroy_component_cfg(struct mpam_component *comp);
 
+struct mpam_policy_config {
+	struct list_head	list;
+	struct mpam_component	*comp;
+	struct mpam_config	cfg;
+};
+
+static void mpam_free_policy_configs(struct list_head *configs)
+{
+	struct mpam_policy_config *config, *tmp;
+
+	list_for_each_entry_safe(config, tmp, configs, list) {
+		list_del(&config->list);
+		kfree(config);
+	}
+}
+
+static void mpam_destroy_policy(struct mpam_policy *policy)
+{
+	mpam_free_policy_configs(&policy->configs);
+	kfree(policy);
+}
+
 static void mpam_destroy_policies(struct mpam_component *comp)
 {
 	struct mpam_policy *policy;
 	unsigned long index;
 
 	xa_for_each(&comp->policies, index, policy)
-		kfree(policy);
+		mpam_destroy_policy(policy);
 	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
 	mutex_destroy(&comp->policy_lock);
@@ -1884,35 +1906,15 @@ static u16 mpam_wa_t241_calc_min_from_max(struct mpam_props *props,
 	return val;
 }
 
-/* Called via IPI. Call while holding an SRCU reference */
-static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
-				     struct mpam_config *cfg)
+static int mpam_write_ris_config(struct mpam_msc_ris *ris, u16 partid,
+				 struct mpam_config *cfg)
 {
 	u16 cmax = MPAMCFG_CMAX_CMAX;
 	struct mpam_msc *msc = ris->vmsc->msc;
 	struct mpam_props *rprops = &ris->props;
 	int ret;
 
-	guard(mutex)(&msc->part_sel_lock);
-	ret = __mpam_part_sel(ris->ris_idx, partid, msc);
-	if (ret)
-		return ret;
-
-	if (mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
-		/* Update the intpartid mapping */
-		ret = mpam_write_partsel_reg(msc, INTPARTID,
-					     MPAMCFG_INTPARTID_INTERNAL | partid);
-		if (ret)
-			return ret;
-
-		/*
-		 * Then switch to the 'internal' partid to update the
-		 * configuration.
-		 */
-		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
-		if (ret)
-			return ret;
-	}
+	lockdep_assert_held(&msc->part_sel_lock);
 
 	if (mpam_has_feature(mpam_feat_cpor_part, rprops)) {
 		if (mpam_has_feature(mpam_feat_cpor_part, cfg)) {
@@ -2024,6 +2026,32 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 	return 0;
 }
 
+/* Called via IPI. Call while holding an SRCU reference. */
+static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
+				     struct mpam_config *cfg)
+{
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(ris->ris_idx, partid, msc);
+	if (ret)
+		return ret;
+
+	if (mpam_has_feature(mpam_feat_partid_nrw, &ris->props)) {
+		ret = mpam_write_partsel_reg(msc, INTPARTID,
+					     MPAMCFG_INTPARTID_INTERNAL | partid);
+		if (ret)
+			return ret;
+
+		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
+		if (ret)
+			return ret;
+	}
+
+	return mpam_write_ris_config(ris, partid, cfg);
+}
+
 /* Call with msc cfg_lock held */
 static int mpam_restore_mbwu_state(void *_ris)
 {
@@ -2191,6 +2219,11 @@ static int mpam_touch_msc(struct mpam_msc *msc, int (*fn)(void *a), void *arg)
 	return smp_call_on_cpu(mpam_get_msc_preferred_cpu(msc), fn, arg, true);
 }
 
+static bool mpam_msc_is_online(struct mpam_msc *msc)
+{
+	return !msc->probed || atomic_read(&msc->online_refs) != 0;
+}
+
 struct mpam_write_config_arg {
 	struct mpam_msc_ris *ris;
 	struct mpam_component *comp;
@@ -3049,6 +3082,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 
 	policy->scope = scope;
 	policy->intpartid = intpartid;
+	INIT_LIST_HEAD(&policy->configs);
 
 	return policy;
 }
@@ -3064,7 +3098,7 @@ int mpam_free_policy(struct mpam_policy *policy)
 		return -EBUSY;
 
 	xa_erase(&scope->policies, policy->intpartid);
-	kfree(policy);
+	mpam_destroy_policy(policy);
 
 	return 0;
 }
@@ -3215,6 +3249,8 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	guard(mutex)(&scope->policy_lock);
 	if (scope->policy_mapping_failed)
 		return -EIO;
+	if (policy && list_empty(&policy->configs))
+		return -EINVAL;
 
 	old = xa_load(&scope->policy_bindings, reqpartid);
 	if (old == target)
@@ -3759,7 +3795,8 @@ void mpam_disable(struct work_struct *ignored)
 
 #define maybe_update_config(cfg, feature, newcfg, member, changes) do { \
 	if (mpam_has_feature(feature, newcfg) &&			\
-	    (newcfg)->member != (cfg)->member) {			\
+	    (!mpam_has_feature(feature, cfg) ||				\
+	     (newcfg)->member != (cfg)->member)) {			\
 		(cfg)->member = (newcfg)->member;			\
 		mpam_set_feature(feature, cfg);				\
 									\
@@ -3779,6 +3816,165 @@ static bool mpam_update_config(struct mpam_config *cfg,
 	return has_changes;
 }
 
+struct mpam_write_policy_config {
+	struct mpam_msc_ris	*ris;
+	struct mpam_config	*cfg;
+	u16			intpartid;
+};
+
+static int __mpam_write_policy_config(void *data)
+{
+	struct mpam_write_policy_config *write = data;
+	struct mpam_msc_ris *ris = write->ris;
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_intpart_sel(ris->ris_idx, write->intpartid, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_ris_config(ris, write->intpartid, write->cfg);
+}
+
+static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
+				    struct mpam_config *cfg)
+{
+	struct mpam_write_policy_config write = {
+		.cfg = cfg,
+		.intpartid = intpartid,
+	};
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (!mpam_msc_is_online(msc))
+			continue;
+
+		guard(mutex)(&msc->cfg_lock);
+		list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
+					 srcu_read_lock_held(&mpam_srcu)) {
+			write.ris = ris;
+			ret = mpam_touch_msc(msc, __mpam_write_policy_config,
+					     &write);
+			if (ret)
+				return ret;
+			ris->in_reset_state = false;
+		}
+	}
+
+	return 0;
+}
+
+static int mpam_init_policy_configs(struct mpam_policy *policy,
+				    struct mpam_component *target,
+				    const struct mpam_config *cfg,
+				    struct list_head *classes)
+{
+	struct mpam_policy_config *config;
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	LIST_HEAD(configs);
+	int ret = -ENOMEM;
+
+	list_for_each_entry_srcu(class, classes, classes_list,
+				 classes != &mpam_classes || srcu_read_lock_held(&mpam_srcu)) {
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 classes != &mpam_classes ||
+					 srcu_read_lock_held(&mpam_srcu)) {
+			if (comp->partid_scope != policy->scope)
+				continue;
+
+			config = kzalloc_obj(*config);
+			if (!config)
+				goto out;
+			config->comp = comp;
+			config->cfg = comp->cfg[0];
+			if (comp == target)
+				mpam_update_config(&config->cfg, cfg);
+			list_add_tail(&config->list, &configs);
+		}
+	}
+
+	/*
+	 * The entry cannot be bound yet. Initialize all its controls before
+	 * publishing the configuration, including controls sharing the same
+	 * mapping but omitted from this write.
+	 */
+	list_for_each_entry(config, &configs, list) {
+		ret = mpam_write_policy_config(config->comp, policy->intpartid,
+					       &config->cfg);
+		if (ret)
+			goto out;
+	}
+
+	list_splice_init(&configs, &policy->configs);
+	return 0;
+
+out:
+	mpam_free_policy_configs(&configs);
+	return ret;
+}
+
+static int mpam_configure_policy_scope(struct mpam_policy *policy,
+				       struct mpam_component *comp,
+				       const struct mpam_config *cfg,
+				       struct list_head *classes)
+{
+	struct mpam_component *scope = policy->scope;
+	struct mpam_policy_config *config;
+	struct mpam_config next;
+	int ret;
+
+	if (comp->partid_scope != scope)
+		return -EINVAL;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+	if (list_empty(&policy->configs))
+		return mpam_init_policy_configs(policy, comp, cfg, classes);
+
+	list_for_each_entry(config, &policy->configs, list) {
+		if (config->comp != comp)
+			continue;
+
+		next = config->cfg;
+		if (!mpam_update_config(&next, cfg))
+			return 0;
+
+		ret = mpam_write_policy_config(comp, policy->intpartid, &next);
+		if (ret) {
+			if (mpam_write_policy_config(comp, policy->intpartid,
+						     &config->cfg)) {
+				scope->policy_mapping_failed = true;
+				return -EIO;
+			}
+			return ret;
+		}
+
+		config->cfg = next;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
+			  const struct mpam_config *cfg)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_configure_policy_scope(policy, comp, cfg, &mpam_classes);
+}
+
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg)
 {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 523ed5a20..f25c5ec5d 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -376,6 +376,7 @@ struct mpam_config {
 
 struct mpam_policy {
 	struct mpam_component	*scope;
+	struct list_head	configs;
 	u16			intpartid;
 	unsigned int		nr_bindings;
 };
@@ -541,6 +542,8 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
+int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
+			  const struct mpam_config *cfg);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)

