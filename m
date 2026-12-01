Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117075;
	b=QhgQfaw3ISNmVStFFZOCoFvO3N9gqQOqLnp5KBPX0T2MbZY7CQ0Y4JsQHhAONoyyfOIT
	 Tdg4OIr9zjYCNnUCed49NDEdyP6K0a4CpyIqUqfCTrwmdJ1a/7VXW9L0e48V7anNk5cpq
	 CPV/+Mj+BFWuirCHuFInaVLwRnBogMgnWdh0ArpUTvflr5D0EJUvcYUaBfQ/SGDcIUlI9
	 peoEnwwxyxAA5zEkw6pV/AwIUvYQtPkHBOVInvTiwkKZG4Oo2uJTXxCBruGDVmCPNE2yp
	 EMmVvgf0Li1sTG705v+K4k00XzsPUDuSrRVa/L+LTEg0kwPfg5Zgi6AzFhIyljhhH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3v84djez9KyJ7RJmfsQT1DH3J/mPZ7EtFy+Tln8UCfk=;
	b=xmQqAgT8xYK4/5J40FUKVWM1rUJUBv0PbgatRjD+A+TtSTAB/g78d/hKX4bFCHAE0ujK
	 fEWjFzbkUD+9PD1Nh7R5fmUq1ylI0e0DTbkgp1mdh/4kJVBT8UFbzKWzvK689An86iafm
	 PjwlMVpgCisC0TGVCsdUId8VJcpTir++4UVYc6sv8jdBM2j9rvWH76owjU2AvrI63WJkO
	 0k8A4dd4dAOflgBULOzxqQF9jt+EBtUjAFiM4w+opfIBIUEY8HW8btEHrfJUL/gS+8Yr9
	 u2LeqsISmbF+we10Di8ahL1rNXLKBE9S41U+ky9DANzKgpJ78dIpot0szinV6FD1Kkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgiScAf9;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B601606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 09:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B601606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgiScAf9
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso4280697a91.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 01:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117074; x=1796721874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3v84djez9KyJ7RJmfsQT1DH3J/mPZ7EtFy+Tln8UCfk=;
        b=BgiScAf9ILaEKIknBNxh7SH7FmNYBRFpnD60PJH51/sbQIJuq65eVmaxEWHobtrKE4
         tGG4+kF/kV4PF0PHRMyq4Kp59g7Vpetce75Bne4w6STyv/d/kSS77EJVC9osO4S3w1rv
         A2aUrB+dHTmRfeWTxOPKAi4DN7iRB2eZSm7GRqZuVOVeL9ilFuOOiZtFc1QvVVUxIwxC
         J8NvLdp9pgXmGJphbKm3Yr/dOco+CDXGAAtJXmxAG3wUSMtJEmHidUMOlQmFs6da52QL
         kGxBvOSL2BAFk4o95/p8C3GTkyzn1hJ+h82Vo0kwfLiyK7VmPHKuY1Lc2popLoIpVjCT
         W8aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117074; x=1796721874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3v84djez9KyJ7RJmfsQT1DH3J/mPZ7EtFy+Tln8UCfk=;
        b=BU0BfbHedRUBy+JdePPqflQLPpkEJIn1t0ezzuFAMQvqAHpnZIx6UnJXLWtpnXdgjC
         KD/nVC64/et9ecZFDTPxTBZoOi3yzZqUispkRMnVPEbY8ET3LzPI6bERm69xHkK0VHx9
         oo8mwagVUYadtfA5kJkbO5o75YlWE8arqIbPXs9MJ9qqjSQFBoKk+BIOk+5GEJKD3s6o
         4GI3Lt4E1HfyNLexfGxml2UWrBXG67f0FqzJlR56GOtcQ5gG2f6pde0bladVTHu5HfmU
         YzKHphvu+QHeaHUpyUMGS9o+hT8yGenDUkhiY75IlZucnLBN+m/57xSZ/JsPHOJu7jnf
         aznQ==
X-Gm-Message-State: APuU4Z9Saa2hnR7bU/B0fN4SlMB6ppc3ga1XQYvvQjFymF6mejEB+x8A
	79Vo6Ml0i1JqOviJj8it0ncgT86lHM8lxKYQVum71lU9QcSHP1HLG5/3ksEHi7DMTgiIv2eD
X-Gm-Gg: AZFdTZf8TShZfUFOMOIeXfpNf1uLELQdcGIHGlIVFLd614waCaWVxMSIcu3k3JaoAo4
	UtlXkLmzDtotwMb717zZnfWTMU4SxX5K6vqDUlcu+m1AjDZJ2OfrLGkiBtGO3ZsxxwQUJX5/Pls
	nZEHzMuocvRvxAJjQMY3gmnVI1vM+lUX/0HbJ0zKxQq22FgwHUUt5mEofXZaO6BE9oHmLhyB+Gy
	33TBF9WxzAnAr8rCMQjMWjQdZcuT60rshHPTXNXvucAs8jnaOgZDb9F1eNRfgOJlIIjIHyVJRwl
	xUJ0ZVe2GhhZqFQnZZADJnwa0LmWQFGHgBN8+W6C5yoO9h7segZOdYMTldR3mLSiL9ZG2e5+vmv
	tph+GpfKznRf5wjGehDxgP/75dh+g4X4h7QFWNSsHLpz2CsV371X+NuOK1C+q1EYBT4snY4K/ZR
	jSMp3g84isZY7AKZq7CYLSWZiKvdXHR1mx4Or1WUuEuHnJUwwvSO0Ejsb9i5BoVltaeQQxrPIqV
	BNyR3sD3wmZPhO2i+NnSVmqEeuUHZzoj0jXSJc3jFWEHQyzYMN99McUi5Lt6tn3xEIfHYQe+0Vy
	2DvIRhLz8FSnadraKrfvHANTWA==
X-Received: by 2002:a17:90b:5543:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b41c8d9bb8mr36343291a91.19.1796117074395;
        Tue, 01 Dec 2026 01:24:34 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:f19c:719b:b7de:b33a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm59807018a91.12.2026.12.01.01.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:24:33 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: linux-doc@vger.kernel.org
Cc: linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de,
	frederic@kernel.org,
	darwi@linutronix.de,
	john.ogness@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	corbet@lwn.net,
	wagi@monom.org,
	atomlin@atomlin.com,
	linux-kernel@vger.kernel.org,
	Zixin Wang <w1355457260@gmail.com>
Subject: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Date: Tue,  1 Dec 2026 09:24:18 +0000
Message-ID: <20261201092418.804018-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Runtime tuning options such as C-state limits, EFI runtime services,
CPU isolation, RCU callback offloading, and interrupt affinity are not
kernel configuration options.  Move them out of the configuration guide
into a separate real-time runtime tuning guide, so the configuration
guide stays focused on Kconfig options.

Keep the existing configuration section anchors in place and link to the
new guide from the relevant configuration options.  This preserves the
documentation links generated by kconfig-checker.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=220633
Link: https://github.com/elisa-tech/wg-aerospace/issues/222
Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
v7 -> v8:
  - Set CONFIG_RCU_NOCB_CPU to expectation enabled and severity low,
    as suggested by Ahmed S. Darwish.
  - Add a four-CPU PREEMPT_RT CPU isolation example, as suggested by
    Ahmed S. Darwish.
  - Drop the Reviewed-by carried over from v6, since the patch has
    changed since that review; please re-review.

Testing:
  make SPHINXDIRS="core-api" htmldocs and checkpatch.pl pass.

  kconfig-checker preempt_rt rules: all generated documentation links
  resolve to anchors in the built HTML.
---
 Documentation/core-api/real-time/index.rst    |   8 +-
 .../real-time/kernel-configuration.rst        |  44 +++---
 .../core-api/real-time/runtime-tuning.rst     | 148 ++++++++++++++++++
 3 files changed, 175 insertions(+), 25 deletions(-)
 create mode 100644 Documentation/core-api/real-time/runtime-tuning.rst

diff --git a/Documentation/core-api/real-time/index.rst b/Documentation/core-api/real-time/index.rst
index a17a3de..28b65cf 100644
--- a/Documentation/core-api/real-time/index.rst
+++ b/Documentation/core-api/real-time/index.rst
@@ -4,9 +4,10 @@
 Real-time preemption
 =====================
 
-This documentation is intended for Linux kernel developers and contributors
-interested in the inner workings of PREEMPT_RT. It explains key concepts and
-the required changes compared to a non-PREEMPT_RT configuration.
+This documentation is intended for Linux kernel developers, contributors, and
+system integrators interested in the inner workings of PREEMPT_RT. It explains
+key concepts and the required changes compared to a non-PREEMPT_RT
+configuration.
 
 .. toctree::
    :maxdepth: 2
@@ -16,3 +17,4 @@ the required changes compared to a non-PREEMPT_RT configuration.
    hardware
    architecture-porting
    kernel-configuration
+   runtime-tuning
diff --git a/Documentation/core-api/real-time/kernel-configuration.rst b/Documentation/core-api/real-time/kernel-configuration.rst
index d7f08e7..edccfec 100644
--- a/Documentation/core-api/real-time/kernel-configuration.rst
+++ b/Documentation/core-api/real-time/kernel-configuration.rst
@@ -13,6 +13,8 @@ Introduction
 
 This document lists the kernel configuration options that might affect a
 real-time kernel's worst-case latency.  It is intended for system integrators.
+Runtime tuning options are covered in
+Documentation/core-api/real-time/runtime-tuning.rst.
 
 Configuration options
 =====================
@@ -93,14 +95,9 @@ states.
 
 While disabling this option eliminates cpuidle-related latencies, doing so can
 significantly impact hardware longevity, warranty, and thermal behavior.
-Users should cap the maximum C-state to C1 instead.  For ACPI platforms, this
-can be achieved by using the boot parameter [1]_::
-
-  processor.max_cstate=1
-
-Higher C-states can be acceptable depending on the user workload's latency
-requirements.  For ACPI-based platforms, use the ``cpupower idle-info``
-command to inspect the available idle states.
+Users should cap the maximum C-state instead.  See
+:ref:`real_time_cpu_idle_limits` for the boot parameters that limit C-state
+depth.
 
 For more information, please see:
 
@@ -151,15 +148,8 @@ to perform a context switch.  This can cause significant latency spikes for
 the real-time system.
 
 ``CONFIG_PREEMPT_RT`` enables this option by default.  If this option is
-manually disabled at build time, the following boot parameter [1]_ may be used
-to disable EFI runtime at boot up::
-
-  efi=noruntime
-
-Alternatively, confine EFI runtime service calls to a housekeeping CPU by
-restricting the ``efi_runtime`` workqueue CPU affinity.  For example, set that
-workqueue's affinity to CPU #0 and pin your RT tasks to a different CPU range.
-See Documentation/core-api/workqueue.rst
+disabled at build time, EFI runtime services can still be disabled or confined
+at boot.  See :ref:`real_time_efi_runtime` for the runtime options.
 
 ``CONFIG_NO_HZ`` / ``CONFIG_NO_HZ_FULL``
 ----------------------------------------
@@ -179,6 +169,9 @@ the extra accounting and state book-keeping.
   ``NO_HZ_FULL`` may be beneficial.  In such cases, users should offload the
   kernel housekeeping to dedicated CPUs and isolate compute cores.
 
+See :ref:`real_time_cpu_isolation` for the boot parameters that control
+tickless operation and CPU isolation.
+
 See also Documentation/timers/no_hz.rst
 
 ``CONFIG_PREEMPT_RT``
@@ -190,6 +183,18 @@ See also Documentation/timers/no_hz.rst
 This option must be enabled, or the resulting kernel will not be fully
 preemptible and real-time capable.
 
+``CONFIG_RCU_NOCB_CPU``
+-------------------------
+
+:Expectation: enabled
+:Severity: *low*
+
+Enable support for offloading RCU callback invocation from selected CPUs
+to per-CPU ``rcuo`` kthreads.  Use it when RCU callback processing causes
+jitter on CPUs dedicated to latency-sensitive tasks.  See
+:ref:`real_time_rcu_offload` for the runtime parameters and
+Documentation/admin-guide/cpu-isolation.rst for the isolation model.
+
 ``CONFIG_TRACING`` (and tracing options)
 ----------------------------------------
 
@@ -300,8 +305,3 @@ establish and constrain the system's maximum latency.
 With that in mind, any incorrect real-time kernel configuration could cause a
 new maximum latency that shows up at the wrong time and is catastrophic for
 the real-time system's latency.
-
-References
-==========
-
-.. [1] See Documentation/admin-guide/kernel-parameters.rst
diff --git a/Documentation/core-api/real-time/runtime-tuning.rst b/Documentation/core-api/real-time/runtime-tuning.rst
new file mode 100644
index 0000000..32802e9
--- /dev/null
+++ b/Documentation/core-api/real-time/runtime-tuning.rst
@@ -0,0 +1,148 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _real_time_runtime_tuning:
+
+==============================
+Real-time runtime tuning
+==============================
+
+.. contents:: Table of Contents
+   :depth: 2
+   :local:
+
+Introduction
+============
+
+Kernel configuration options alone do not determine a real-time system's
+worst-case latency.  Integrators commonly rely on boot parameters and
+runtime tunables as well, to keep kernel housekeeping work away from
+latency-sensitive tasks.  This document describes those runtime options;
+the build-time options are covered in
+Documentation/core-api/real-time/kernel-configuration.rst.
+
+The parameters below complement the configuration options described in
+that document.  Some of them correspond to a configuration option; the
+configuration guide links to the relevant section here when necessary.
+Each parameter is documented in detail in
+Documentation/admin-guide/kernel-parameters.rst; the notes here focus on
+the aspects that matter for real-time latency.  Consider these options
+only when the workload suffers from the corresponding interference;
+leave them disabled otherwise, as each of them trades flexibility or
+power for a lower worst-case latency.
+
+The notes below cover CPU idle state limits, EFI runtime services, and
+RCU callback offloading.  CPU isolation and interrupt affinity are
+documented in Documentation/admin-guide/cpu-isolation.rst; this guide
+links to that document instead of duplicating its content.
+
+.. _real_time_cpu_idle_limits:
+
+CPU idle state limits
+=====================
+
+CPU idle states (C-states) allow the processor to enter low-power modes
+during periods of inactivity.  Very-low CPU idle states may require
+flushing the CPU caches and lowering or disabling the clocking.  This can
+lower power consumption, but it also increases the entry and exit latency
+from such states.
+
+While disabling ``CONFIG_CPU_IDLE`` eliminates cpuidle-related latencies,
+doing so can significantly impact hardware longevity, warranty, and
+thermal behavior.  Users should cap the maximum C-state to C1 instead.
+For ACPI platforms, this can be achieved by using the boot parameter::
+
+  processor.max_cstate=1
+
+On x86 systems using ``intel_idle``, the ``intel_idle.max_cstate=`` boot
+parameter sets the maximum C-state depth.  A value of 0 disables
+``intel_idle`` and falls back to ``acpi_idle``; it does not disable
+C-states.
+
+Higher C-states can be acceptable depending on the user workload's latency
+requirements.  For ACPI-based platforms, use the ``cpupower idle-info``
+command to inspect the available idle states.
+
+For more information, please see:
+
+- ``linux/tools/power/cpupower``
+- Documentation/admin-guide/pm/cpuidle.rst
+- Documentation/admin-guide/pm/index.rst
+
+.. _real_time_efi_runtime:
+
+EFI runtime services
+====================
+
+EFI is the standard boot and firmware interface for multiple architectures.
+EFI runtime services provide callback functions to be called from the kernel;
+e.g., as utilized by (``CONFIG_EFI_VARS*``) or (``CONFIG_RTC_DRV_EFI``).  For
+the former, the kernel calls into EFI to update the EFI variables.
+
+Calling into EFI means invoking firmware callbacks.  During such invocations,
+the system might not be able to react to interrupts and will thus not be able
+to perform a context switch.  This can cause significant latency spikes for
+the real-time system.
+
+``CONFIG_PREEMPT_RT`` enables ``CONFIG_EFI_DISABLE_RUNTIME`` by default.
+If that option is disabled at build time, the following boot parameter may
+be used to disable EFI runtime at boot up::
+
+  efi=noruntime
+
+Alternatively, confine EFI runtime service calls to a housekeeping CPU by
+restricting the ``efi_runtime`` workqueue CPU affinity.  For example, set that
+workqueue's affinity to CPU #0 and pin your RT tasks to a different CPU range.
+See Documentation/core-api/workqueue.rst.
+
+.. _real_time_cpu_isolation:
+
+CPU isolation
+=============
+
+CPU isolation and the parameters that control it, including
+``isolcpus=``, ``nohz_full=``, and ``irqaffinity=``, are documented in
+Documentation/admin-guide/cpu-isolation.rst.  That guide covers the
+housekeeping model, managed interrupts, and the limitations of CPU
+isolation; use it together with the build-time options in
+Documentation/core-api/real-time/kernel-configuration.rst.
+
+For example, on a four-CPU system, a common PREEMPT_RT setup is to use
+CPU 0 for housekeeping and CPUs 1-3 for latency-sensitive tasks::
+
+  isolcpus=1-3 rcu_nocbs=1-3 irqaffinity=0
+
+This is only a starting point; the CPU isolation documentation explains
+the full model and its limitations.
+
+.. _real_time_rcu_offload:
+
+RCU callback offloading
+=======================
+
+``CONFIG_RCU_NOCB_CPU`` in
+Documentation/core-api/real-time/kernel-configuration.rst enables support
+for offloading RCU callback invocation from selected CPUs to per-CPU
+``rcuo`` kthreads.  The offload is selected with ``rcu_nocbs=``, implied
+by ``nohz_full=``, or enabled for all CPUs by
+``CONFIG_RCU_NOCB_CPU_DEFAULT_ALL`` when neither parameter is given.
+
+``rcu_nocbs[=cpu-list]``
+  Offload RCU callback invocation from the listed CPUs to the
+  corresponding ``rcuo`` kthread, which can run on a housekeeping CPU.
+  This reduces callback-processing jitter on the CPU that enqueued them.
+  On a non-real-time kernel this also moves invocation out of softirq
+  context; with PREEMPT_RT, callbacks already run in kthread context
+  because ``rcutree.use_softirq`` is false, and the offload only changes
+  where they run.  If the parameter is given without a CPU list, no CPU
+  is offloaded at boot; the mode can still be toggled at runtime through
+  cpusets.  The parameter takes precedence over
+  ``CONFIG_RCU_NOCB_CPU_DEFAULT_ALL``.
+
+``rcu_nocb_poll``
+  Make the ``rcuo`` kthreads poll for callbacks instead of requiring the
+  offloaded CPUs to wake them.  This removes the wakeup from ``call_rcu()``
+  when the callback list was empty, shortening the time spent in its
+  IRQ-disabled critical section; the benefit is likely small except on
+  small systems.  However, the kthreads poll every jiffy, so callback and
+  grace-period processing can be delayed by up to one jiffy, and polling
+  also increases power consumption.
-- 
2.54.0

