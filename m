Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982749;
	b=rEpN5DrbbGXryP5EMRHEQW4+/WTHK33iHM8lO0CooS+UlwcNwYoSIfgTaH0ODiBCLO9z
	 hHkbhanwvNfr4nuI5xoUxL4rzQwg5sjareuQInc8/YzIK5ghphRKX5lWjUvejze1Md8Bj
	 v02ITJQ3bgwc/3Mq55hUNhAeP0qLmUPV3/nOX27MqAziIct0vES+w296CVoIDyYOVDtTx
	 X6jlfGlBrPrnxTPmlEJQel+zsc03D7t7mcJkEpDAmgY6FOCOyCiLdJ9FsqV0ln6IwwMDE
	 9ATumacmeXpKLnJc1B9hcRmqlvoJrf+PolKqMrOhYMuiKhK7nV/vIAmxxC2KWc7Gi1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pMe1qIxDVdee74dvDyHr/EuuZjMWx2ffqZEn6rrZtVo=;
	b=otgsgFCf56INJNDIvP0rojhmfli0RYO6f3PfTd0C1gQYrwyRj5Oxw62fmHUxwsScvotk
	 gXwDDGXDbBVU3h01AtmVCJnn+Z6dWc3prrCbgumF3yXI3YZcY2dd+VqqR2iFCwEVVOP96
	 XzUJ5ZnPh0bTlNTsrMkBk1AkFg5jULHE8AlWtMJnKgacBGrzsJ3SPVsOHkL7fwnxV6/B5
	 nyEV8NTRgP6Klwu2XQ+IZep+p4SiCWXHhRKQSiDn23wnUp0Epew+DO9D+eFhCOrw8kIf7
	 I5A2+nEn2zAL5oS0LISJzUnhH/jFxuNkcmRHGE1Ed0sHA0ddbmMmbivOLDwugBcss3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3lcCPFm;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A194E606A682
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A194E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3lcCPFm
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04b676219so5197255ad.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982748; x=1797587548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMe1qIxDVdee74dvDyHr/EuuZjMWx2ffqZEn6rrZtVo=;
        b=s3lcCPFmULqolzo8xQNTZyZlIMqwT4rEoTbI/UXFxf3TKaCVQj7c0z202ic/jB2PA9
         T2t/q50Pt/OyqpIvMD9HYtlEMfMtmWZb66x76K36v88MUdjmRbqFv1hjr3okGSBFCHzX
         XorDTNcsAFFKzP0N+mpIj3BD32/IGpQATqGmPqHyI6V0AzvtzJ1tB0fH4QZe8EmCGqnp
         THUux7UQ7X5hkSxdX3ExzIWzO+YCW1MuBjLHKyjnOKhiroIeYtZJrxcKfDzu+2yP3n3z
         /CLQxetVILehNbgGIsV2tFDD9NutiiYG6ZxbSzpitUi5PUBArKMxiolBAAzx1TclbEGY
         RNyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982748; x=1797587548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMe1qIxDVdee74dvDyHr/EuuZjMWx2ffqZEn6rrZtVo=;
        b=PL/8jgGUZQiErM16AwEgG/NQH2T16ByRL5Mrb80P86IeZb9SKiylIrVrt/5yT1xjTC
         JGbD6YnFMj/s9tgPmXsCkaXOV10ZEa6XfAtr4Zzxz/IxrPCt0LzL1feRet8xtZSUYALS
         uWm1TmbljGiV6fqPA5oJGM7cP92ytRUOpxA1/ggN9/Ea6SMs75Wl/Rs0aXYDD16DFLtv
         4kPP+54LdTKLHBzh3Zl3b8bMOy5ipsrjd8jD8Gc0pVOeEoTpulZKnwPdz3lU09uTxyy5
         cxDoEobXtiHHtBMZyXZSfpeVRPX6HhC2WBUkNXoZF/PJOJ2r0eNaMhav4OKtpZGcrbkG
         w4iQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ9GssxQ+4zXpPkzOE47Fzqab7ColW9kMyHZo5yUnMne4Fq5q4UiOYzIIcZsUSel/cg+bcuShUIUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGheIxgCVUGIrBJHie/7i6qjfu536Liq2E57lFvTBPMZJre4ett
	c712KVUMub0kqd7tsOkt1/0GH/07Jf1dS6mdywPZS6K2Zw2YsL+LgGgA
X-Gm-Gg: AZFdTZdAp9JQ1WSS3q6Kz0NkF1+P4cNU+OFnb6v+fXLbFFebTb1iKHZuIt2huOYluUx
	iPepfE/Y/NUlzG4NQTPngwdSq3g1y/7Td354CK/N3mE4lWNITL3Za2je5bnsZtOX7r9pvKI2v21
	3YvV+F8Suzv1InKK8XVmHokJrhfSA0EExMuOqyd8aHUUrSp319bHm4mYgD17/pDB0GxQvU0SeTL
	bA3kbwEm7+bIekcAVDwapEDfKVXltswRtIZPAHe+/eT6BHkx0zN6+N62LXV2sEDjLun4mssMX7q
	mjNiZy78L0AgEwNMzDbqCUH1gxLVSS6q/40qFKfwva1neBk24MVLexWNnu5tj9v4VZ/Ti5PS+rS
	cNNA3WqT0YdY7Bc3zc3WFELHkrNHk5jvazCoBq22NKYKfWkXCK5GELScWng20EcSeYAQpKpwrBs
	pzwFssN7bYmkbUuQiGweYAB+sX9Cptc7G61tiMpXZuVgIrpmQSTbtvcy+MYzoJ1fJzGItssJzhZ
	AyKUe7zgVsiliyTY1wcbmA64SxVhWu+P5WFT0lKujC/x+I9EVL2RdvUQ92wjhcF39YSEsi6nVu0
	HXT8RX//7WHeZQ4KQmHnUrWq2hjcgHq8Q3SvNDFlKqmEBOFhwQxUpuj4PqcYNQM=
X-Received: by 2002:a17:902:ef06:b0:2e9:3f41:4212 with SMTP id d9443c01a7336-2f47b7f0e56mr20920885ad.13.1796982747780;
        Fri, 11 Dec 2026 01:52:27 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976410sm13535465ad.17.2026.12.11.01.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:52:27 -0800 (PST)
From: "Yuhang.Chen" <yhchen312@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-doc@vger.kernel.org,
	"Yuhang.Chen" <yhchen312@gmail.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v4] RISC-V: KVM: Add WFI trap policy control
Date: Fri, 11 Dec 2026 17:52:17 +0800
Message-Id: <20261211095217.604873-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com>
References: <CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com>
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

Add a WFI trap policy control for RISC-V KVM.

The default "trap" policy keeps HSTATUS.VTW set and preserves the
existing behavior.  The "auto" policy clears HSTATUS.VTW only when the
vCPU is the sole runnable task on the current CPU.  This can avoid a
WFI-related virtualization exit in that scheduling condition while
retaining trapping when another runnable task needs the CPU.

Re-evaluate the policy before each guest entry so that HSTATUS.VTW is
updated from the runnable-task state for that entry.

Register the policy with the standard module parameter mechanism using
module_param_cb().  Built-in KVM accepts kvm.wfi_trap_policy= on the
kernel command line, and a loadable KVM module accepts
wfi_trap_policy= through modprobe.

The callbacks validate the policy values and expose the current value
through sysfs.  They use kp->arg to access the registered policy state.

Assisted-by: YuanSheng:deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.Chen <yhchen312@gmail.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202608051354.KYOXP5po-lkp@intel.com/

---
Changes in v4:
- Replace early_param() with module_param_cb() so the policy works
  for built-in and modular KVM.
- Use kernel_param_ops callbacks with kp->arg to parse and report the
  policy value.
- Document kvm.wfi_trap_policy= for built-in KVM and
  wfi_trap_policy= for modprobe kvm.
- Retain the per-entry HSTATUS.VTW update from v3.

Changes in v3:
- Guard the early_param() parser for CONFIG_KVM=m builds.
- Re-evaluate the policy before every guest entry to avoid stale
  HSTATUS.VTW state after the runnable-task set changes.

Changes in v2:
- Drop the unconditional "notrap" mode.
- Add the "auto" mode, which only permits native WFI when the vCPU is
  the sole runnable task.

Validation:
- Build CONFIG_KVM=y as a complete RISC-V Image with W=1.
- Build CONFIG_KVM=m as a complete Image modules build with strict
  modpost and without KBUILD_MODPOST_WARN=1.  Module.symvers and
  kvm.ko were generated.
- Run the five built-in steady-state tests under QEMU 10.1.5 TCG.
- Load kvm.ko in the RISC-V Linux guest with finit_module(), verify the
  default, trap, and auto options against the sysfs value, and verify
  rejection of an invalid option with EINVAL.
- Run a three-stage competition test in one VM/vCPU.  The observed WFI
  exit behavior changes as the same-CPU competitor appears and exits.
- Run checkpatch.pl, git diff --check, and git apply --check.

The builds and experiments were run on commit
c43f2366632d52e8c2a0a0299cfd72edd7473a81.  This commit-message refresh
has the same source tree and was not rebuilt or rerun.

The module tests use finit_module() and do not execute the exact
guest-side modprobe command.  The validation does not include physical
RISC-V hardware.  The dynamic test observes the behavior of the
per-entry call site but does not isolate per-entry and per-load
implementations.  W=1 success does not establish that every kernel
file is warning-free.

v1: https://lore.kernel.org/all/20260709115610.287420-1-yhchen312@gmail.com/
v2: https://lore.kernel.org/all/20260804024707.2400404-1-yhchen312@gmail.com/
Link: https://lore.kernel.org/lkml/CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com/

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3a..09cac6d51 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3319,6 +3319,23 @@ Kernel parameters
 
 			notrap: clear WFI instruction trap
 
+	kvm.wfi_trap_policy=
+			[KVM,RISCV] Control when to set the WFI instruction trap
+			for RISC-V KVM VMs. Traps are allowed but not
+			guaranteed by the CPU architecture.
+
+			trap: always set the WFI instruction trap.
+
+			auto: clear the WFI instruction trap only when the
+			current CPU has a single runnable task.
+			Otherwise, keep the trap enabled so KVM can halt
+			the vCPU.
+
+			The default is trap. For built-in KVM, use
+			kvm.wfi_trap_policy= on the kernel command line.
+			For a modular KVM, pass wfi_trap_policy= to
+			modprobe kvm.
+
 	kvm_cma_resv_ratio=n [PPC,EARLY]
 			Reserves given percentage from system memory area for
 			contiguous memory allocation for KVM hash pagetable
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e..4361216a8 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -12,8 +12,10 @@
 #include <linux/kdebug.h>
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/string.h>
 #include <linux/vmalloc.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/stat.h>
 #include <linux/fs.h>
 #include <linux/kvm_host.h>
 #include <asm/cacheflush.h>
@@ -26,6 +28,69 @@
 
 static DEFINE_PER_CPU(struct kvm_vcpu *, kvm_former_vcpu);
 
+enum kvm_riscv_wfi_trap_policy {
+	KVM_RISCV_WFI_TRAP,
+	KVM_RISCV_WFI_AUTO,
+};
+
+static enum kvm_riscv_wfi_trap_policy kvm_riscv_wfi_trap_policy __read_mostly =
+	KVM_RISCV_WFI_TRAP;
+
+static int kvm_riscv_wfi_trap_policy_set(const char *val,
+					 const struct kernel_param *kp)
+{
+	enum kvm_riscv_wfi_trap_policy *policy = kp->arg;
+
+	if (sysfs_streq(val, "trap"))
+		*policy = KVM_RISCV_WFI_TRAP;
+	else if (sysfs_streq(val, "auto"))
+		*policy = KVM_RISCV_WFI_AUTO;
+	else
+		return -EINVAL;
+
+	return 0;
+}
+
+static int kvm_riscv_wfi_trap_policy_get(char *buffer,
+					 const struct kernel_param *kp)
+{
+	enum kvm_riscv_wfi_trap_policy *policy = kp->arg;
+
+	if (*policy == KVM_RISCV_WFI_AUTO)
+		return sysfs_emit(buffer, "auto\n");
+
+	return sysfs_emit(buffer, "trap\n");
+}
+
+static const struct kernel_param_ops kvm_riscv_wfi_trap_policy_ops = {
+	.set = kvm_riscv_wfi_trap_policy_set,
+	.get = kvm_riscv_wfi_trap_policy_get,
+};
+module_param_cb(wfi_trap_policy, &kvm_riscv_wfi_trap_policy_ops,
+		&kvm_riscv_wfi_trap_policy, 0444);
+MODULE_PARM_DESC(wfi_trap_policy, "WFI trap policy (trap or auto)");
+
+static bool kvm_riscv_vcpu_wfi_should_trap(void)
+{
+	switch (kvm_riscv_wfi_trap_policy) {
+	case KVM_RISCV_WFI_AUTO:
+		return !single_task_running();
+	case KVM_RISCV_WFI_TRAP:
+	default:
+		return true;
+	}
+}
+
+static void kvm_riscv_vcpu_update_wfi_trap(struct kvm_vcpu *vcpu)
+{
+	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
+
+	if (kvm_riscv_vcpu_wfi_should_trap())
+		cntx->hstatus |= HSTATUS_VTW;
+	else
+		cntx->hstatus &= ~HSTATUS_VTW;
+}
+
 void kvm_riscv_clear_former_vcpu(void)
 {
 	/*
@@ -86,6 +151,7 @@ static void kvm_riscv_vcpu_context_reset(struct kvm_vcpu *vcpu,
 	cntx->sstatus = SR_SPP | SR_SPIE;
 
 	cntx->hstatus |= HSTATUS_VTW;
+	/* Keep WFI trapping enabled until the next guest entry updates policy. */
 	cntx->hstatus |= HSTATUS_SPVP;
 	cntx->hstatus |= HSTATUS_SPV;
 }
@@ -997,6 +1063,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		 */
 		kvm_riscv_local_tlb_sanitize(vcpu);
 
+		/* Re-evaluate the policy to avoid stale HSTATUS.VTW on re-entry. */
+		kvm_riscv_vcpu_update_wfi_trap(vcpu);
+
 		trace_kvm_entry(vcpu);
 
 		guest_timing_enter_irqoff();

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
