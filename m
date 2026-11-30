Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005832;
	b=dn6NhXc4nbfLcPxcyUD6Emb2a9zE+HJv/gx4JQM2F3l885qCWxs52WTgVyIOdIeYkHbr
	 IqQh0cCFpcuXej9Z7nfXyf3BDPkeiM1KJNlg5PvSY20n3UJjdGhqJXbJp9oWdSYFjPmFD
	 pOUIhjYqCaFNNLu4/nHxJyVEq6MB1Qvzt9biF6JThb4TPQsJYU8t4PjxTQqzZkAD5axJ3
	 3Oana3t/OgMbFr+Ov2wXf9Xj+exydAvirXq3Gm1RbY/ZlRa73ohdy59Vbtp7ubkldMNp7
	 kchSTfOgIrOg4kWPhygyLfDKSpCM1DbE2VHcLtOSILAc5ycJc2/58kiyJqIK039FspA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
	b=AIyNxh9oAjim00yXTy5otIiaBeCciQ40XoPirN+GRnWHpOIbiD34ovrIUvu+VPIv56yD
	 lGZbhscY6PaFPQphz0KMELUkasqusuXM9YZkRXSRzQRDsnYFT2ZvQPufdnsDEmJvpV6FH
	 7SFKEM4uZ5Igw7uyYDCOXTHluKScGZvJUPaHAMHcBa/HI2o/DaveclPL6Q/T//lPOF0qG
	 T6n+iqyA73VtZUtSTkh58wUxMo5Z+Hw8/0g231iuKjKg7+QX62w5PgaEELE38w/N6lz5A
	 /aa2+kZFZ5WiEYguw0DbuLLHoc4WdRQvhvNquqqBdVtFAGKwO+bMVilEWexWRoW4SQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MD7CptDG;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72115606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72115606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MD7CptDG
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso5562140a12.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005832; x=1796610632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=MD7CptDGyByR6VCD29kmDKRyCCQzlJ9lXZsh2GbHw1BofOdbvArB5CP9vsgM03BuSY
         COot6Oyzah1i81ImBEjxdvIy0HFTnzvKaE9beNMRgyZi4tUDk081HUleT9gzBAnPrs2y
         PPnZT2KsfFGGBVpiX8qCh3vNowwFeIInAsrrJbdK/FjFQqc/eWhRB51o5+XewaeIt5Dd
         Ar8rFSdL2pqfek7VHjALrthtAXMk7AqdXm/LUb4vtGbtf2RWmZxhX2s+PMsYNB0xJQSY
         f4g2S8x7y84qNtmyZHTfPOYEOPmG3P0KCccmFkbeSfBeRvIiQbCjnrwlz+VqyjIcjTXu
         MKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005832; x=1796610632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=BC9Z85UdT8IA5BGah7WkQjlvvQFOK2OiwfmaByD9RMclPt5y9frcYxdbCiJjjX535n
         qr4ZtQRYiePiv47wsR5AbNyqaiU68xlz6TVCHyQ5JfMaMRacro+6vnKvkz3oDUidgij5
         aI1G8U2qz9OHKM4K2y+2f5T0Sh3KBPr/EThjgT2lxj0yVelnj9ZlSyvCvbDxuMPcftNG
         b87bmS69xu4KsJE1URV37mlSZF7tAIv9tkkh0WW7BBmNNEog5Ltes1n+OGvsU1cd2BgA
         vHsiEXNylp7KwxD/lUgGZisN4pz/RRDFoIlceOsrfD2CKdy8HlBXtJ5SoWUhgtFmS7WQ
         iItg==
X-Forwarded-Encrypted: i=1; AL+hErHFBO2yisWB8WMHM6jcVRhh2hF6DqUB8UKozR2jODB4/xxA2SKh+iBCptKNjnBGhUy8mligeTrnJBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rvt5KVLkaFMaDmihWmm6aVEfWlk1i+2fg1YZxNvduwJRLGD22
	hq/JjSY78vI8dlXXcn0SV1VDcIhAr9pQDtznmDgJrisqe73S+Bf3v3uq2A5ISlY6lrM=
X-Gm-Gg: AZFdTZd+1DeqoziCPVOgmLnat09s9GSBMgdY67PXABONhA1LyDhUYtPn1ujZISWQ1km
	TsvfBNnUbrY3g+JPg1+XeOzo4SaoVMmQrxHkZ9mYMtCdBsKXpKyMXXPQ8+Nc9uNoSAtj5eqbyzp
	AGAMCQ7DMfB7x+7kBu86iiBifg2DUeNw/OwSmyJ9IZMXenoDBYKXor+PxJjO7YtEzMgukxgPd+o
	UWUltHdSMGTLJ6CUcIioqUo5WSiQ2pxQZCRgYrXwdWAnTvra1QJwkr0jkQ9Q4mQGr/zndiH9+Gu
	X5DX0YXT2svqn8mYknkBjqm55Px2nWqhLMbrwsoSGlF7bILX7Qm2UPOUvVpXrzK5g8sg2XUxhrx
	uPnHvW4/5hH+2CmrvaVqx8igDW8Bm45DkJLRdVObJzOMDc6xIi5Hds4m8EwxbFSJx41QU8C8QEV
	l6k9N4rI0OtLz/LRbzvlZSxwImGltIt/qThoLwVALwt90YWpIC4MDj9TRXkJv6Bn5/WNXz5bElS
	A5ZmosfrfbG22Ob8gXLsWCk66pZWthhZeQcHDPNTwefqJWLJbO/GQgsWd2cjsfk3/7cnMRR+UAN
	UA7lDyK24U0CPUHnsiivCPUKaAc+z95t8Ba6bBLC+K9N8SnVn4JJkM3jJkp60TNA1eA2
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34025499a91.11.1796005831567;
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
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
Subject: [RFC PATCH 03/13] resctrl: Add a release hook before logical control ID reuse
Date: Mon, 30 Nov 2026 10:29:19 +0800
Message-Id: <20261130022929.71748-4-cuiyunhui@bytedance.com>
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

A logical control ID may be reused after its group is removed, but any
remaining controller mapping would make the new group select the old
policy. Add a release hook after tasks and CPUs leave the group and
before the logical ID is freed. If release fails, keep the group and ID
for retry; apply the same rule to failed group creation by quarantining
an ID whose entries cannot be released.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c |  5 +++++
 drivers/resctrl/mpam_resctrl.c            |  5 +++++
 fs/resctrl/rdtgroup.c                     | 16 ++++++++++++++--
 include/linux/resctrl.h                   |  3 +++
 4 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index f6ecbf10ca700..4635069df6174 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -118,6 +118,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 9d34b1c214d32..72b4f2b2e4b6e 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1562,6 +1562,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index caa9fe68308e5..30dfdc1edbf00 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4125,7 +4125,11 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 out_rmid_free:
 	mkdir_rdt_prepare_rmid_free(rdtgrp);
 out_closid_free:
-	closid_free(closid);
+	if (resctrl_arch_release_ctrl_entries(closid))
+		rdt_last_cmd_printf("Control ID %u quarantined after failed creation\n",
+				    closid);
+	else
+		closid_free(closid);
 out_common_fail:
 	mkdir_rdt_prepare_clean(rdtgrp);
 out_unlock:
@@ -4209,7 +4213,7 @@ static int rdtgroup_ctrl_remove(struct rdtgroup *rdtgrp)
 static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 {
 	u32 closid, rmid;
-	int cpu;
+	int cpu, ret;
 
 	/* Give any tasks back to the default group */
 	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);
@@ -4231,6 +4235,14 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	cpumask_or(tmpmask, tmpmask, &rdtgrp->cpu_mask);
 	update_closid_rmid(tmpmask, NULL);
 
+	ret = resctrl_arch_release_ctrl_entries(rdtgrp->closid);
+	cpumask_clear(&rdtgrp->cpu_mask);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to release control ID %u: %d\n",
+				    rdtgrp->closid, ret);
+		return ret;
+	}
+
 	rdtgroup_unassign_cntrs(rdtgrp);
 
 	free_rmid(rdtgrp->closid, rdtgrp->mon.rmid);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index db6558a8f47eb..495acf2f83ce6 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -424,6 +424,9 @@ int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
 
 void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
 
+/* Retire entries before ID reuse; partial cleanup must be retryable. */
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)

