Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013386;
	b=gDRSTyXAeIiY4GmlPgcc2aPhPfmMp1wZ5vAuZQa4TQA4WBvHKfyF3Bfy1iBepaLSGSTZ
	 P6D3l1f4YwHZ09FaYkS4cUnwKO137vsGULyKismakolRUh6VWkz7eyf+10CeUR/k9DLPy
	 LQGPQzjlyledaljozWsRMjwy4pyzPOLrXJLTbUxJH/o8620rZz+/m8K3xLz/nSvF5P/4E
	 EQdwFbFzbcXNCP26FzchS8J11fdwBZaFm4AQlVTpsXs60BTwJinXAZtQ+VBoAXEgvGPGF
	 a41But8kO9c/dlMWcUGaF7JFsbI5ZbUrTjzZg5Ep7k4DG/E7l117jVYNPG+ubTwo8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
	b=aRYlWPd/y6gJXcLtiiAnrKqc9ZmxbPWyzYHuuu9BPxqQHqECh8bK+zws8ObUCPhg9QLG
	 Knz+OgxElcdcRAGKbPDQycSTk2NjDR4TpRHDomnIcClGR9N12d7iaZ2QkQIEyKLhySeSV
	 umcMcrt6Bk3TuDnxc7iDH9J5SRjl85Tod2+I4CjeXAo4gCiecoKmSXLrJJoMkt2clnVR7
	 09WuBc91EYqx2H3XYWpZjGjTOW1oNZLTiddQU7MyTwNDTx647KYUJdXnmLxLfxlRmx/tj
	 GKWWNdSx2b4SEdAbw8u05lawudRaiI1LuBCaqSfSIQ0xBdSfmRsC6royWS5CaLgVJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBoBIk1P;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D94C606A693
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D94C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBoBIk1P
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47d75bcf3ebso929178fac.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013385; x=1797618185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=DBoBIk1PHIjs2UIaT2iEpLmJ3OGjggmkITJTsoGNi0b7YnZwVZQtx119dOZ6eT/Nfe
         IiT1uk3IYYN4kmBDI/TcblhqQG0ZXDArnp8iQ79w+ijVTN8KuRum3FeYx1fijgy4TVsL
         cRX1jTq9yreRlPYVGpSoSGsdnqxLeutBSdipqkoz1rxb6r1n/etGDMab6gzWMDCeMMwL
         3BAe8BXGQ4BInzCUcDfZLakfJJa8hMO7clc6wY1+v4uIBNjXXUohLG0v27zepZfUKuoz
         CsHzzOTyeMf5HuZzlRP0r5Op/WPpp4PSZp4nQyXgJtne/hE+6up6sxpHCBnliZCWXaHz
         0gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013385; x=1797618185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=LIFYl3FxzELsBV7EJDhb7QWFZaEVagBi0yOQHaRGU6zXf1ODraXTG0H+l4IHVpDm3I
         wMJVQFhdRBQ6gCRrJ03rTBNxF3+z+cHoCe7UE36WSfV+ik+Cf5twYbgIzBx6Q1eiF0ey
         M9rtx+u8YdjJIWxHDPYEc+JlcRPlMNU6AUaAr24EkmX+YoRSJz45L5tlQSt+iXuB6rNd
         ZPzE/6sxFiaeLES6xeb0sDuEA2E9xDflwbWDRu1Fgh3CCkOrM3fnX8wa2X2UdJq/lmQj
         9iENqPoXpIXB703+5fZgDDdDxEPr5D+VDSD4jAdN91E8IfHXwfbBZRGMu6giHo3n0kLn
         csXw==
X-Forwarded-Encrypted: i=1; AL+hErEKzpf0KT3YnwyR6eCQ3ry0v21Bi/6C9/cu+NIo+4igagiheF2bQCy39XTJN3IxXUbCV7rSGYToOEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VdlC9F2duORWE0ZNBQefjDKzB6TuA5raGbyKyyfHVPp+2TQae
	EhntKh/J8tFgL/M028d8jgDAS+jSSsAvky6K2XX+T8CQ/BqGFWgoupmAITEQ8ZtDOIdKR/BDYzC
	lDqamwFmbmxWaMXnKR1lqtFaSAA==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9ce:2f72:b1ea])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d1:b0:4ef:2584:78a3 with SMTP id 5614622812f47-57fc62a02e0mr4642653b6e.52.1797013384459;
 Fri, 11 Dec 2026 10:23:04 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:26 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-20-coltonlewis@google.com>
Subject: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to
 resync filters in process context
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, kvm_vcpu_pmu_resync_el0() only scheduled
KVM_REQ_RESYNC_PMU_EL0 when called from interrupt context (such as an
IPI reprogramming host perf events). When perf_pmu_resched_update() is
invoked synchronously from process context during vCPU load/put to
reschedule host events around guest-reserved counters,
armv8pmu_enable_event() calls kvm_set_pmu_events() and
kvm_vcpu_pmu_resync_el0() in process context.

Update kvm_vcpu_pmu_resync_el0() to call kvm_vcpu_pmu_restore_guest()
directly when not in interrupt context so that newly rescheduled host
perf events have their EL0 exclusion filters applied immediately.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 8d8cfc71408db..4967e67b63989 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!has_vhe() || !in_interrupt())
+	if (!has_vhe())
 		return;
 
 	vcpu = kvm_get_running_vcpu();
 	if (!vcpu)
 		return;
 
-	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	if (in_interrupt())
+		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	else
+		kvm_vcpu_pmu_restore_guest(vcpu);
 }
 
 void kvm_host_pmu_init(struct arm_pmu *pmu)
-- 
2.56.1.987.g2ec0ab4260-goog

