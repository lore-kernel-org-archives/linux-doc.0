Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526180;
	b=1FJ64XZ2/rU3SfpeWsWLS76ATEf1K0kXR5NVn72FeicdtM4wNMezl0QQ9dYBwRQCBM+Y
	 F5t0wcnqOV6UjKbUBM4TXjbtAHvg+KHWHk8qX9/JoJWpj4wrd7uLEXqNPMuNotHCmgl4i
	 hjT5puWiJ1fGYY/PeNOJJvejWKCfVKGZxY7TCznaizMv1ja+E24YlM/aK1ujka1QRtw5s
	 w0JmIWcbbVg+gdSW0Ex2TOzSRRBKa8Uke6HkMzjzAp+q4P3GJKZAwetEyqZ+cdrbXfURg
	 vE70xBK1AQZEafSl55LL7j6AVkbpETQR/Dd2QWwJ7bAWQfnvNt/3o9IzWg9DqX+C7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526180;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eCBKC/BCW/VloBzvdI0iX7r6Gbu4jIzeA1N8YVOSBwM=;
	b=cfN3M7JmJGC1dglGAuqqSldafZPJFOcp9oeDf62VEPxHFLPkvT3thD0hLLwesaCTFu9y
	 K4jhIAbxQDZ4Iuc2ArgsBfAXlixH76nk62FKUz923x0jhCTrr5b6Agz68pZbJUfM7VzLw
	 nWAUy+5fhQHeF9Gdrvuel+Zsebz2UhialiPMeB5UiM7Bb2raVcDtCvaek2NeOloJeaJo4
	 9TGp4okE+Hvimh92IlIQGNHaF70A8ct7uwbl32J/d5yYeB3BiGVF4xM9yBy+fQjXDOcZo
	 Csg08giCETutU53B9P+Dan/hfKeaWjEVlA50L/NKntc7mXuEru2KeTvVvpCMvON4c5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4F2606A683
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 06:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4F2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so2688656b3a.2
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 22:36:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526179; x=1799130979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCBKC/BCW/VloBzvdI0iX7r6Gbu4jIzeA1N8YVOSBwM=;
        b=J0YDBEtg2JHwvEEyJnR7sFEiTKJbDIyp+k86JpHPIOUaKD2+QJPj0kBH3ab7hOXRdS
         6yLEDkZfW4vlkHHJ3f0Z+xhfkpd64TR9UQ4O/hvKuxqIr/XdfqKQBH6usEAm+OmyCtXK
         u5uuhDGM7F7JSdayigkcs9eijKc0fPKiCACcl9COHULRza0DUfA+S34HJBYd4oRVYDnG
         ThEuxtrwKBn9tPUt5MJBgl22+uQz3DsiGHzvZXDpVHhsjUcs9MfwA9FVqwBMRQq8a+Oh
         BjICyhxF5i8bIkUJCHhktZkjTeKSnUR9G18j5n/u6It7+aRJUQ+6KIWH1Zo45xqH1Zcp
         rJFw==
X-Forwarded-Encrypted: i=1; AL+hErEdpXq32ezhUkJWYoSs52DdsoxXsFDWUefhoH0igDrdc5A0JHmztQMAxSsdqhKrBiuWe/7CA5DSzXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyRybbHeOTTFA2dFTftz25h/xOORC+5/eirLE65OotYA6k2Xgh
	q87faefaI/fad6ueLZ/M0Dxm1tWoCr8S6xCCkIVuu+PHFDuk+E/Xc+gg
X-Gm-Gg: AZFdTZd3uYdxcs0JUu6XDr5aB6Om/QmxUTMVaOjMEvM1nvDmxpoea2dK9vO1iaUci0u
	xuveJz51oq+bsYjq6R+pzLF/u4rTEXJwNGs+y6lAum8FDoxR/un7VWDbECNYQ+DtmHm3WJR5ao/
	LLl0y8qcGM9AK9WO+joXoi1HuNtoZsKhsjVDFthozVyGzD1UbOmVmOPjpkyvP8Jqh7dIEADWyUH
	Zbr/lrWn3KhSecPQrcF0opdLgJ17GRTF99T2afireaJ6pCrsU/1vVhxgJ8JxOroM/VBVroIma94
	Z3NQmBDRTePRApIzPA5bSzDfa0bPwaExMBC9NzcHpXQ+nzqBi827EgqXZy4yQj+9Yj5G8jmmjTx
	3hbeZ3bsOe1Y8jqD4M85tdk8AgoWNZ/MAaukIrM6eIZtsFnWBNG0/ZKx163oXlFC/cQnIqnffS5
	Ag61JuLiXuuGb+PvD6lKl8UfQyh2Z8yfkPKjXGjDLaaDwpa3xLF03MFhPZcQYgva8XSI2YPkDfL
	mx5S34mrh9wYA0g8CRYbJtk/gHqkO02A2bSdML8TNMjrk0/bzlKgp6qDwQ8Rk6BtdU7j9RB+Bbu
	MVUKs002wjmPPDTWknC/tj5UXgfUawZUthgYokoNLp//NJe+QZgzr9Ft3vcbd6Ox9LCjoPw7Zfr
	j
X-Received: by 2002:a05:6a00:2d04:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8f274d89399mr16481569b3a.35.1798526178933;
        Mon, 28 Dec 2026 22:36:18 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:18 -0800 (PST)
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
Subject: [PATCH v4 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Tue, 29 Dec 2026 14:36:00 +0800
Message-Id: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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

This v4 series addresses all 33 confirmed findings reported by sashiko-bot
on v3 plus 7 additional issues caught by our upgraded per-patch blind
multi-domain review pipeline:

- Patch 1 (watchdog touch budget): reset hrtimer_interrupts_missed on
  touch-state reset, avoid persisting missed-adjusted consec on rejection,
  preserve buddy monotonicity without fast-forwarding, fix buddy_grace
  progress tracking, and close buddy hotplug RMW races with per-CPU check
  locking and buddy-check disable before hrtimer_cancel().
- Patch 2 (arm64 paravirt PV_TIME_ST): widen burst run-time gate for
  timer jitter, refresh baseline at 1Hz during normal execution without
  latching on cumulative steal, cap thresh_ns against rcu_cpu_stall_timeout,
  align with x86 per-vCPU guest-paused semantics, drop unused export, and
  define arm64_pv_steal_thresh_ns() before use for CONFIG_KUNIT=n builds.
- Patch 3 (WDOG_STOP_ON_PANIC / sbsa_gwdt): publish WDOG_HW_RUNNING
  before wdd->ops->start() (clearing on error) to close the cold-start
  panic race window.
- Patch 4 (cpu/hotplug AP stall): pass explicit ap_thread selector into
  wait_for_ap_thread() so parked st->thread is not dumped when AP is still
  in idle.
- Patch 5 (arm_pmuv3 cycle counter reservation): fix signed-to-unsigned
  cpu >= nr_cpu_ids bug killing cpu < 0 path, fix partial-NMI PMU check,
  avoid stale hw.idx in chained-counter validation, replace sticky global
  fallback flag with per-CPU state, serialize reconfigure/cpumask readers
  locklessly via release/acquire counters, and add O(1) fast paths.
- Patch 6 (cross-CPU idle diagnostics & nohz_full heartbeat): switch
  monitor to unbound system_dfl_long_wq and unpinned mod_timer(), sample
  jiffies inside mon->lock, return int (-EINVAL/-EBUSY) with kernel-doc,
  validate !cpu_possible(cpu) across all APIs, document hotplug lock
  ordering, and tighten EXPORT_SYMBOL_GPL hygiene.
- Patch 7 (KUnit & LKDTM tests): use local_irq_disable() in
  lkdtm_HARDLOCKUP_WFI() to preserve pseudo-NMI, eliminate all
  migrate_disable() + cpus_read_lock() ABBA deadlocks via
  smp_call_function_single() kicks and proper lock ordering, add mutex +
  msleep_interruptible() in lkdtm_NOHZ_HB_STALL(), and align commit
  message count (11 KUnit cases).

Verified on arm64 (CONFIG_KUNIT=y, CONFIG_KUNIT=n, and
CONFIG_HARDLOCKUP_DETECTOR_PERF=y: 0 errors, 0 warnings), QEMU KUnit
11/11 PASS, checkpatch 0 errors, and per-patch blind review 7/7 APPROVED.

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  48 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  33 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 +
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |  11 +
 arch/arm64/kernel/paravirt.c                  | 287 ++++++-
 drivers/misc/lkdtm/bugs.c                     | 166 +++++
 drivers/perf/arm_pmu.c                        |  36 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      |  86 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              |  76 ++
 drivers/watchdog/watchdog_dev.c               |  10 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  52 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/watchdog.h                      |  30 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 132 +++-
 kernel/watchdog.c                             | 698 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 479 ++++++++++++
 kernel/watchdog_perf.c                        | 119 ++-
 lib/Kconfig.debug                             |  15 +
 26 files changed, 2282 insertions(+), 78 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c

-- 
2.32.0

