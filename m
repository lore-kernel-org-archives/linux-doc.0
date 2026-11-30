Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005824;
	b=hnSUHOhgVe0zpjp8kGzYUiLIPa9v9i5bVxV4u3Q0Qa0YvE8DZOswU31OHdRqMz6vYLdq
	 wLbLXjEkDi2YaPwdhAioci2LJ9eVgIxHTR2uPMGdAb1tc81in4nQZZsAePSIg1OUGMnQQ
	 UNIPEV4kpS5EpgDRD+ch2EM619BJEKhDv6rkc73dRnGAbmFx1VWNOIkQ2GLCeEwdOgzPX
	 wn8FXuSdFgLmUS6YGx1Sg6WCL70HRqX8KSYXv3f751+RP4zMmOI3xSc/opEx6CzCmO81B
	 p8ZON7w5F3+WuhB4TPLd+ORnFZthwmmU5NEGhBJsqDj8kz+WUw1Xwm15Dzb8PjmIyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
	b=vNRpTVkPwMGbsFzH08dEFgFkKWqUWAXqj6tk2w5JQZfcjng4qg18JYTyBcdWwJbeethD
	 RqgOp7wW+FquYpeta+dT90um56rtMSIoDB3Zd6s0q7GE+vfmN80Nx2fRZRGTmuayblX4e
	 LpJDPtJ1J9krTYws3hGalmQIJu7+OuB+plvYeNbEC+nFyTDpmFXW0ZTfMmYWZGilO/pzq
	 t6IYChpRdV6BcH/+x+NYsLEpZyEJwD0cb/wMj/MXrrwRlycqPY4I25teIssBomXeGltJC
	 QPDbydupg0nsFVuyPmVGCm317ST7VFqirHjcUdbKy8Jr+otVEMVs9B5O0NDyNHbIdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ma9VNyyT;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5831E606A31D
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5831E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ma9VNyyT
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f05bc71e01so40846245ad.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005823; x=1796610623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=Ma9VNyyTPDYmNKwWjOV79b20TKdX2FlvVcwUSx6gWZC2SP/sXCl/3icHEuZLAZ642N
         +pVbVit7APda77TyPoRx8AtzawEOM2/fpA4NuQmZwHUJPIM1K0Kwbx1D39+H14lsYqpx
         TkZvBKJCQCNVqHpKShtQKaO82ikAFuoECyZGsodhfFD9BrKmGFNaClNCXAVSPdkjzVSj
         V5cD95kI/mM1gsbzTLNsMRgQ2GtFsC5S1SkFBGaM8ooRLO0AS9A6OpI2aI6ApbX1xOQb
         dT5SmbGZYxHlOYb4IH6jebKX4uOQOUU75zRBTXw8upIEt6lAhRNAPGnxD9WcX35xJ1Fy
         wFjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005823; x=1796610623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=a3SvS4zh5jmOJonO3EqqECIqW5d/Ir85jniqaFcQ3pau/XZLqOvFll2+/4xGVGABG+
         ld0bommc3WHc+xn4CDbiTr/92vPiK8Zx8vRA1lYmp2cCxLWvAj4L7AeetRf+X7tMDpDH
         l8uhUSdYjhmqmpBszh36XSM6a6ydFD5jDXgG/NkwHuCFf6gVTcvdp0ksr0FAYUnDuDSD
         xXSW8wAeqFF8gpBS9c3thpEEGlaw8usTcaaAloOzOc5njNpa5O71kRv6ANq7BGCKGbou
         9hNpEyNv64v5a2H0h2pt68g2DD8Ec+43I05jhFLd/InzYy69XaJfMMkBuxxjbZYwffxj
         N0GQ==
X-Forwarded-Encrypted: i=1; AL+hErFLSiOJUEvsOTBXWMbNX6BkOJmdrP8xmo30644Xne6NYABxS3gm4E2rYC1CjFA/MCcfNnVTT/ycljs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jsPlqPK/u+dG15awQlt30Ip88i2Iljh93RrvJqB/GWArmbuh/
	AOMwctv9W13F5IWzNVv0tzzb6KERADJnoKSprVomUz6owSeDN6UxvWEfDK/gTNG3Hw0=
X-Gm-Gg: AZFdTZcPDUnwWXUJdzc3xi0lLQYHpfyPaBFfrRORo+/ZDDAR9f4JSzqJVHv9N64xEGL
	ZB72K2Cpb9Ykw3FGURQTkHyIeQMBty4itaFQrrgmsJv9JGias+2I1Bo4el3Ozf/+nsjI2LWiq9e
	R6phZh4ax96qt79GF/oi7dkXT/LZHIlM7R26wuQDylTUDi6Rsr8kbJGbJQ2m7fyoA4YLR7RGMEp
	iRc99vBmJQI2/4hJQ3zibjgYgS2GLxuPILhXr08CypBuhIslxQkOo1m5Nwb91xFEeN/0KgmTe43
	l8o3mXKyOeFNp5KPA+AIA+LEBmx5fHwFNOLc2g3FTc7xDk7mCHg0YTsrNhEu3iVPhAJu5p5MrW1
	BMJwAKxINlUrnDDq3zub3Eyh+4bDSOgI08kMJNCk0ExFdFAjt0wKJOGBEd2THALQqdeey2qEgWw
	mtdRAMwLrFNOUU8zdORxqhKc69Ipu2dZRycBTtwDrwzgoszJtvNKOl3g2KrCqdM+hPvSbaGO0u/
	MoNgwWU28Z6NsCknOg504tM1YogrVmgCBfrzTMqtagxDLDySKPjv4ogcKtRU//VzsAZjHSYGwGj
	B6T2PoII1qbq6/l08kr3TGRYPbZ4jxYSkG4i0ij8siyFMsrNuDNtHH4ENx/7vGaEkoBJ
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr33004433a91.48.1796005822396;
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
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
Subject: [RFC PATCH 02/13] resctrl: Add prepare, commit and abort hooks for control updates
Date: Mon, 30 Nov 2026 10:29:18 +0800
Message-Id: <20261130022929.71748-3-cuiyunhui@bytedance.com>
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

A schemata write may update several controllers, and allocating entries
while each controller is programmed can leave a partial update if a
later allocation fails. Add prepare, commit and abort hooks so mapping
backends can reserve all required entries before programming policies,
publish mappings after the updates succeed, and discard reservations on
failure. Identity backends use no-op hooks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 14 +++++++++++++
 drivers/resctrl/mpam_resctrl.c            | 14 +++++++++++++
 fs/resctrl/ctrlmondata.c                  | 24 +++++++++++++++++++++--
 include/linux/resctrl.h                   |  7 +++++++
 4 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 1c2b20f623a37..f6ecbf10ca700 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -104,6 +104,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 2cb098eaf22a1..9d34b1c214d32 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1548,6 +1548,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index eb3248350254b..4e95f5ded87cb 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -349,6 +349,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			goto out_clear_staged;
 	}
 
+	ret = resctrl_arch_prepare_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to prepare control update: %d\n", ret);
+		goto out_clear_staged;
+	}
+
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		r = s->res;
 
@@ -360,8 +366,17 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			continue;
 
 		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
-		if (ret)
-			goto out_clear_staged;
+		if (ret) {
+			rdt_last_cmd_printf("Failed to update resource %s: %d\n",
+					    r->name, ret);
+			goto out_abort_update;
+		}
+	}
+
+	ret = resctrl_arch_commit_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to commit control update: %d\n", ret);
+		goto out_abort_update;
 	}
 
 	if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
@@ -374,6 +389,11 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		ret = rdtgroup_pseudo_lock_create(rdtgrp);
 	}
 
+	goto out_clear_staged;
+
+out_abort_update:
+	resctrl_arch_abort_ctrl_update(rdtgrp->closid);
+
 out_clear_staged:
 	rdt_staged_configs_clear();
 out_unlock:
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index a5e3e4b3fd836..db6558a8f47eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -417,6 +417,13 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
 
 int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
+/* Failed prepare unwinds its reservations; later failures call abort. */
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id);
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)

