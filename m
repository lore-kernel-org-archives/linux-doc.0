Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873955;
	b=PKykf6TyMzdrKlqc8dFmCpet9akVG6fSgQtirFyAq8EbVMW52OS0rd70g9umpWnkzYvO
	 Mf7PgGlInaOyr0gDZtb4QU6i2NSiaOJ3YdNYaDouUHBI1PkAs2Edy0w8U+SF2uUwJLynW
	 zMloQTeExLQ8jHkEUmm7zyhiVjfHQfXyOcijlkxSEIFK/06vMnovRW/If/yVAgb1jvNKP
	 HkCRadVF6+EbrNQLDvx8XRMQqYLWT3KAYVk74gYrMJ90CBYDvL6zhsjoiCBrtDsU1l0kY
	 6KXdEUITi7DYW5oXbQ3MYQWKafPQHT97r6+/mi1H4NMmx100bxm23vn8eoZG+VmZxRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CqYDTf+MHSGGE354uAa/aLTxaRNUZlhEGH4uk9uz6J8=;
	b=EdrOPUBl9/2dTFFDFyP1fNngiWi15zK2p0iUBmP2Rqv9e3Y2Db/PBMXofrhGgAUekOIJ
	 Ah3jD6dk8jhIC0cjyQRpL8MaEHqh7LsZXR8DcvxpRIXOHKAKldGqlgCub6WQWlEOcelhG
	 Hl+M2cFtx9hszkHbnMMHqTkzx1WR/MT4yyZwXjH6VAlA5znEWYPYtXVZFMr1amum3Groz
	 Nm3RhsP71kXCV3KkDWddLhtLrnNwgFLGlpoV+fYEJs796tT4ciT3OglQLNWMHSf9RxFa8
	 YlH8Gp/Ck1QiC90xUNQt0gPsDNn2UQLR+yuYYSWd+ZRdwpinAZs4XyhRaj09L+JwmPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHy9f9mF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23948606A684
	for <linux-doc@vger.kernel.org>; Sat,  2 Jan 2027 07:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23948606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rHy9f9mF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so83251425e9.1
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 23:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873953; x=1799478753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqYDTf+MHSGGE354uAa/aLTxaRNUZlhEGH4uk9uz6J8=;
        b=rHy9f9mFAD3J/rqS0oiQtodtH+f7CbJa5GEhwT6S7SA4wmTEu3LMaTzOL3+AsW62e4
         bmyOgLeaJTH9VpGhgESxGn3dpz/ZEyTkfg/cLrovJcAURNSWPOvMCeKWcQSI5tuLdNZv
         1PAUDp/w+C+IrlY0zadrNJHA17b9QBzoXlltuOP1qgNetM0GEDOZ9d/AT81GbrS10sV/
         NZVqbLgSKRJTNg0VfyPx3puxmJEhWYT+xqgK7m0Yfy7Pkw4T4gfMPX1Sro4I6/NTNi4F
         TNZx4+XhdMOiHaKaAF0OWqX5WIIIxFq2KcqEpuqq2jI/JtsNh8rlaeg6mCvIuaSJrQIG
         /ydw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873953; x=1799478753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CqYDTf+MHSGGE354uAa/aLTxaRNUZlhEGH4uk9uz6J8=;
        b=onn18XLir3pAKDDcxXNbwSfwgqxlKNh1kp5Qa9f6yFB9xOqcbNH1htVEyKw3zlZhda
         TOPD3pfTXQI/RAfLc4HVX5CmC8Adc9+0lXALuHmriHz2XcUgdV89yJVlIduI2puXAVTq
         12E6eJQC86dlu1zldvO4z7+AzZXf+ZvKcPRqVG7sHS8PJmOdQl5Un+HREOCQo86NpeDU
         r1721YQdKgdjBL2Q+NR75jyBaI9WEX2W/+mXSITqPB0a3OHTFfKuRJW8yI23h6taXIZ7
         OtFeqbySUSAN6qg45IBAgu/3FTAoYdRo9i0EV0g2H/hRYpA8Y0JBu2PyoXVeTBjMje2U
         NCSw==
X-Forwarded-Encrypted: i=1; AL+hErEF5WBVNOjvtNB26rDBImA41Kgbg7YXPjEXWgmPTCk4X3vIneCYd0q2YbbvtenvyYu4jtmddU+UlLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4SP95yUdIyZmk0+DtbikhTibo6Qu8HA4JalMaXZjyoFwGVMbB
	5JCJGjqgFVWqsU2p2EjW4HQ145zaMTl5SHVSzBpY0XRLtq8/ZtD/Lg2w
X-Gm-Gg: AZFdTZdV8wvcuLEC2wwvx4trQuQmBpahorU35mzERElg/g+Qm/atub0/omyAB0aXos1
	rKWOh/QiLql+0Xgde8LIOCON9N7LErjN+pC5DvuyruPlUMadijaaqhzsJ3Vq73P+SQIRJQ6VepW
	pe8stxC7y6uX6g88V32SeCIlkYd9UUcw2lvyyCdnsJx5cr+nVK4AAYBL/8fZcYdKTnX2F2xHkdJ
	BQ1LKaWFThoaVLGkSUIbuGUSdu/KcUX6VncCa/giU29fAql2hUy0Us37SzqaADLe0lkypuqVOP2
	nuvP0hwJfXNREEKt3Qp5ZAaWNuuipYcnpuIhP6055lCPYMhaXnRjXzYO88rznawNRY6jGx/FNKL
	Z1lF2u4klrr7qYoEpP99mz14CNsCHd1XWgnfeit+yh1lfJoHO4w7UjmOCYlIQWD78rd5AwH7tO2
	oblUqtKmjPkfXvgmQ2Ft0IW818fJBQu/rXX8NzHaFC7GzIz+RQf4nIPs5P+8GvdzDve/O/woXMN
	ryzJ/5S+h/73sC1c49rr38CpbDgtAG0acTjMy+IfeCxz7HcVbeAmxSmJhsfQwq5/7/ZV8qusnkl
	q+DtZta1rvWbhg5i9eZwlplG8O76eKIJ78sFNaU9EReLJ4IwYJVifxmzJgXEB3zRkrqIxsc8BqY
	NqkRuYzz6w2+rWTI=
X-Received: by 2002:a05:600c:3111:b0:4bf:4458:fe7f with SMTP id 5b1f17b1804b1-4bf4459027dmr141531725e9.3.1798873953435;
        Fri, 01 Jan 2027 23:12:33 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:32 -0800 (PST)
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
Subject: [PATCH v4 4/4] KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead
Date: Sat,  2 Jan 2027 12:11:58 +0500
Message-ID: <20270102071158.347246-5-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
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

CVAL is compared with the counter as an unsigned 64-bit value, so a
deadline is not met before the counter reaches it, however far away it
is. AmpereOne erratum AC04_CPU_14 inverts the condition when CVAL is
2^63 or more counts ahead, so that, for example, an all-ones CVAL fires
at once.

Program enabled, unmasked timers just below and above 2^63 counts ahead
and at all ones, with the counter at 0 and at 2^55. Check that CVAL
reads back, that ISTATUS stays clear, and that no interrupt is taken
when the vCPU is migrated to another physical CPU and reloaded. The
condition is evaluated as soon as the timer is enabled, so the test
does not wait.

When the host supports NV, the selftest library runs the guest at EL2,
so this also covers the timers of a guest hypervisor.

The test is skipped if CVAL reads back narrower than 64 bits, which the
architecture permits for a counter that is narrower.

Also run it in a VM whose counter offsets are set to zero with
KVM_ARM_SET_COUNTER_OFFSET, as AC04_CPU_14 has code of its own for that
case. The virtual counter offset is not zero by default.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 .../kvm/arm64/arch_timer_edge_cases.c         | 114 ++++++++++++++++--
 1 file changed, 107 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
index d46799f..6d9fb71 100644
--- a/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
+++ b/tools/testing/selftests/kvm/arm64/arch_timer_edge_cases.c
@@ -605,6 +605,73 @@ static void test_set_cnt_after_tval_max(enum arch_timer timer, irq_wait_method_t
 	local_irq_enable();
 }
 
+/* Enable the timer with 'cval', which must not be met, and check it holds */
+static void check_cval_unmet(enum arch_timer timer, u64 cval)
+{
+	set_cval_irq(timer, cval, CTL_ENABLE);
+	isb();
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+
+	/*
+	 * Exit and reload the timer on another physical CPU. A HW timer that
+	 * wrongly fired is injected on the way back, and taken as soon as IRQs
+	 * are unmasked.
+	 */
+	local_irq_enable();
+	userspace_migrate_vcpu();
+	isb();
+	assert_irqs_handled(0);
+	GUEST_ASSERT_EQ(timer_get_cval(timer), cval);
+	GUEST_ASSERT(!(timer_get_ctl(timer) & CTL_ISTATUS));
+	timer_set_ctl(timer, CTL_IMASK);
+}
+
+/*
+ * CVAL is compared with the counter as an unsigned 64-bit value, so a
+ * deadline is not met before the counter reaches it, however far away it
+ * is. Some HW (AmpereOne AC04_CPU_14) inverts the condition when CVAL is
+ * 2^63 or more counts ahead. That is visible as soon as the timer is
+ * enabled, so nothing needs to wait here.
+ */
+static void check_far_ahead(enum arch_timer timer)
+{
+	u64 margin = msec_to_cycles(1000);
+	u64 cnt;
+
+	/* CVAL may be narrower than 64 bits if the counter is: nothing to test */
+	timer_set_cval(timer, UINT64_MAX);
+	if (timer_get_cval(timer) != UINT64_MAX)
+		return;
+
+	/* Just below 2^63 counts ahead */
+	local_irq_disable();
+	cnt = timer_get_cntct(timer);
+	check_cval_unmet(timer, cnt + BIT_ULL(63) - margin);
+
+	/* Just above */
+	local_irq_disable();
+	cnt = timer_get_cntct(timer);
+	check_cval_unmet(timer, cnt + BIT_ULL(63) + margin);
+
+	/* All ones */
+	local_irq_disable();
+	check_cval_unmet(timer, UINT64_MAX);
+}
+
+static void test_timers_far_ahead(enum arch_timer timer)
+{
+	/* Valid counter values for any counter width */
+	u64 cnts[] = { 0, BIT_ULL(55) };
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cnts); i++) {
+		local_irq_disable();
+		reset_timer_state(timer, cnts[i]);
+		check_far_ahead(timer);
+	}
+}
+
 /* Test timers set for: cval = now + TVAL_MAX + wait_ms / 2 */
 static void test_timers_above_tval_max(enum arch_timer timer)
 {
@@ -831,6 +898,7 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timers_sanity_checks(timer);
 
 	test_timers_past_counter_wrap(timer);
+	test_timers_far_ahead(timer);
 	test_timers_above_tval_max(timer);
 	test_timers_in_the_past(timer);
 
@@ -844,10 +912,8 @@ static void guest_run_iteration(enum arch_timer timer)
 	test_timer_control_masks(timer);
 }
 
-static void guest_code(enum arch_timer timer)
+static void guest_init(void)
 {
-	int i;
-
 	local_irq_disable();
 
 	gic_init(GIC_V3, 1);
@@ -858,6 +924,13 @@ static void guest_code(enum arch_timer timer)
 	gic_irq_enable(vtimer_irq);
 	gic_irq_enable(ptimer_irq);
 	local_irq_enable();
+}
+
+static void guest_code(enum arch_timer timer)
+{
+	int i;
+
+	guest_init();
 
 	for (i = 0; i < test_args.iterations; i++) {
 		GUEST_SYNC(i);
@@ -868,6 +941,15 @@ static void guest_code(enum arch_timer timer)
 	GUEST_DONE();
 }
 
+/* AC04_CPU_14 has code of its own for a zero counter offset */
+static void guest_code_zero_offset(enum arch_timer timer)
+{
+	guest_init();
+
+	check_far_ahead(timer);
+	GUEST_DONE();
+}
+
 static cpu_set_t default_cpuset;
 
 static u32 next_pcpu(void)
@@ -958,9 +1040,9 @@ static void test_init_timer_irq(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
 }
 
 static void test_vm_create(struct kvm_vm **vm, struct kvm_vcpu **vcpu,
-			   enum arch_timer timer)
+			   enum arch_timer timer, void *guest_fn)
 {
-	*vm = vm_create_with_one_vcpu(vcpu, guest_code);
+	*vm = vm_create_with_one_vcpu(vcpu, guest_fn);
 	TEST_ASSERT(*vm, "Failed to create the test VM\n");
 
 	vm_init_descriptor_tables(*vm);
@@ -982,6 +1064,22 @@ static void test_vm_cleanup(struct kvm_vm *vm)
 	kvm_vm_free(vm);
 }
 
+/* The virtual counter offset is not zero by default, so set both to zero */
+static void test_zero_offset(enum arch_timer timer)
+{
+	struct kvm_arm_counter_offset offset = {};
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+
+	if (!kvm_has_cap(KVM_CAP_COUNTER_OFFSET))
+		return;
+
+	test_vm_create(&vm, &vcpu, timer, guest_code_zero_offset);
+	vm_ioctl(vm, KVM_ARM_SET_COUNTER_OFFSET, &offset);
+	test_run(vm, vcpu);
+	test_vm_cleanup(vm);
+}
+
 static void test_print_help(char *name)
 {
 	pr_info("Usage: %s [-h] [-b] [-i iterations] [-l long_wait_ms] [-p] [-v]\n"
@@ -1068,15 +1166,17 @@ int main(int argc, char *argv[])
 	set_counter_defaults();
 
 	if (test_args.test_virtual) {
-		test_vm_create(&vm, &vcpu, VIRTUAL);
+		test_vm_create(&vm, &vcpu, VIRTUAL, guest_code);
 		test_run(vm, vcpu);
 		test_vm_cleanup(vm);
+		test_zero_offset(VIRTUAL);
 	}
 
 	if (test_args.test_physical) {
-		test_vm_create(&vm, &vcpu, PHYSICAL);
+		test_vm_create(&vm, &vcpu, PHYSICAL, guest_code);
 		test_run(vm, vcpu);
 		test_vm_cleanup(vm);
+		test_zero_offset(PHYSICAL);
 	}
 
 	return 0;
-- 
2.43.0

