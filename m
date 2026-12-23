Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997205;
	b=XdqV1fPhXmHIxJ3SVIdXrnxVPPJ10FQUK2XQ3X9H6wutxQOpx8Nu9efVHSezDG1rAeS2
	 wFsUPGczwK+LBF7UBhVJaylwpw1siFJq4V98NwSGcLLVSYcavFL0wXdQvCLirP0mLBoOZ
	 VFNqTdFVEcS6Rp/xir2cOoNwzOjCkglzQNOqQyRIO6+OH5lmWAoGKrAswECJER1Quy8Od
	 qNOxAG47w4QMQomV96fVIJDPTu4+Nh1YKbj1o9yzBqgpgizlHdI4gdhcTyZM/Pma6hOvh
	 gjTYvAujMywgR5QA7RIWORssv4RNzfGUOIf167QzLt/lrKBZXbsz0EknbLxBQJGTqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
	b=FbcMEMGt/3vVeNPpUB0W0ja4AnI7GInw1AhXLsCq1VKN2vHRYHpPN0BXddND/LJ53KEJ
	 7afO9k13uOIaQS4lq6r5+U3NibShyGf9mUr3GakYCvOl9PdilhmJ3/5ALrAb+83mMpmU2
	 QA+PrFndq5O3DKoO47RPWh1yJXPRbSkUz7u1/cTI4KShSYWJ/mxOWJOYOOI24J53ehFDj
	 TVw6mdycSYw9ywtjaHPszIcI9SF1E9rblBkI2BI5Xo+ckCPxxhfQVo9zMMZNTj26D7guz
	 HaJkPytgj2Jrfmh7Brjc+xj7bYkB5i0oZuJlIN9U3Hzyzz91JUT9enLT2TeEn5Tvgzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="jHa95/YU";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE830606A334
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE830606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jHa95/YU
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so984206b3a.3
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997204; x=1798602004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=jHa95/YUtyE439SImDXhVc/gAzZcpWf23RfRaj93iBoNdtZNSjPRn7PGa6vbr7/Pwy
         yLpifcCsbmBjf31238B8WF4aAhM2N6/V0sQrfRIm9/NZXXLZD+dpKA3Xw1x+NXM/3t2o
         vsYeF+y+7WFI+OVmG9ZxQcGMCIjrvGkBRi4rZednQGqdIYdQj2BRd6WMVMHK1vlniX/L
         Soq6n6wiS3eXemzReabBJY93/+QU6xe10Wh6mlIhnhRHSIjpHTeOzveZYqEgMpoNxuq7
         rylMSMp4TkcEIrEdd3Uq1uagbcbt+WP/PKMFJyjDds65VI8Upuk6Rc4HxJoSVhYAidvg
         j1vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997204; x=1798602004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=jkoc9HDCOzOKk8JHqLd8S69jw/5uU48lBAfHJULgZdm5Cz4xRUSGn22/90TTsxSUDt
         YNPPBWr0P3YmkFXAb0Sj8R8fRV71EJRKu8ynxUlLekMa2CdU8PkozTLJotbkiOQInP/0
         Pchi+yLv5LCsA9NInbuTY4wQuz8mMnJ2UYmiHVCwzy+9AzjBJfi04zWlYg8WUpRh81MX
         juFpxv9xYQdsLutHQRQGeNrHTKVX/h8Pe34YMEOnvpcZJYmeiFUN4bPc+eUqc0tPkH1H
         ky4SWywkwSny7AxVeiQbTaxjcV6NCFYwzgFEFplf4S+U81ZeVNI1rTAGqnd/i4vh70OI
         Zd1w==
X-Forwarded-Encrypted: i=1; AL+hErGzK+Zy+o7016pvqXV94AEI/1CdcXoqWedrvhd2p4JM5CvCUUgmGSubCQ0HAFdpkc7Y+DZ776bRnOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1I3pcwifrhqB34+RcS8UfBbr1Rl0E4xthG6Rexe/TxrNrv8Uy
	arrX+HxducOMXD0tjfWbs4BVi1KzMkSl4bwRPInXV9L7fvHhdYa5U7JZ+fTSn3+ROkg=
X-Gm-Gg: AZFdTZfJueCbt2OGE1gzX5Cd8dqHDBMhZK+4IzOODQ9SIUJGyWmtSMQ3fBqx73Bkq+0
	m0jWYilAvRoYUaeBZpaICH+LSBtCvvESwZ3eqRgqa084oZWXUJ6G25mpJBWIpdOTC9fWs0xeSjI
	s7z2SrkMd2/bAbXRcUH0/pTGFpXD8c7Bi7IfsnJjNxY5W8wjIxx6EeVMrEXFHiobJmnwgXSKcCK
	73eFjQ2WSRVBfrr3zc2QAmNyB6nF6ZbDmrkcMHVvQc8B/ZQhfcqDOedlzgMBmV5Jd0uSDiolHWo
	dwMEdAUGKjrsZGLKFu4bk8v7ASbGpgvEB9O54AGzPDcGMNVKgbw7f9qWpJczngGsFY/PACHB0JG
	/8WrjNZ80+ezARlb3Kq6vpMwtXV0WVSPcYDn9EyqPQY4xQYbaxjn8QfysTGF7fLJXcwy85u4hXc
	wMMaWXHAAssgDLvC3ahXCshFZKAirdaOuTrrq/m+qsrHRbPlWDqutoTMmaZxglXQt7BcujsEKMW
	GyFlQJtnzzuGpYSRE+8cBOtKT1T4YWXwVDmVkfwdJyh0ANEK3kxtBM7OMdadQPcp9T9sZDig3ap
	zblWTyS/X59qXa2hBU8U/6f8wp7iLziWsnDcWHpqkDEucyC9syZ3+LDkGYhTRtFVYnNzS94Jt75
	7YktJC341tP+WVt5voMU0QmC6u5/B2ggrAvU=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr3790759b3a.58.1797997204072;
        Tue, 22 Dec 2026 19:40:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:03 -0800 (PST)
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
Subject: [RFC PATCH v2 03/25] resctrl: Extend the CLOSID range for policy groups
Date: Wed, 23 Dec 2026 11:38:58 +0800
Message-Id: <20261223033920.69380-4-cuiyunhui@bytedance.com>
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

Hardware with ID mapping can distinguish more requests than it has
allocation entries. Let policy groups prefer those extra IDs so ordinary
groups have more room in the range they can use.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/rdtgroup.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index d7653e70e..7d515443e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -146,16 +146,18 @@ static bool resctrl_is_mbm_enabled(void)
 static unsigned long *closid_free_map;
 
 static int closid_free_map_len;
+static u32 closid_legacy_limit;
 
 int closids_supported(void)
 {
 	return closid_free_map_len;
 }
 
-static int closid_init(void)
+static int closid_init(u32 policy_count)
 {
 	struct resctrl_schema *s;
 	u32 rdt_min_closid = ~0;
+	u32 request_count;
 
 	/* Monitor only platforms still call closid_init() */
 	if (list_empty(&resctrl_schema_all))
@@ -165,14 +167,16 @@ static int closid_init(void)
 	list_for_each_entry(s, &resctrl_schema_all, list)
 		rdt_min_closid = min(rdt_min_closid, s->num_closid);
 
-	closid_free_map = bitmap_alloc(rdt_min_closid, GFP_KERNEL);
+	request_count = max(rdt_min_closid, policy_count);
+	closid_free_map = bitmap_alloc(request_count, GFP_KERNEL);
 	if (!closid_free_map)
 		return -ENOMEM;
-	bitmap_fill(closid_free_map, rdt_min_closid);
+	bitmap_fill(closid_free_map, request_count);
 
 	/* RESCTRL_RESERVED_CLOSID is always reserved for the default group */
 	__clear_bit(RESCTRL_RESERVED_CLOSID, closid_free_map);
-	closid_free_map_len = rdt_min_closid;
+	closid_legacy_limit = rdt_min_closid;
+	closid_free_map_len = request_count;
 
 	return 0;
 }
@@ -183,8 +187,10 @@ static void closid_exit(void)
 	closid_free_map = NULL;
 }
 
-static int closid_alloc(void)
+static int closid_alloc(bool managed)
 {
+	u32 first = managed ? closid_legacy_limit : 0;
+	u32 limit = managed ? closid_free_map_len : closid_legacy_limit;
 	int cleanest_closid;
 	u32 closid;
 
@@ -192,14 +198,17 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
+		cleanest_closid = resctrl_find_cleanest_closid(first, limit);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
 	} else {
-		closid = find_first_bit(closid_free_map, closid_free_map_len);
-		if (closid == closid_free_map_len)
-			return -ENOSPC;
+		closid = find_next_bit(closid_free_map, limit, first);
+		if (closid == limit) {
+			closid = find_first_bit(closid_free_map, first);
+			if (closid == first)
+				return -ENOSPC;
+		}
 	}
 	__clear_bit(closid, closid_free_map);
 
@@ -3202,7 +3211,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init();
+	ret = closid_init(0);
 	if (ret)
 		goto out_schemata_free;
 
@@ -4082,7 +4091,7 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 		return ret;
 
 	kn = rdtgrp->kn;
-	ret = closid_alloc();
+	ret = closid_alloc(false);
 	if (ret < 0) {
 		rdt_last_cmd_puts("Out of CLOSIDs\n");
 		goto out_common_fail;
-- 
2.39.2 (Apple Git-143)

