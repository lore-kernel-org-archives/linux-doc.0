Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441505;
	b=FKuAiU675qHGIMyWsYNdD6yBWqJaw4Socasd2ZqJxZROm/3RlBX91ccv47W9t5PdUm+B
	 BiGHmEYWbmP3VlwpbM3ZQ0QYSMuk9ypwYdbMFyrjrWKZYZwsUD/ExtYCj3WX2vPQazJWY
	 wKRTTsZe67LNgBork01zIweTXXS28UdU/gOnLY5Ki5OME5+68zwfBKG7vxhD3WjC5G5YM
	 nz4Q1wybfZaViaxsCTpRB/LcgGSTQgOYpt3Lo7DVB9dsHffcqltYCZfaJnZUzjRaZqpA7
	 gxZvEd7icdufeLUyWRO0l4wihFn0JRRZ6LukUH5VYHGuxNQWrHC6ow5J+cAUBgBj0Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
	b=kIRuTV3pJr9Hvq91aYE4MQuiHt3Zj0498uxLBaAyAICS8Q+JSv3PvKauqc+sDuFW4MhU
	 YqDR2I8j9KjrjQ5h/9zYYJ8oiQ21eq5+QgrLzyLcN1y6HGouRN29iHCke5Ey1ALJExP1z
	 R8RaxipdNeG7hxRdhCEWx0gdakTbNOhgdwCWc7AxxLnexnM8DH0LBq36Z5AMoO5ViOvNU
	 v5n2+f3uB8E92e4TQbh7qoegKnEGURXduMfYWiKEYMLpHrLGTNzbGZw7hQj95OXsw+Mfy
	 K2FPgQecJp3M3buDYuVCsYFo0B8RC8HszSrrAuim/ge8BZonuxNBrbaJCfj+RBvACHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG+6LUgg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A1B606A682
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A1B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG+6LUgg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so45868285e9.2
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 23:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441503; x=1799046303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=XG+6LUggIhk6jH5Lp5F0HN+RYlDsoVZgGL6JVlzkAF2bDr/eiNDbYdPNygaMzeqhsd
         47TjuKph4b5kvmp+OA/nTSY3ZNGXM0+/aVma+8M588lY+OTq7pfGUUN0euA53vQ3YZep
         NvlCWSlR5qC66qu0P+O+yKvWtkDrkzZDLwGlryLMtqbdntWYZlFK3qPc8KqXbUYVxakQ
         gaxAOhnvjZRInK6v/zTaX12lmcixvZqr9Lx2MeGwsBABo7zkvM5eYx4leOeaddHB7D1A
         rE9hlCtR2cluM/3PeDRKMv8IicxWlBf2Cysf+++NcB4r614yc9E7JzENOPaN7q42uFq9
         5Ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441503; x=1799046303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zL/Dt64UWec2QvUtHMX4doykW1XIdcbglS6LaRPxW9Q=;
        b=zO15LL3vMeNQ+vhxuiucLokqOTNa6msIKR6VD7tZvja9j6YDfSQHEH57GIO+k4R6er
         m6UKWF7wr8g7pHOGIE5PX2iDfCiGuhHp352gBoUWaQDxkOXtsYyP0Hfn2JZJn5hemxWi
         j0jctubAPWupdSjBrNXCewdI2bt35KS6CfV0DMPCIqi9RUlFUnqvKTT3XYm4oemxU9fa
         fiPOakX6Fq+L0S7LaUKqlcrSwbAgE7v2U9QOTXlElnVgYaJjCSKV0eRQJxn1CYu8AhSB
         uy+SKWK74OUUdP6k2dfEw/Xd8TwaG0KmziBC7YxmI7fYnFpcPrHOsm5OAhDlwz+gjG5U
         WHIg==
X-Forwarded-Encrypted: i=1; AL+hErFD4NXFgYvSE9/3XDjsaR85a9ajHrAiElBQuovTzbZJICYXxTWVm3k5d6pK9q+/nL/V2ApUP61i1E8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvcnoGtcnGBulbJa4OxI0C+LZveNdbrOVJnguwqUvCirrQt/iy
	ssFR6SdiaUQCpgWwzY2grpGd8szeI5DaoITQ8aTkPZfX4qcnDresBwFX
X-Gm-Gg: AZFdTZesXzRpZTVeKD0xk/1roFCVtMaOD+Xe+Pyw8K14WgiwjnxgGn9SVLE8L8KTCex
	gtEuINGx7OnNU6OyJ4ev+WpCEzcf2Jjrz921wvN/fT2f0icCYB8E7fgkXiFIYGoiF8QBs94jCg6
	697Nsd030Zx0/a2TzUPjtZ1pGTq01VOZje3s+R2BhHAGviGvbrKqWLG4EB3TogCxAZ1TDhLDS6W
	blLNdFCLdYwc2YkC5L/iSZdr7Cq3sIjh3AvnN4w++nR9aCJEhJK44OQoSmqp1aVyJFfWYXpIm7R
	Pmmk+qYfasTfgwTNohux9luK1mfmPk2jjGusNv33zu99J7npAsorf6s2C2YnuDoX80DFsechwBA
	+8c6lz7AQ4I8sBf19PgLJLNGqNU+Z1w+CV6qfLKrcHHmooqviYRRZMBJBfO1oxA6Gwby4mrt5Cn
	BsKjpKfC0Gmh5p3vDgd2x78CkgKhHkIzDg6ju6ZZYFnnSPlgaFKUImXwNXC15FBngh4TuIE+n1T
	n8jIV1qyLk1+hkdRaNDBPZN1vWkDgEdMFtVSOut6vEVeuJwa+dXgPB/VskSrTKm7w1CdvENHuET
	BgtJYhIyMjAE5Y6azk8hD2PfDL86lKHZTujK2nXACN7Z8Su4CzohezA97ELJX3kXLZW/C5c/ARV
	LcCcQ+Gh/zMIKJA==
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr287285085e9.15.1798441503115;
        Sun, 27 Dec 2026 23:05:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 4/5] KVM: arm64: timer: Add KUnit tests for timer helpers
Date: Mon, 28 Dec 2026 12:04:15 +0500
Message-ID: <01d16e7f43f0c775ef51b5ef1a318d7f8812b858.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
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

Test the boundaries of the two helpers that far away deadlines rely on:
kvm_counter_cycles_to_ns() on both sides of the cyc2ns() overflow, when
it saturates and when a cycle is shorter than a nanosecond, and
timer_hw_cval() for expired deadlines and for deadlines just below, at
and far beyond 2^63 counts ahead.

Require KUNIT=y: arm64 KVM, and so arch_timer.o, is built into vmlinux,
and a bool depending on KUNIT alone could be set with KUNIT=m.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/Kconfig      | 12 +++++++
 arch/arm64/kvm/arch_timer.c | 68 +++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea08..85ef29f 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -57,6 +57,18 @@ config PTDUMP_STAGE2_DEBUGFS
 
 	  If in doubt, say N.
 
+config KVM_ARM_TIMER_KUNIT_TEST
+	bool "KUnit tests for KVM arm64 timers" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Test conversion of guest timer cycle deltas to nanoseconds, including
+	  overflow boundaries and saturation, and the hardware CVAL translation
+	  for AmpereOne erratum AC04_CPU_14.
+
+	  This is intended for developers testing KVM timer changes.
+	  If unsure, say N.
+
 config NVHE_EL2_DEBUG
 	bool "Debug mode for non-VHE EL2 object"
 	default n
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 315d112..6c20ce2 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -21,6 +21,10 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+#include <kunit/test.h>
+#endif
+
 #include "trace.h"
 
 static struct timecounter *timecounter;
@@ -1836,3 +1840,67 @@ int kvm_vm_ioctl_set_counter_offset(struct kvm *kvm,
 
 	return ret;
 }
+
+#if IS_ENABLED(CONFIG_KVM_ARM_TIMER_KUNIT_TEST)
+static void kvm_timer_cycles_to_ns_test(struct kunit *test)
+{
+	/* 2 ns per cycle */
+	struct cyclecounter cc = { .mult = BIT(31), .shift = 30 };
+	struct timecounter tc = { .cc = &cc, .mask = BIT_ULL(30) - 1 };
+	struct arch_timer_context ctx = {};
+	u64 max = div_u64(U64_MAX - tc.mask, cc.mult);
+
+	/* cyc2ns() up to its overflow point, the wide multiplication after it */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, max), 2ULL);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max, &tc, max), max * 2);
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, max + 1, &tc, max),
+			(max + 1) * 2);
+	/* Saturated, so that it can be added to the current time */
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, U64_MAX, &tc, max),
+			(u64)KTIME_MAX / 2);
+
+	/* 1/8 ns per cycle: an unexpired timer is never 0 ns away */
+	cc.mult = 1;
+	cc.shift = 3;
+	tc.mask = 7;
+	ctx.ns_frac = 0;
+	KUNIT_EXPECT_EQ(test, kvm_counter_cycles_to_ns(&ctx, 1, &tc, U64_MAX), 1ULL);
+}
+
+static void kvm_timer_hw_cval_test(struct kunit *test)
+{
+	static const struct {
+		u64 cval, now, hw;
+	} cases[] = {
+		/* Expired: the counter */
+		{ 100, 100, 100 },
+		{ 0, BIT_ULL(63), BIT_ULL(63) },
+		/* Less than 2^63 counts ahead: the guest's CVAL */
+		{ 101, 100, 101 },
+		{ 100 + BIT_ULL(63) - 1, 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, U64_MAX - 1, U64_MAX },
+		/* 2^63 or more counts ahead: counter + 2^63 - 1 */
+		{ 100 + BIT_ULL(63), 100, 100 + BIT_ULL(63) - 1 },
+		{ U64_MAX, 0, BIT_ULL(63) - 1 },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++)
+		KUNIT_EXPECT_EQ_MSG(test, timer_hw_cval(cases[i].cval, cases[i].now),
+				    cases[i].hw, "cval %#llx now %#llx",
+				    cases[i].cval, cases[i].now);
+}
+
+static struct kunit_case kvm_timer_test_cases[] = {
+	KUNIT_CASE(kvm_timer_cycles_to_ns_test),
+	KUNIT_CASE(kvm_timer_hw_cval_test),
+	{}
+};
+
+static struct kunit_suite kvm_timer_test_suite = {
+	.name = "kvm-arm64-timer",
+	.test_cases = kvm_timer_test_cases,
+};
+
+kunit_test_suite(kvm_timer_test_suite);
+#endif /* CONFIG_KVM_ARM_TIMER_KUNIT_TEST */
-- 
2.43.0

