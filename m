Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873929;
	b=WN4cha4JPSafNqFuNyaO4JcZEnSLjXzgxVXD72QR7P3xrn5TCtQ1i0JvOU1THWE/A7QH
	 SScE5T+7tby9dVB4m3Uu8iWlGewxXlpnqLAHi1pCzXtJG0aiV3oXhfbvVewi1300df6RH
	 KkAGeTeHWZf/NpAEOJXhVRfSUYVxCeLLbRo3OTV+uPocXd4OW9JbDrgJPYgI6+BrH+MLJ
	 kD3XmTH9TR+Fs8njiyAnHQ0aKREHFk1A31mOgFpIL2adMmYDqs97OQmnbrSx5ZTdq1GqG
	 5z7gGN6qUtQkKUKXcawkQp8jZTmzEFX66fcl/MibZs/KKOTtcx2ii7IiE7YmtRQMtOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
	b=TyMnSv4E9IcHq75Uri0rNd+LDShmEZk38foGU/J87RuT/Q7/X8FzIGpX27xrfS+wWJak
	 iVJB1zI3hkoN5KxbHuEwJ2WZdDv7FeDwvMBd8ztw3sz7MyXVwFeqeLs2cE7MK30/0WIJL
	 AKnUph0EbEHT0n/l4uqDGC+4+gFOjOGQdBbWW+ypm0Xw9VgguTQ2jeEEV1lguruHonpiK
	 G+/QshVCUphAnAQ/qB+26xKQXRVCAO/ONP7f8ylctUpki4oPLrn/fTgDUbt/2ZzI5ObZZ
	 wBzCC7c6g58WY6g3zfXNPE9X924TAy4D0FJ3caEpcfeVQR6EkBQi7VUbPfM06Cfam0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF6gNzqZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3BE606A31F
	for <linux-doc@vger.kernel.org>; Sat,  2 Jan 2027 07:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D3BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gF6gNzqZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so63577565e9.2
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 23:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873928; x=1799478728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
        b=gF6gNzqZ7wsPWIik5iMNZpYLrSGF4P0FcEwFG6QOzOi0YIn0HlsY6fjDK8zpXexzqj
         7499YzG1oxDPV522fEfQE2YmYpF6nUxcyw48ZJY4b0imsl4y/3eMIoIogfq1cOI/RK/f
         6/f6SvDxJj5QsItAHjrJUjKRF5N9zqZYjY43Tj3k2f/1XYob+sj6kz3KzOE2O6ciL7L2
         G4eQk/2mkrZWuvMn3hAzFwftlQCHU/oNuF/Mob+N9Au2VqTdXih9ANOuzwxn6ea/c0kB
         SKnBVXebVJa0AF4m/a+8oe6uGoUnseBHmFxUf2cjbV/YfHN+NBpCyea977O/F0/cCj4L
         DDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873928; x=1799478728;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
        b=tuMDrDEc40D6OZizmwgwtExpn8obYz8LmPnqGF/OvSoSBg4jyh0VdUcmWQi6Pyye1D
         RHRXNBoz4vc5rpoHdIJiPH/NxuuytRYpf9liszBzZ5NNXaiPeYLT+UB1D7999pGpz1va
         ztm8RYBRBbB1TX0YNy+O0jm+ztBxL5tsDHO5bk9UkuRNZBm/LFmINZARvpyi8r5tIAkv
         pt67C3EXeChxhWc8rFdnYd4t1GjxqYgLDxBCGQ/ECASafhdD53+LoVWyi+K0ebP5tv+I
         hrZVgjXgo2VqwyTo9t6Qp0QB1MR3+T/cjuPVXKyGRLydup45AgmWNXu7PBc/Wqh1mrKI
         1u8Q==
X-Forwarded-Encrypted: i=1; AL+hErFbQ6HhopXjWafzxlkTxwVO5H5rDkY4uGdaORf+Ra2XZxUYMYrX9tt35jFvIkE7zR5sx3GYUBVyNZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0BZlafycIfkkG2x5sxjVEzig6Xq4ArVjtFVDx7x5RqbJ5bqoU
	oednsuQThm68JiDhNFTM5MwbRQ42cbD/p4iS4UX+86av41WGDQMjzOaf
X-Gm-Gg: AZFdTZe56Pn5AdKeBtgk4NO6pyyFrz/3gTuUYj8zuGnYduFtTd9LQxVZdJY7P+z+o/L
	U7Tzz1nggHW1Y3EKfbdAKo5nZneJJAy0I1xsfHpvPLIFNSLiNJQumen5gieoNGesVg3csfLxnT5
	Hk6JEIuw4JWMwk6005ACu2rezETDUth/f9Y/S4YBrocDwcgCPFxbad4388H3cgj1vCIfTPr2uE4
	byk01ZkqUpMX+eW6FYyk+DGEhYsyBXE0SGXmMWD5sQJOfxxmvO4Npdmboya2qc/flxARrY5778Q
	p9APkIj2PE0OpbcNsz+iKc9jVRnSIZhdgYt/mswiNwI3J34cIoK7urVtwmyfrPu30vTE3jsXdWk
	GfoRpkkeVlVNnyLb6UYVbnWO/zF/w5Xtrqz2dDuSlslWxfZaCKz60OhSRDZkvBEtsMbn9/KrKWZ
	Y7f3pxmya7pBP3Li6TxxPoEQLCOfOquN1uBS9FQOolKmC98rZtPX2Ve1jGtGZRMAWHW0fL6aDaU
	vmW0A71n091FX48BqfC30pSUdFiYAghQm0tSHMCEdYPJbJI8cWhwNjEvo2Hfv3zJ7p1qYav7wXy
	FI3M3W6VwtO+ybL6PIWx8U6LAjmS5eNiUog87CrTv/ZsBXkf9CTsOxJRMn9EEeMW22yU2oWVBrO
	SJfASJtNimcFN8Q==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr484609845e9.31.1798873927263;
        Fri, 01 Jan 2027 23:12:07 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:06 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 0/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 12:11:54 +0500
Message-ID: <20270102071158.347246-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 are affected by erratum AC04_CPU_14:
when a timer compare value is at least 2^63 counts away from the
counter, the timer condition can be inverted. An enabled virtual timer
with CVAL set to all ones can therefore assert ISTATUS and deliver an
interrupt that does not clear, which can leave the guest stalled. Such
a CVAL is a valid deadline that any guest may program, and the
architecture requires that the timer does not fire before it.

KVM already emulates the timers for a broken CNTVOFF_EL2 and for a
missing CNTPOFF_EL2: the registers trap, the vCPU holds the guest's
CVAL, and the hardware gets a value derived from it. Patch 2 forces
that emulation on the affected CPUs, with a zero offset too and for any
host mode, and adds the only new logic: a limit on the distance between
the CVAL given to the hardware and the counter, in timer_apply_offset().
As for the broken CNTVOFF_EL2, a guest hypervisor leaves the erratum to
L0.

Patch 1 is a separate fix: kvm_counter_compute_delta() can return 0,
which means expired, for a timer that is far from its deadline, and the
workaround relies on it for every trapped CTL read. Patch 3 lets the
host emulate the virtual timer registers of protected guests, as it
does for the physical timer. Patch 4 adds a selftest for deadlines 2^63
counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR (TCG
checks the behaviour, not the timing or the performance):

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected nVHE mode, and the plain and protected WFI tests
   reproduce the all-ones deadline failure.
 - With the series, arch_timer, arch_timer_edge_cases (including the new
   far-deadline check) and the WFI tests pass in VHE, nested (VHE+NV2),
   nVHE, protected nVHE and protected hVHE. hello_el2 passes in nested
   mode, and both protected modes pass the protected WFI test.
 - With correct timers, the same tests pass in VHE and protected nVHE,
   with the AmpereOne MIDR (workaround active) and with a stock CPU
   (workaround inactive).

The QEMU change and the protected-guest WFI test are available on
request.

Architecture details (trap priorities, register fields and encodings)
were first confirmed with Arm's "The Architecture Speaks" chatbot
(https://support.arm.com/architectures/tools/the-architecture-speaks)
and then reviewed by me against the Arm ARM (DDI 0487 N.a).

The series applies on top of 87b69755cfd3.

Changes since v3:

 - Patch 1: do the conversion in 128 bits so that it cannot wrap, as
   suggested by Marc, instead of special-casing a zero result.
 - Read each timer offset once in timer_set_traps() and
   __timer_enable_traps(), so that the timer and counter trap bits come
   from the same value.
 - Fix the comments and the Kconfig help about what AC04_CPU_14 traps:
   the counter is also trapped with a non-zero offset, as for a broken
   CNTVOFF_EL2.
 - Saturate the value given to the hardware to all ones when adding the
   distance to the counter would wrap, as in the other path.
 - Selftest: also run the far-deadline check in a VM whose counter
   offsets are set to zero with KVM_ARM_SET_COUNTER_OFFSET. The virtual
   offset is not zero by default.
 - Selftest: skip the far-deadline check if CVAL is narrower than 64
   bits, which the architecture permits for a narrower counter.

Changes since v2:

 - Reuse the broken CNTVOFF_EL2 and missing CNTPOFF_EL2 emulation as it
   is, forced on the affected CPUs and also with a zero offset, instead
   of a separate code path. This is one patch, and has no host mode
   restriction (nVHE is covered too). The counter is trapped with an
   offset only, as before.
 - Drop the handling of missing FEAT_ECV: these CPUs always have it.
 - Do not apply the workaround in a guest hypervisor: only match CPUs
   that implement both FEAT_VHE and FEAT_E2H0, so that L0 alone handles
   the erratum.
 - pKVM: do not emulate the registers in EL2, let the host do it as for
   the physical timer. With the erratum, EL2 no longer writes its own
   copy of the vtimer state back to the hardware.
 - Drop the KUnit test and use counter values valid for any counter
   width in the selftest.
 - Replace the patch that made the cycles to ns conversion overflow safe
   with a smaller one: do not return 0 when the conversion wraps for a
   far away deadline.

Changes since v1:

 - Add a Fixes tag to the cycle-to-nanosecond conversion fix.
 - Remove the AArch32 virtual timer register additions and correct the
   hardware CVAL translation when the CNTVOFF workaround is active.
 - Handle the virtual timer accesses of protected guests in EL2 rather
   than forwarding them to the host, in a separate patch.
 - Require KUNIT=y and make the KUnit tests table-driven boundary
   checks.
 - Replace the far-deadline and nested selftests with one short check
   in arch_timer_edge_cases that does not wait.
 - Update the testing results.

v3: https://lore.kernel.org/kvmarm/20261230091347.346701-1-haseebashraf091@gmail.com/
v2: https://lore.kernel.org/kvmarm/cover.1798440271.git.haseeb.ashraf@siemens.com/
v1: https://lore.kernel.org/kvmarm/cover.1796901286.git.haseeb.ashraf@siemens.com/

Haseeb Ashraf (4):
  KVM: arm64: timer: Don't report an unexpired timer as expired
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Let the host emulate the vtimer registers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 ++++
 arch/arm64/kernel/cpu_errata.c                |  34 ++++++
 arch/arm64/kvm/arch_timer.c                   |  70 ++++++++---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |   9 ++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |   3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |  12 +-
 arch/arm64/kvm/hyp/vhe/switch.c               |   8 +-
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  62 +++++++++-
 .../kvm/arm64/arch_timer_edge_cases.c         | 114 ++++++++++++++++--
 11 files changed, 302 insertions(+), 34 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

