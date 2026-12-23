Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997378;
	b=5Qt1JxyrI0IX5jkiK1BcIKiDn686oVDuZ2VDnP28aBJJlo2G+unB0qWP1nDkYOgxKuBt
	 jn4MG7v8KD/LYNbeLY2iIVxvgsHxg+OFpb9UtHQdaz1ZAyRBYHXIxGKk02kTnFE3vSxYI
	 5W8RtyjEv2yYaGHkXkAo3F/VUM3k03madAOTU8Ol6jw0B5XxSL2fMNjqfVSuJ61+KPE3x
	 wf7L0StDaIboBNiS/OMhj7aIaFwkVd2Cqijx+fm92cqrIk5ySCn43CKdB1yEbWI8oF38a
	 YZ0d+kfyw6l5wZ+jXmoyPb9q4FTXf8Ey6qfsIgNyTJ8vyt0j/rrkyfrvN9Qa43V3uGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
	b=mVV8kIL073jCLwaBbTy88tALa8FLipA5OseOcL/ZmSNdrl+fr4q4MQl6IwKVQW55JPxo
	 cYL30SxV8uDV3sKUpiwaI+ktLEfpIAS5kjsgrGxKdlbITiJjqaSK+J/CeW1JYW+4fSakw
	 +b1MdB/uIz7l07gUqMIc9JrkZ9Wl8lo5BhTu8ugQRiiBruWOYd+fsHYrgDgfrhRlxcknz
	 ae3FuCiArXF+nh0095NL2U3ccdGBgcMBeTGEHZBzdfn+LYC3BAobZ47aL7mAJJE7o8bn8
	 l2B97VCwDWnmWjR30mwOzv+yt4aCc3xiPR7amvqhZx8tOGzGouiAo2sSdxkEX/UCWGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W48Wu7bc;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF37D606A333
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF37D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W48Wu7bc
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7656669f6so8846055ad.3
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997377; x=1798602177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=W48Wu7bcaVtvZYCt99wSD6XLzSUtm7F+YFQFHCa7jm603LBlqq+5GFrCyeorpf0gr7
         GTRpWggcy68ghm5V9Rxgi/mWyHCIU0wugtQ01nT2KBW/JYw842sW8i8GuE0DvhKGeo1S
         MBKIz7gLiHn/sO6zNgrUdYqwDuVUZhcx3708PXUVq1akKnGr4+fQGseZAx7FsST6slAK
         qwY2uuBc9IXyZ8coINi8PGHzZ3ctEhKd/+LFuH2ga66TlIBBaoHwTa4hhHsf6smbbue4
         QuSWcO/hVXBNURqTeersj1HX3o7ek+MM31UvJlzOJj04NTQoMlbugAZI3eRlPRjOG7qa
         G+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997377; x=1798602177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=lppy4TzbyMA5WvodFxMcdp2K5kkl4S76EeaddipFwzv3GYzNOXOGUCQC0vGtkVvLKx
         fVpmFpHLtOsqqB+/7SrBqh9+beFlnb1ehsdpZk0w+18Bw/cA+mLloV3+SO28m/bRKvDC
         Q7gYTH3HXN1/kV9pJKGge5t9wFsPCALRVkH0zHD1gIu2G7eEBDzt99LCHEHhetRPeUMA
         7gZ6oGkJmNWwF/3edjkWBwy9/KTcSrKmGPF1K4setZhnbXRexFdq/sU0GW0W8RFvquzH
         t773fPvrSoVGE9HAN83bNa3nAi0BAjUpUnvLZ0Wend0SC7sK3OCnQvKmbZG2b52ZAk1K
         mL4w==
X-Forwarded-Encrypted: i=1; AL+hErGpr4SgIiAy9JfqqmnIlFaAMC0phLKJV3XlEAYnfk956IiN6/w07KXYUu/gsXlRLCfySzq45KewqbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo+c6jKTFI1j8KNy+PdbvxB+n4J/bNw2S/eSfDuqdWu/ImW7ae
	IuEJO3oXWxIc0pBQpA4Jv1TbcP2cXQNX97RoGprBn33NKKKoVpcMxcScav2EuVlIJe4=
X-Gm-Gg: AZFdTZelywbsWPUvebwTAVRQgHTUM89vLp4lzKu4CCbytiAwDxk6K/77p4ajyo3b6Z2
	qu9fz1yGzlPkiE9qdwfKj7qXsswVg3lKnhaxBih5ZrGhaNlV7Hq9Kztho8sOezxadIoLs0JHsL9
	io2wJWcEnib6Q3/lz2r7yVQKv3o29kGZG0BY0MlFsaAFEzsdHOikmCfUPmosM6ATySxDBRyK7wb
	pencLO8YyrOwiMboFQHsvCZ0r1XaaobkFtyOiGl+P+yGzIt7Rv6tVJdRQoey+f/tEcYi6VKU6vR
	q/C+JPIwsA1Y+xxNFBh7b5+yVil/Bkj0eQEeV/faOLQfHMYJJcQrQBSSlGMMch9oZTEA9NcDOJc
	AYO4/72hv8k+aTxVCQ6CohlD6Gf2u9xvX5z1b7jUi2AbNN0/kq9JUD3ZXE117MTPU+ZrraFaiFu
	mblu+lwu3yR6z8tM+KkOKFQPnNSsQKlR0pBFv8d31bv5EJMZGEeho5BoHfEwepyG5s1h9DuHtDz
	4F06GdGegsHo9uRK1jIuRLeD20273gfG79KDQGs39xvPXPTmPxFzw7j+dBKqkSD1fjfWP4qES4z
	4KOlTky1dpNKxR3CDEMz+OYGSzH7wNA+kCAt/JCohtes8YqGvVTsWFuwmuD61aAdUxDHxTuZUia
	Itr89D2o+QAhD+A==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr30474765ad.23.1797997376987;
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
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
Subject: [RFC PATCH v2 21/25] arm_mpam: Wire up named resctrl allocation policies
Date: Wed, 23 Dec 2026 11:39:16 +0800
Message-Id: <20261223033920.69380-22-cuiyunhui@bytedance.com>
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

Policy groups can share an internal entry while monitoring still uses
request PARTIDs. Connect named resctrl policies to MPAM and make the
full request range on a policy mount available for monitoring.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_resctrl.c | 274 ++++++++++++++++++++++++++++++++-
 1 file changed, 273 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 1e79b03e3..998120940 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -291,7 +291,7 @@ u32 resctrl_arch_get_num_closid(struct rdt_resource *ignored)
 
 u32 resctrl_arch_system_num_rmid_idx(void)
 {
-	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
+	return (mpam_pmg_max + 1) * (mpam_policy_partid_max + 1);
 }
 
 u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
@@ -1919,6 +1919,276 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 	}
 }
 
+static bool mpam_policy_scope_usable(struct mpam_component *comp)
+{
+	return comp->partid_scope && comp->partid_scope->scope_nr_intpartids > 1;
+}
+
+static bool mpam_resctrl_policy_supports_domain(struct rdt_resource *r,
+						struct rdt_ctrl_domain *d)
+{
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+
+	return mpam_policy_scope_usable(dom->ctrl_comp);
+}
+
+static int mpam_resctrl_policy_scopes(struct mpam_policy_selection **scopes)
+{
+	struct mpam_policy_selection *list;
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	unsigned int count = 0, i = 0;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				count++;
+
+	if (!count)
+		return -EOPNOTSUPP;
+	list = kcalloc(count, sizeof(*list), GFP_KERNEL);
+	if (!list)
+		return -ENOMEM;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				list[i++].comp = comp;
+	*scopes = list;
+	return count;
+}
+
+static struct mpam_component *mpam_resctrl_policy_component(struct rdt_resource *r,
+							    u32 domain_id)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_component *comp;
+	struct rdt_domain_hdr *hdr;
+
+	hdr = resctrl_find_domain(&r->ctrl_domains, domain_id, NULL);
+	if (hdr)
+		return container_of(hdr, struct mpam_resctrl_dom,
+				    resctrl_ctrl_dom.hdr)->ctrl_comp;
+
+	/*
+	 * Memory-controller MBA is exposed only when its domain spans all
+	 * CPUs, so it stays in ctrl_domains during CPU hotplug. Cache
+	 * domains use the component ID and can be resolved after removal
+	 * from ctrl_domains.
+	 */
+	if (res->class->type != MPAM_CLASS_CACHE)
+		return NULL;
+
+	list_for_each_entry_srcu(comp, &res->class->components, class_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		if (comp->comp_id == domain_id)
+			return comp;
+	return NULL;
+}
+
+static int mpam_resctrl_policy_prepare(const struct resctrl_policy_update *update,
+				       const struct mpam_policy_selection *scopes,
+				       unsigned int count,
+				       struct mpam_policy_selection *selection)
+{
+	struct mpam_policy_control *controls __free(kfree) = NULL;
+	unsigned int i;
+	int ret;
+
+	if (!update->closid || update->closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	if (update->num_controls) {
+		controls = kcalloc(update->num_controls, sizeof(*controls), GFP_KERNEL);
+		if (!controls)
+			return -ENOMEM;
+	}
+
+	for (i = 0; i < update->num_controls; i++) {
+		const struct resctrl_policy_control *control = &update->controls[i];
+		struct mpam_component *comp;
+
+		comp = mpam_resctrl_policy_component(control->res, control->domain_id);
+		if (!comp || !mpam_policy_scope_usable(comp))
+			return -EOPNOTSUPP;
+		controls[i].comp = comp;
+		ret = mpam_control_config(control->res, control->value, &controls[i].cfg);
+		if (ret)
+			return ret;
+	}
+
+	for (i = 0; i < count; i++) {
+		struct mpam_policy *entry;
+
+		entry = mpam_get_shared_policy(scopes[i].comp, controls,
+					       update->num_controls);
+		if (IS_ERR(entry))
+			return PTR_ERR(entry);
+		selection[i].comp = scopes[i].comp;
+		selection[i].policy = entry;
+	}
+
+	return 0;
+}
+
+static int mpam_resctrl_policy_apply(const struct resctrl_policy_update *updates,
+				     unsigned int groups)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy_selection *selection __free(kfree) = NULL;
+	struct mpam_policy_binding *bindings __free(kfree) = NULL;
+	unsigned int i;
+	int count, ret;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	bindings = kcalloc(groups, sizeof(*bindings), GFP_KERNEL);
+	selection = kcalloc(array_size(groups, count), sizeof(*selection), GFP_KERNEL);
+	if (!bindings || !selection)
+		return -ENOMEM;
+
+	ret = 0;
+	for (i = 0; i < groups; i++) {
+		struct mpam_policy_selection *group = &selection[(size_t)i * count];
+
+		ret = mpam_resctrl_policy_prepare(&updates[i], scopes, count, group);
+		if (ret)
+			break;
+
+		bindings[i].reqpartid = updates[i].closid;
+		bindings[i].selection = group;
+		bindings[i].count = count;
+	}
+	if (!ret)
+		ret = mpam_change_policy_batch(bindings, groups);
+	for (i = 0; i < count; i++)
+		mpam_free_unused_policies(scopes[i].comp);
+	return ret;
+}
+
+static int mpam_resctrl_policy_init(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_config cfg = {};
+	int i, count, ret;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	if (private) {
+		for (i = 0; i < count; i++) {
+			struct mpam_policy *policy = mpam_alloc_policy(scopes[i].comp);
+
+			if (IS_ERR(policy)) {
+				ret = PTR_ERR(policy);
+				goto free_private;
+			}
+			scopes[i].policy = policy;
+			ret = mpam_configure_policy(policy, scopes[i].comp, &cfg);
+			if (ret)
+				goto free_private;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, false);
+	if (!ret)
+		return 0;
+free_private:
+	for (i = 0; i < count; i++)
+		if (scopes[i].policy)
+			mpam_free_policy(scopes[i].policy);
+	return ret;
+}
+
+static int mpam_resctrl_policy_retire(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy **entries __free(kfree) = NULL;
+	int count, i, ret, err = 0;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+	if (private) {
+		entries = kcalloc(count, sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+		for (i = 0; i < count; i++) {
+			ret = mpam_lookup_policy(scopes[i].comp, closid, &entries[i]);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, true);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < count; i++) {
+		if (!private) {
+			mpam_free_unused_policies(scopes[i].comp);
+		} else if (entries[i]) {
+			ret = mpam_free_policy(entries[i]);
+			if (ret && !err)
+				err = ret;
+		}
+	}
+	return err;
+}
+
+static u32 mpam_resctrl_policy_num_closid(void)
+{
+	return mpam_policy_partid_max + 1;
+}
+
+static int mpam_policy_enter(void)
+{
+	struct rdt_resource *l3 = &mpam_resctrl_controls[RDT_RESOURCE_L3].resctrl_res;
+	u32 num_closid = 1;
+
+	if (resctrl_arch_alloc_capable())
+		num_closid = mpam_policy_partid_max + 1;
+
+	l3->mon.num_rmid = (mpam_pmg_max + 1) * num_closid;
+	return 0;
+}
+
+static int mpam_policy_leave(void)
+{
+	mpam_resctrl_set_num_rmid();
+	return 0;
+}
+
+static const struct resctrl_policy_ops mpam_policy_ops = {
+	.supports_domain	= mpam_resctrl_policy_supports_domain,
+	.enter			= mpam_policy_enter,
+	.leave			= mpam_policy_leave,
+	.num_closid		= mpam_resctrl_policy_num_closid,
+	.init			= mpam_resctrl_policy_init,
+	.apply			= mpam_resctrl_policy_apply,
+	.retire			= mpam_resctrl_policy_retire,
+	.disable		= mpam_policy_disable,
+	.get_config		= mpam_get_config,
+};
+
 int mpam_resctrl_setup(void)
 {
 	int err = 0;
@@ -1950,6 +2220,8 @@ int mpam_resctrl_setup(void)
 			pr_debug("Failed to initialise rid %u\n", rid);
 			goto internal_error;
 		}
+		if (res->resctrl_res.alloc_capable)
+			res->resctrl_res.policy_ops = &mpam_policy_ops;
 	}
 
 	/* Find some classes to use for monitors */
-- 
2.39.2 (Apple Git-143)

