Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194860;
	b=meCfMUVutOMzkX6g8a+9kTTysehi+DwkEQnVEOej/Gsv8CxXXyNsbBCTmIvV3ffcHPnH
	 n+qmmS/t98dEYRLwKDoe4eR1iN+9ojTVePNDGP1/3AO3J3NQBYIhbRk69KnRCH++A/rFe
	 mp5RFGqm8i7ECn8/9kg6mvI2P9E0FF8tqtbgPEEtmj34FRQnkEHNK5G52DVYkG8idjK0X
	 iC+7CH6qlqP0hFbggoBP+NcM/QE9ox4QVXNqfNtT9/7jG6Qi/blOjVE2jVIlro8eV8U3/
	 LyeC9RhTaTLK5EfGdWsx+1pEKTU63pyPSsyvpJQTcqweHGh/b1VkHjh7/RxXWrERmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
	b=cgXqFixJzamKKWyuGC8GTKKe2NSXSps+awQso3TcBmXpIFKEmA8eInfJTlj2zDvkVapU
	 h9DCw0+uEVZLSeXLoqUf7ERrDVGIrNTvDS2MmVdH1ozdxcqRbOgYB9tme9yi3f1FImmRs
	 27ld/yVravZV0E15X3ByR0abQW7I44Wr9Hotf6Ju0ObiESa2BCiDpqZIZC1iHSVbB0FWQ
	 kIx7NppsAu/pXfreeSQh3m+e0Bh/ajr3IXy93lvcjuwdoCSQFA1mU+OhRCcSYsxbejLWS
	 haRGluagionn0xV/FsQyTMfItV0FxrUQJgJaFTE/du1qBp9SVLzv/jQ0JgzwxqX05eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F28606A33A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F28606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hcysKljs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so23671368eec.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194859; x=1796799659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=hcysKljsHn7ZikQMH4BM1FRW1342P8rx++FyOAxO466TlaUiVlYE0hxV6dK1r/LQj9
         XvdOYOhm2bcNGRUniuEz3IuMvoMnm1mQs/qY/4BrcJfXygg6PYUaRwEwisQ+m/E2jDOm
         psZqZb5h1LTr9sxaCk2FbwkSJbk4k8GctrjiQaxxrVR/2BHT+l+G1OXk5Ju2IkvwI/nP
         wv1PzLptsH/6zVUQNRDc7XnxWNIzmvVOIYhxS9nMexP2EWghkvaTYO44UV5tAgiTfsnd
         ctnvfHfXFnLlN/OPKyLfFoQGhqWjzu1hI+nOHK4jV1dJPQ4Q21EI0PCPqig2R2kFwpbG
         qOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194859; x=1796799659;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mw3u54M9upMKnOTAPQin/ZVJiGtWbtiuAdgAa3Btsi4=;
        b=AVEKXemknbV9wPsivvOou2TPXBllHHMgJhOapDI4AwR637GuTqSpe53D8y6zqcxzZt
         V2YuDqkmQ7QFQkK139mPkLUrySWpO3Sq3b5JGcbCjYqA/kdhzTJM382BpXAa8GCwW2/B
         mMy4aPVjyA6cdX28Oj4nZ9Uf86PC6RyotmNJJbXPdIhRTuV4KVmWcd2cFmYs6VUhZxmf
         eg4aMl608TUx3VD9j2vaq2Vl18jqJ6xdKAqttnYCUTBiZhM/VWBD1xok85PdVWmP2SYX
         la344EwyvAX8eR4yY0ePQppzvfeh3I2x9z6TAL1txjtgewNePbxzTsjOVIgZ54OvgzNr
         t7xg==
X-Forwarded-Encrypted: i=1; AL+hErGJbWPF7vQaXrVeApUjAC3a4pCveSTerl7wC7so/k8jKxfJrmnbiDAjWnlfyb5K/oTdG4MpJLQA4RE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v/WLqSMcUzGDW7qaNKTBo5TyQ2G1B3hrAXvF4E+bBwra6TSER
	Aen9ox8gf+4j37SPD54hc+p9SraHFw4MFIaA9880vcCg5J9RINzOLWqLR2XjFEYtEGU=
X-Gm-Gg: AZFdTZemtfeSj4u9BHA8gdDOww5jN/9z58QpPX9CuARRII9TIJa1CboFZGhYTU02Jqb
	DyOVue3dgjbJ79BUK7pd7gpXQ05G/JXJe7fKNLDfS/+dA5mp/ZSCHcAaLThnuAsKqUnU4VHByXT
	METpaMu+wYSw5/H2wWUk82FQGDNLkWp5XTSGDU/UUO2gsr6+pe4ZGrJVfSQy4fQdNcVSjWsSMdc
	sERRQs0K+bGz5+rrbo11SrfCqgBtKL5xdi7TWnApIYeIhNXnmjscvE+LtgokwPL3bcfczY07N47
	uCFq1HAzu0JHvHNhQpcpR0GrMHwoH8MtW+Jj47k48WTfuBXI5gx+D2jOfnBWiAJCBnhcXZbZ7tW
	zXfn+FH20CT57EEVAL+cs15AZbf7WnH/JQlxDr4rUJ5JTCxO4vT7yqVKiaCZ5Br8lCjwEnNaaH/
	r9nZdtDihZpEqHY8fxF7ZYlRdcmxGZU45URB45pxMoyg0WtRWcx1ZWtZDz/1XAijfE/O9K19n4F
	JC4JE1JL4Jgm6yWXhfmxbFZNlByY5/pIFS4/Fz1bio92KD9EPUwEui5cFiP9nHHKcX0jZZTHUae
	fxH+KH906ld1iwJYRzER3K+Lc4Ga+P+DQIQUdd86dheWrd5IaHz0Mn/+5DZZIqZYE9RJysWrfaT
	sWFxiCw==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr29731971eec.5.1796194858550;
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.00.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:00:58 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 01/10] riscv: add SBI SSE extension definitions
Date: Wed,  2 Dec 2026 15:00:05 +0800
Message-ID: <20261202070003.42491-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Clément Léger <cleger@rivosinc.com>

Add definitions for the SBI Supervisor Software Events extension [1].
This extension enables the SBI to inject events into supervisor software
much like ARM SDEI.

[1] https://lists.riscv.org/g/tech-prs/message/515

Signed-off-by: Clément Léger <cleger@rivosinc.com>
Co-developed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Co-developed-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/include/asm/sbi.h | 63 ++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/riscv/include/asm/sbi.h b/arch/riscv/include/asm/sbi.h
index fd6266a7b339..eb22d79cea61 100644
--- a/arch/riscv/include/asm/sbi.h
+++ b/arch/riscv/include/asm/sbi.h
@@ -40,6 +40,7 @@ enum sbi_ext_id {
 	SBI_EXT_FWFT = 0x46574654,
 	SBI_EXT_MPXY = 0x4D505859,
 	SBI_EXT_DBTR = 0x44425452,
+	SBI_EXT_SSE = 0x535345,
 
 	/* Experimentals extensions must lie within this range */
 	SBI_EXT_EXPERIMENTAL_START = 0x08000000,
@@ -508,6 +509,68 @@ enum sbi_mpxy_rpmi_attribute_id {
 #define SBI_MPXY_CHAN_CAP_SEND_WITHOUT_RESP	BIT(4)
 #define SBI_MPXY_CHAN_CAP_GET_NOTIFICATIONS	BIT(5)
 
+enum sbi_ext_sse_fid {
+	SBI_SSE_EVENT_ATTR_READ = 0,
+	SBI_SSE_EVENT_ATTR_WRITE,
+	SBI_SSE_EVENT_REGISTER,
+	SBI_SSE_EVENT_UNREGISTER,
+	SBI_SSE_EVENT_ENABLE,
+	SBI_SSE_EVENT_DISABLE,
+	SBI_SSE_EVENT_COMPLETE,
+	SBI_SSE_EVENT_INJECT,
+	SBI_SSE_HART_UNMASK,
+	SBI_SSE_HART_MASK,
+};
+
+enum sbi_sse_state {
+	SBI_SSE_STATE_UNUSED     = 0,
+	SBI_SSE_STATE_REGISTERED = 1,
+	SBI_SSE_STATE_ENABLED    = 2,
+	SBI_SSE_STATE_RUNNING    = 3,
+};
+
+/* SBI SSE Event Attributes. */
+enum sbi_sse_attr_id {
+	SBI_SSE_ATTR_STATUS		= 0x00000000,
+	SBI_SSE_ATTR_PRIO		= 0x00000001,
+	SBI_SSE_ATTR_CONFIG		= 0x00000002,
+	SBI_SSE_ATTR_PREFERRED_HART	= 0x00000003,
+	SBI_SSE_ATTR_ENTRY_PC		= 0x00000004,
+	SBI_SSE_ATTR_ENTRY_ARG		= 0x00000005,
+	SBI_SSE_ATTR_INTERRUPTED_SEPC	= 0x00000006,
+	SBI_SSE_ATTR_INTERRUPTED_FLAGS	= 0x00000007,
+	SBI_SSE_ATTR_INTERRUPTED_A6	= 0x00000008,
+	SBI_SSE_ATTR_INTERRUPTED_A7	= 0x00000009,
+
+	SBI_SSE_ATTR_MAX		= 0x0000000A
+};
+
+#define SBI_SSE_ATTR_STATUS_STATE_OFFSET	0
+#define SBI_SSE_ATTR_STATUS_STATE_MASK		0x3
+#define SBI_SSE_ATTR_STATUS_PENDING_OFFSET	2
+#define SBI_SSE_ATTR_STATUS_INJECT_OFFSET	3
+
+#define SBI_SSE_ATTR_CONFIG_ONESHOT	BIT(0)
+
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPP	BIT(0)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPIE	BIT(1)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPV	BIT(2)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_HSTATUS_SPVP	BIT(3)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SPELP	BIT(4)
+#define SBI_SSE_ATTR_INTERRUPTED_FLAGS_SSTATUS_SDT	BIT(5)
+
+#define SBI_SSE_EVENT_LOCAL_HIGH_PRIO_RAS	0x00000000
+#define SBI_SSE_EVENT_LOCAL_DOUBLE_TRAP		0x00000001
+#define SBI_SSE_EVENT_GLOBAL_HIGH_PRIO_RAS	0x00008000
+#define SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW	0x00010000
+#define SBI_SSE_EVENT_LOCAL_LOW_PRIO_RAS	0x00100000
+#define SBI_SSE_EVENT_GLOBAL_LOW_PRIO_RAS	0x00108000
+#define SBI_SSE_EVENT_LOCAL_SOFTWARE_INJECTED	0xffff0000
+#define SBI_SSE_EVENT_GLOBAL_SOFTWARE_INJECTED	0xffff8000
+
+#define SBI_SSE_EVENT_PLATFORM		BIT(14)
+#define SBI_SSE_EVENT_GLOBAL		BIT(15)
+
 /* SBI debug triggers function IDs */
 enum sbi_ext_dbtr_fid {
 	SBI_EXT_DBTR_NUM_TRIGGERS = 0,
-- 
2.50.1 (Apple Git-155)

