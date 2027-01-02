Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873949;
	b=pUSTumxb1PJhMgaONEMI5fauivJH7dticVhxiAMJLS3B42EttmHdXslOKJcaa++1+opi
	 k8I3wJecAJNVugqhwHrF0q7Tq4sJjEehc1S1LSCR/W2hDZ8h9KYBt463880C3nlqFhuuq
	 RMGuWxpjEF54FhbEWKDOB04XdaCGNk5bxT2sDyO9rLNEqdORc3+oncvHcnzPFF+RfH75I
	 KaxC4XRplGBdL4LGgDUbawB3vcwfUxeAiAr/GL5m+YRIrywE1CwIAl36qieMDeM95ymbF
	 D44iXVN8yiEdAy4pggd0rqvnyPG2/w6ePCLdfS5SJ2h8Hcxt0eu6Lw0yLwbO0TThcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
	b=RvUCWKlLgSZ6aJW6JqVqeyQ/BIsafqoyrmiL418mKOm+T+1HV1sRijHMMzxy3wuBDsyf
	 z7a9SEgmUngjh+A4APO5cVNU3YfhKDOIfRmzuFtULlJRJxWWfHy/VbxBu2lZQWwO+yG7k
	 /5LLCMUwdClILQdnhbR3Ddeu9MyMW8mcxFPuLTZ87YCXxJWf9vPHro8WHaaAfL3nUG+ka
	 wDCiXLHN49JUI+LtoQma+RPq3MxvUYsWL64qq3pFfVMoCSPIE7bA3HW2I2+cMkGp9Zo7o
	 /q9IvInOSVoc0HqREnn5MkpCIJMNkz6prcQT38Nt5LbYajnk4LaG+sK0TJqBQs35E+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhYsE6S3;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BD5606A686
	for <linux-doc@vger.kernel.org>; Sat,  2 Jan 2027 07:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BD5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhYsE6S3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13c94e364so4099347f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873947; x=1799478747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=yhYsE6S3kwipIjXMwWZSl7LQpwzzWnEh2r/p2/E9cQzPt7lBb8E29uXuTUFCkhk0vb
         rkNNk0Zjy5rISlBPKij4RCVbGt0y4yj0+7V4S2+ef4CpUt0t3MmWlhJ5FKGFthnXdop0
         lJ0Z/Rns7nzK2xjMKLG95tWC9Z7lsjlRozFsGnTi/tuPiSTnzXjcL95MMNORkuzua5wg
         yZbTGecfhR7e6m9R5NkOctdfxF7NZOFI5mWDOfdhgHU+a4HDtEH8T1Tq3iJrPcb2AlEC
         k4xdEu6WD///S25tXdaDQdETe4ItIoKaRrNy0yI4Yqw3wCRpLcw14YgL2ITfpqIO38nR
         nIsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873947; x=1799478747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=oLS0ByyJQu1x0kcCD6QegvNaBU7ynjinkt+QAAxHskPmuSd2kMZhopH/kfmOUiiTy2
         XqynDRZ+4VsK39lAggEcnWdGzSirTdqO5uYzSe9wFgJAQxYGsRRZFt/kS2JPitcQNBIT
         aHKw9qt8uGZCPoBYlPiCcdo/o0FnjxQ17t7lFsIxRZMW6ZtPIRmC27Xk6W23HvVTHJun
         GWmgzp3jbvw6MV/kGSovl9MzvUkLD3VIAgfKrwAo+fHpxcDHLKGfI4tTMs6Y6GafNTzo
         OFC63NLlbMI9/yYSqldCCrvUq6BSCrYMmI0PSuU59dfvrQ/J1gy7NGheWQZ/ho3X8lP4
         hzJQ==
X-Forwarded-Encrypted: i=1; AL+hErHiPr5c7u4r2cZpoQNJlV8lJnbtLNu7hlSiD/7B4O7B+4B4aMnGn32QjHf2fLDv4mKBf11+HoQB1s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDiOXycEv3dvSCiqEAKodC4SX0OGtygd4Gn6wVLId9u68J7yM2
	OiXF1xMviImARKa/uVGO6ag6KUnYtTVyxGqeQ0M9mocLToeel9dyL64n
X-Gm-Gg: AZFdTZfxvH8grj1Mnwbvw6l0h6Cc78vbnFOdnOuDKEtcN3ud/pkuf+fudAdm4mPCJaT
	OOjMxpsEkASvugPXP0OB8XGGJBl37BHAHDF935aSogR7jtR8Hcy/Xxc+2SrSqvk/OFh1DSTuTYg
	0dVRd9nV9SWpSSu959TQTep7lkQfumNyGqzPX67cZi2aYFkPAC3TeB/kzcihSVmyTo7va0YzjsW
	9ZUPQMK6I+hJlqWHeFNsFf6p8ZHzoLTg4Krqm40IOuJ2ar8wQwC5SaqjADOrKD0LcV/M0vpadu5
	/UWbnphyvLhy2etx77XrLlg5T40bKESv3KtBcLufmKQqjec+x5ExIkE5iPRKBs/SLbf2xYDhMMB
	v2vm5VRa9l/8haoHzSFnswTvU+vlhPfAN/RzvZge+6WfCrzjInM+/Vyc7ySVXAdhiFofVdJPiq/
	HVsCmBEfrcYdkeoEqE3NgEKNLw75WGkaBEcneUd1paFrfFiYolauThqMtXNt2lrSNmRYBSgIu3Y
	VEerCZs1b8jcVCJl/bTCXpK2rJ/xyVaH8XTOInKg79oIfdxwr3pq7FJTY6Rpj3ldvA04tu/LO6c
	9Ma+PJLAw+A8Fpx4BcXBXAjPNYeRUbbI3/5nNUuUFqwfW6eQ8z4XI8uyieXoynjfYDuYcNN7Q6h
	dqdGUpNGrcexueJR4CbQoLKZVL0jB1qkB5Wc=
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr485613835e9.3.1798873946946;
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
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
Subject: [PATCH v4 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 12:11:57 +0500
Message-ID: <20270102071158.347246-4-haseebashraf091@gmail.com>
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

The timer registers of a protected guest are not part of the protected
register set: the host already emulates its physical timer, and relies
on the virtual timer to emulate WFI. The AC04_CPU_14 workaround traps
the virtual timer registers, which pKVM turns into an UNDEF as it does
for any register that is not listed.

Hand these traps to the host, as is done for the physical timer, and
allow the workaround in protected mode. EL2 must then stop writing its
own copy of CVAL and CTL back to the hardware on each entry, which
would undo the emulation. Nothing changes without the erratum, as the
registers are not trapped.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 3 ---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 9 +++++++++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 3 +++
 include/kvm/arm_arch_timer.h       | 1 -
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index cff273f..547f1e6 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1472,9 +1472,6 @@ static void kvm_timer_handle_errata(void)
 	if (has_broken_timer_cval()) {
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
-	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
-		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
 	}
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..9f24916 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -594,6 +594,11 @@ static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
+
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
@@ -606,6 +611,10 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	/*
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..40fbb51 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_CTL_EL0),
+	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 891ff45..640a91c 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -167,7 +167,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
 }
 
-- 
2.43.0

