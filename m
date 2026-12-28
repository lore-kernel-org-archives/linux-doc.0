Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457185;
	b=ZxX+04H72jBdtRo9H8RSwdOhd727sIK0mZDRAqH8KCMzPW+NR8dBU+kJF7bHxOYv2BQR
	 xFZECHUvidJBTKcplQ8CKfQFA5Qz18VZZxDTuysS6yA3bvtrSjVFdzdrmaL8aIUujv/mP
	 EBxgBu7tp/YLmu9BA3iMAdDvCScm7JMxGYCchocK0ZJ0thljrbgdInNDrP/Z0PW85ezpt
	 pR23wOTjrOO0PojirHsFXOPrXBXATKSke5RfRCLppV5ptzFVdUcP8h+ZXSM5q1DhXT2v5
	 NwqzwIWeKxw1RhZT/OowgPFWJKYxttzsygVh7NdjdnGl3qT2FITZIQSrKbJTP3VdW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457185;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
	b=4bkQtPlzjlbAtjYy9T2ce44NYL26OEU54qgJGeG46g2MBmtPN6V/k9rt4yjTPOHKwRkl
	 Kjc6jq0LHpXAzPyT3WrNWKJjDwYY/GSO+PWTBnGAehPjwTnPwa8PlJGqK2KcY1BOVNTb5
	 jNPdbUr6t/GZUCAVnNHSj24TLboTiHkP9KwuXtR+vpVUIaLVWyXH9E4b/O1NxU+5fGQj6
	 cI5KhxF/slCAMjrQVBlb8H4irP7DpL89DcugjU8NeJLSRG7Z/OqmLjw8QrBPPHaCoy7cN
	 RVhm+XqgsQpC0raVu/mx3Rz27YoNChoIIMMPoirqLlygmtW2uDY6EgBxJyOBwpEejew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03C1606A69F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03C1606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f29820c39fso1205142b3a.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 03:26:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457184; x=1799061984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
        b=wPZaZaYJ5eK9OGPF8TiGQgRUnRO1Zkksue6RmJP5bisxQn+KYBwctM6guKnS7OprgR
         UNaaCvWVoD6BI2n2w1nmcslz9u68Sqa5CzCGbg1kw9OIjdMfQlZy4VkBYURKuWjmpwGH
         mZJpvTM8s3lbxdziT4+pPZUEKmzKD8Bc2vFACZbURw5/Yi1g/MkNgEZKt0QLfLk8Nh8t
         LKCaYe3PbO3bGl35QiKS5aUWHdzyyg6gG3ADzWEXyGU5TMsVtdhtTpkXAvj+ha6FmxFQ
         9sVM2jSLS1DVA4vhu2k3Y5EC9zV+x0taw0OhmEgRF1agIhvKGA6Lw4pmAfnFjScs8rGW
         pDDw==
X-Forwarded-Encrypted: i=1; AL+hErGlo1A5Lnza9X3NvRMq7v0vjm0ihE5mXPAYMyfbf/J1HbcC22z/wkAjGvsRjHFB+JkyNqM8FnrG9Wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOIMOI4G1Dy5KT9xW3BzjZXrJSzaQjN5A+xyqggEZmwZxiNG7g
	Lct46uNt3Hn0SZ4TjWLB1+izjqAsv11Evw4L8Lc6+X8aThU4RQl7OZNO
X-Gm-Gg: AZFdTZcHv3O6AlzSgx1zrB4Snmr+KVxhtRh5Ls5m1KWG3pA720TwOxZkEK/zHdjKBFc
	NOpae0tAHphBj8KWxfJBN9dsa9xMgBtd5oTgp2q0m9KJELtawpNtLNrx+yJLig6hkLPQY+FUc+d
	CX3F4JqCMwNPxZwW9rmRMkIr+afsVRgcinsUO+8kPyzWhsPxbHAv68LygmKisYzAxYxdq8bc8Qd
	Jhx1AE6bj1R0wybzP4BQNDWMttt9hlkj9CXEjsY3InjYmw7TGxbzOGuQmaWuukzSK6wmNpEVW5j
	Bd/ogrMtQux/TZhI1Bt+47mOX60xbr9mWCI6frbkXzlATL65WBGfsv0NbN2WCDDO72eDLbpY6Gf
	Z+IxvH3DiB04NKCeM4oeMFtXWHZyZXyjOOoYNUZI9k82+d8H7Ubs72kDQNIdFmC0/binaOogM0F
	y7ndcQ/eLEuZnCXi8CQOcboEOPXNLVT4fXUgeCG2umjA+VP6CLAzeN9CHkO5LMYc9Xz59H9w2vH
	002OHM77NDC/1nxpjEJRJYkzCzJB6gbefx5gqZMegHH73d4RnqnpKUT4mWzAdL4aq7VofkpqDra
	jB6K4UggV7D+pSJs5Riw/P0+P4s6RRkq4KMep8uSoz8pFXdjw9AqDpHF4I2oo/zCgre1la07Emi
	o
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr15320869a91.33.1798457183980;
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v2 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 19:23:07 +0800
Message-Id: <20261228112309.71726-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF with NMI-capable
PMU interrupts, pinned userspace or profiling CPU_CYCLES events can
occupy PMCCNTR_EL0 and exhaust hardware counters, causing hardlockup
watchdog scheduling or hotplug re-enablement to fail with -EAGAIN and
move into PERF_EVENT_STATE_ERROR.

Add a read-only (0444) module parameter reserve_cycle_for_watchdog
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in
arm_pmuv3 and document arm_pmuv3.reserve_cycle_for_watchdog= in
kernel-parameters.txt. When enabled and arm_pmu_irq_is_nmi() is true
on PMUs with general-purpose counters available, non-watchdog
CPU_CYCLES events (distinguished via !is_default_overflow_handler()
while permitting both PERF_TYPE_HARDWARE and PERF_TYPE_RAW watchdog
events) decline PMCCNTR_EL0 in armv8pmu_can_use_pmccntr() and fall back
to general-purpose programmable counters (while rejecting 64-bit
direct user-access cycle events on pre-ARMv8.5 PMUs lacking
FEAT_PMUv3p5 long event counters rather than misplacing them onto a
single 32-bit PMEVCNTR<n>_EL0 counter), keeping PMCCNTR_EL0 available
for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 drivers/perf/arm_pmuv3.c                      | 53 +++++++++++++++++--
 include/linux/perf/arm_pmuv3.h                |  5 ++
 3 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a6869aca7697..73a2abd2fc04 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -595,6 +595,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm_pmuv3.reserve_cycle_for_watchdog=
+			[ARM64,PERF]
+			Format: <bool>
+			Reserve the dedicated 64-bit cycle counter
+			(PMCCNTR_EL0) for the kernel perf hardlockup
+			watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
+			enabled so non-watchdog CPU_CYCLES events allocate
+			general-purpose programmable counters instead
+			(default: Y if CONFIG_HARDLOCKUP_DETECTOR_PERF=y,
+			otherwise N).
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..92b42d4368d1 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,6 +18,8 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
@@ -31,6 +33,12 @@
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,6 +991,36 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if ((event->attach_state & PERF_ATTACH_TASK) || !event->attr.pinned ||
+	    !event->overflow_handler || is_default_overflow_handler(event))
+		return false;
+
+	if (event->attr.type == PERF_TYPE_HARDWARE &&
+	    event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+		return true;
+
+	if (event->attr.type == PERF_TYPE_RAW &&
+	    event->attr.config == ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       reserve_cycle_for_watchdog &&
+	       arm_pmu_irq_is_nmi() &&
+	       (find_first_bit(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) <
+		ARMV8_PMU_CYCLE_IDX) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1031,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1065,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
 		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
 			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1250,7 +1292,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..500d256474cd 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(struct perf_event *event);
+#endif
+
 #endif
-- 
2.32.0

