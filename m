Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005886;
	b=ROoQWKr/FqAMNLk9gLb1IOfax78pCfIOvbx13dFpIOdvuf+IzO802OsLGHTf+BKxYwyQ
	 n931Ih/ZdXtT3leEWET+C2kVRUL0zybjjQY+X3g/wl+utilK6g+SqHXHO3Uu3S4gJvl2/
	 KHP6EofUsO9aVllyFoNP1vPtjPCY0hzQHVSuAh+gN054py9Jw9YR67f7SmrweMrijJnwI
	 XcrxC5IxBx9eD3JprSAO0lr/EGXLeldS1GoHtOH7MnUuqWMZGSyxssNytSQoQfvpCDtK9
	 HdXOc2bIGxhCg03JKvUtBe1nMIUJjDpzRzO4ZQCr55ja0i5QHLb3KxMQ89rie8knoxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
	b=fWf2DzxaJ+F7DIckU6iSaljZaK27hdEL1M7fqbst7UkJZ2gr3dy+TOZ/SGlOIpvR6aDA
	 b7O5sPLzeTUrZ4NmGY2Olu9BsRrtjPgSL0lRaK/Odw1qDiAEH9Fp3Va5qoUovaRe6MdCh
	 mQ8h5Q9EXPpnwl+WWgNmFvGrvuWvWc4Nj2JZAGUjO7RXiux9Wb/RtBE/HBQ2TJ3BlgE3X
	 RW3KZJNgFYiRB74zGzy90J+loH27KKWmTl/CPCbFyJ5iuXxiLJiZBM3D1PRQUk7IJXmS/
	 UQDRu/BQhKOGRF04FOQdHNXC2R9V5c/j5bKmLY8ai5Ap+72zqoHGqlAiyg45CJmsS7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VdJg36Ql;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C42606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 02:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C42606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VdJg36Ql
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cded697ba49so911167a12.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 18:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005886; x=1796610686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=VdJg36QlMNXVS6CanSGwdiXIavc1gTv/sKUEPIqpWNulvL4EYwO8pqkLyI5Y9k34ca
         6qBoovbjTpxo/EJ2Lbri3gAiFjIl6LYY+oCRbD/C7h+rEYmW0i3hQP3iDmQKpHcpkbfD
         qpKBg3s36GSmJOXcKlLo1rewHQOnNVDAkbx/5Xxcoh74hf1cEZ8pUykLfVtxwyFj2eGZ
         iLvtpEN6Ic+7+E6q6gjQVgGjAdNc9yzp64K8DZIcutEl6E0da42wEW3RfslEQU3gwVM2
         7aOPU8k2rRmzEBsPOGFWZA/YUtmT3u/IrKDNqgWGHasldb8LeVIFK5nEeYzrgVnHlpOp
         IWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005886; x=1796610686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=rjuqE7ovb4piUgJrFln1sfYSbgr7VYKgjSz2le2kAf2DGwtnodJwqRI7bAALXVxpNV
         Zy76qufOlPD7F8VdM3gf3QhqTXLaRwT8k2hhopjyGaA8hlbryy1egYsnqOlc5wLRba3m
         sF8tkaTj6g5OEIOon/mwnO16zty32pCuixFMdjMt1tfQxAkEpibUV0BJNifwAdhzPRFf
         eQ4dNuDUYAOj1+zy9JbrxWtmerv5uBT1DYpSw7UR+tDs6K7Pnfi19taA4ImirOLxgRBP
         czBwbAE0ThqA3C6dzP0RDZiy4YgqFki39nVnzfUtdjlNI6Bfw7I/nMCMmh2Z/Y7HauK3
         Ncjg==
X-Forwarded-Encrypted: i=1; AL+hErH1Eie91AaUUCwwVIsqwlyjCSEI8gr8jg5UMwQ/PExRuSd7k3beUOvO3PEaqLeK5/oGjN+bRy/n9Vg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B1z/MJuqXedRVMhtqCIPx/GIdC/mKK59HBKi5quLOamz16SLb
	2O86XGZZ1QcPzQr/AhmLjZ3ELySnBLQad5MfHGZwkUTXw+2al89YV6UYbg43YoCeICY=
X-Gm-Gg: AZFdTZd09ZS54n4RcGpiIuzjRoRohjL+UgI6YIe7HOWVT28E3PjJSdfyiDyXSH+iaoj
	Ckkdb+n7ivLBpAQjTcM2Xi1WJWnC9wPZJXPKrfkIiuOw5gWeUzNikL7XFCwAbxQ5zDRdgnOox/p
	e+tWdMoFF31ExieogYlQDAGKPvUDtRdvjsqyikog9VFqgtTDxj8XCtj/px+p9WIVLOBlXSFR6vX
	ZtYhR+RT/n2Jzh9pWPqsJSW6tI5fLmmewOG9EhnN7uGNlIhxlDHwyErNDbQkBTWEP/HYHCtmxVq
	O0o+L1/2Vgj65EleCCGGsBXBijXz9A8kNxHXw2sbXbR9xYp0d1Gp3RpqHF5BLHGhcCIE9FbliHt
	dErY1sucQVk08LD+mm/e5ByYNRRDF52RgHwe8FV2c2HmYCyLUWtc9cwKn6jC52TkPpb0gA4zqia
	i62XHcC1zSWWbcbCRJPcVqmrCKUJaiF0Ru9G92LK/NSr0klCLWVALrlscStTT85JUKL6nuFKHEG
	FsVmQ9G9KUfp390Q4jarKuriU/dime3zTazhr9UV2+A69c3h09WklnlH5HtRKDZjIIKPmw7u/lI
	GByXDobivow7dMY3AvbAYcgiNHw3HemQEb4210NDPb8fghfLMmanLjYhjWojWtLBI9vuGzZ+dPN
	jKM5Ifu0g+3wSVQ==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31686562a91.32.1796005885831;
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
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
Subject: [RFC PATCH 09/13] arm_mpam: Separate request and internal PARTID limits
Date: Mon, 30 Nov 2026 10:29:25 +0800
Message-Id: <20261130022929.71748-10-cuiyunhui@bytedance.com>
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

PARTID narrowing allows an MSC to accept more request PARTIDs than it
has internal configuration entries. Treat the request and internal
PARTID limits separately: use the full request PARTID range for
components using narrowing, while direct-index components remain limited
by their internal entry count because the request PARTID directly
selects the configuration entry.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 46 ++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index d0b8f4c3f0c2c..4925b61be162c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1149,8 +1149,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 					  nrwidr) + 1;
 		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min_t(u32, msc->partid_max,
-					msc->nr_intpartids - 1);
 	}
 
 	return 0;
@@ -2952,6 +2950,24 @@ static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
 	return found;
 }
 
+static u16 mpam_component_safe_partid_max(struct mpam_component *comp,
+					  u16 partid_max)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (comp->uses_partid_narrowing)
+		return partid_max;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (msc->nr_intpartids)
+			partid_max = min_t(u32, partid_max, msc->nr_intpartids - 1);
+	}
+
+	return partid_max;
+}
+
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 {
 	return comp->uses_partid_narrowing;
@@ -3300,9 +3316,12 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 {
 	struct mpam_component *comp;
 	struct mpam_class *class;
+	u16 partid_max;
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	guard(spinlock)(&partid_max_lock);
+	partid_max = mpam_partid_max;
 	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
@@ -3334,6 +3353,16 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 		list_for_each_entry(comp, &class->components, class_list)
 			partid_narrowing_enabled |= comp->uses_partid_narrowing;
 	}
+
+	list_for_each_entry(class, classes, classes_list) {
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_max = mpam_component_safe_partid_max(comp,
+								    partid_max);
+	}
+
+	mpam_partid_max = partid_max;
 }
 
 static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
@@ -3783,14 +3812,6 @@ static void mpam_enable_once(void)
 {
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3802,6 +3823,11 @@ static void mpam_enable_once(void)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_enable_set_partid_narrowing(&mpam_classes);
 
+		/* All request and internal PARTID limits are now known. */
+		spin_lock(&partid_max_lock);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
-- 
2.39.2 (Apple Git-143)

