Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195019;
	b=RK6cnyq9Pu1i35cmbehVMJqwrw4O2/B4wZNmfOa42GlJtfePPDHIOEczSAhFZQyx5eAx
	 zAaUZTTWQtV7L2j6V3Px15WNOfpwyOZYnpewon8CV753BO2VzIDh3YAPT9P8BQEcqZ1sH
	 iC6goRzoxOsIsLIWTLwaRlV5vGiZiYoPY7zEGuobfXhNsEgN+yhp8OhC0lvq5pBVAaE7K
	 HeKAhtVVIu3ombRhWMuDzsYQy/YMggvTCdJa6pYAIvsLXA1vSD4yGh9arqJe8E8nu0SX1
	 TD8M8EFvf/32Hiex7oOieSq2P6N+mSY9t7TVTNfHzVhqS7UPpAlz0HaDLdHSwF+IZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
	b=xlhQHPoJcJZnOi3OIdJGWXfp/8GQX0ZrYEFjFaZkvxZNmUbRgQOtwKRrcF3vrbu9Lsju
	 kEbNf8tq9oOJg9JmJVulXruImXgZZR4cmjrqyC/Ysi1Pi1aIK7p0hhxFZEzDjMz20V2GD
	 wH4Jw22w4Zv7UklVH3o0FJsIZtuWm+Jwbo+YJiyfuDxuqyjFqFwHaLjgX0ErKFeyYXJ0e
	 fsxc1fCctZvZyQxraCpB7y2yVGE3E2FssofX3D3LmEY87CTeyR4qqnELvdhKSk+jfjg0O
	 FeTEtVdJlnp3Ep7bYqyvS2pPByqKL1WlfEzk7g2+CP8oNwMu6yB3wy70KggMAFRAk1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2120C606A323
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2120C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so21923712eec.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 23:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796195018; x=1796799818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=DkmXwj1Lqh4DyqpidOTcuXdqiZhDDeinHtrq1Xyc/mnCHXbKztS503sN3M1Xh4jGhG
         wWNyJL20qhhDyEScjBAwBhX5KzWqr8KqHDEo2GeEJAtXc6TcoODErn/AtAVLzbJfEIMv
         Z2Upbbdmc1ToaEmigXnyZ/DSsxGFV+BZ/FW+otWoxvLW1pZDGNZakPVI9ApAukIrIXgo
         /tpjvJkZ3XilP8yD+gx7cXYCP1PvddVz6HH0yFqBuPwgXceLJBpgzEP0EXtBS6QQzs5l
         nXNKIbq3ZtBGQv1TAvyUJe7v7klqPTX3ilfVmNGCtdourd+lMYi9pHRSm4dFOoTYK36Y
         Po4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195018; x=1796799818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=rxzfUNo++j6JyAlBoEdqwyk3sOLBLSyP8vDjk82RNXyM5SSm6F245XBEjTrE90fmfl
         UHwz6XUVqJIbGkoBeWSHUMLRnBnluqHNPMUIUfvU1QIvOQtKadePMQL4rtHHyA2Z7yb7
         t/yvzaVhFZjDe5+RQXxJXTYYrSw32KU5nLI5Lk1gSxYP/h4PI7NMEsFkR0GM2hnfGYhV
         zObQ5Gh2whk1JSx5Sewep4xD1w0915Bg1qu8gw5TCZv0/us10lYGAYSuTeG0TNdL1cT3
         rFu89pWSgP/Vp69QqpGxqSoGaV6uMT0n+G0JZF9KZQzmlhjIwxc69dwbCrECd71nPYND
         r3pA==
X-Forwarded-Encrypted: i=1; AL+hErFjA0h6SpJS+3wc9dFjwPPHLyxtJYsO2aAqr/kj0heZ+RLoUYx05VfNtmr1EpF90ZTD2pcrDjIK4YA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jbzj63KvKROdehpJGhcw2pHLUR3G/MpLsNtn4y1CxBJDtWLK2
	DhwP/Pn2u+6HAfFMIvA9TCEagyHsXHgo5xnGZA/UGFGLoeknzk3dl3laSZ2Ym0+VWxY=
X-Gm-Gg: AZFdTZf0jGZ0T7nVh7IAQOSoVIXGg2mHnAOrYrt0es/dN7e2NspuByl9b5FC8LPWLXB
	3yvGlA1TfS8+TOR2ohuVRlHfy8zg0muGcE/4QSsiPMDBpd7CVtfkZqPgPCrpet9g4tKBiPr3zpL
	1JnMJpEuXysypz641vqvSXXDuhbzpGUr6HQ0PdJqROvjMS9grVrO/cJutooYjy/F/L1vnSsZloV
	s2CKczp/wo3yWc3w+XbbK/2/Zklp49a/1HBS0l5Ld4SNKgGTTk5VBIxMpNDH2iKWprBYIB01ZQi
	4LecWLs/V9w0Yf2XSPUfJOc1mRwUyTjLu9F4nqlwmfhdm8uuQ3EgCyvFgJiqliMmni31NVgtg1+
	gdt8dG7Qee2r0CCP8ugdsBHPSZ4R3a0paLedYQIm/sfQXg0dWsE7+uu5gWZ3p0dFmHqPPXFTsJi
	VgOb73XX41NcGBOX/ZD+dPxKX+/TSeGqu6X676o3toBldrJnVXATGOZuPFA+HXTv0dO/Dv3PuT4
	IloHAP5fFaPcEMbiRjVd3DTJkctBIbQSQFkGtxWdbMZWjDlvXdsPH6u5VmYiyl82ZBxwlf2+e5x
	p5RFjnjydXikXor56KbPVwGMScy5BjhvwwHwNQckpRy+g/yqXg08L8bk8E4NxrLgQtMcx1ZOVf9
	n8H92DIgTFSttULeptcf5oi8Wd4g=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38570355b25mr41258847eec.27.1796195017938;
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.03.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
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
Subject: [PATCH v14 08/10] MAINTAINERS: add RISC-V SSE maintainers and file coverage
Date: Wed,  2 Dec 2026 15:00:12 +0800
Message-ID: <20261202070003.42491-20-zhangzhanpeng.jasper@bytedance.com>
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

List Zhanpeng Zhang, Himanshu Chauhan and Clément Léger as co-maintainers
for RISC-V Supervisor Software Events, with Yunhui Cui as reviewer.
Cover the architecture entry, firmware driver, PMU documentation and
selftests in a separate patch, as requested by Himanshu. Also add
coverage for RISC-V firmware drivers and the architecture selftests.

Link: https://lore.kernel.org/r/as79MHtNYd-VbUug@hu-himchau-blr.qualcomm.com/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 MAINTAINERS | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..c2d283895ef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24060,6 +24060,7 @@ C:	irc://irc.libera.chat/riscv
 P:	Documentation/arch/riscv/patch-acceptance.rst
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git
 F:	arch/riscv/
+F:	tools/testing/selftests/riscv/
 N:	riscv
 K:	riscv
 
@@ -24072,6 +24073,13 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
 F:	Documentation/devicetree/bindings/iommu/riscv,iommu.yaml
 F:	drivers/iommu/riscv/
 
+RISC-V FIRMWARE DRIVERS
+M:	Conor Dooley <conor@kernel.org>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git
+F:	drivers/firmware/riscv/
+
 RISC-V MICROCHIP SUPPORT
 M:	Conor Dooley <conor.dooley@microchip.com>
 R:	Valentina Fernandez <valentina.fernandezalanis@microchip.com>
@@ -24128,6 +24136,7 @@ M:	Atish Patra <atish.patra@linux.dev>
 R:	Anup Patel <anup@brainfault.org>
 L:	linux-riscv@lists.infradead.org
 S:	Supported
+F:	Documentation/arch/riscv/pmu-sse.rst
 F:	drivers/perf/riscv_pmu.c
 F:	drivers/perf/riscv_pmu_legacy.c
 F:	drivers/perf/riscv_pmu_sbi.c
@@ -24176,6 +24185,20 @@ F:	arch/riscv/boot/dts/spacemit/
 N:	spacemit
 K:	spacemit
 
+RISC-V SUPERVISOR SOFTWARE EVENTS
+M:	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
+M:	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
+M:	Clément Léger <clement.leger@linux.dev>
+R:	Yunhui Cui <cuiyunhui@bytedance.com>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	arch/riscv/include/asm/sse.h
+F:	arch/riscv/kernel/sbi_sse.c
+F:	arch/riscv/kernel/sbi_sse_entry.S
+F:	drivers/firmware/riscv/riscv_sbi_sse.c
+F:	include/linux/riscv_sbi_sse.h
+F:	tools/testing/selftests/riscv/sse/
+
 RISC-V TENSTORRENT SoC SUPPORT
 M:	Drew Fustini <fustini@kernel.org>
 M:	Joel Stanley <jms@oss.tenstorrent.com>
-- 
2.50.1 (Apple Git-155)

