Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441480;
	b=T4H6gP1PIkzoOrVOXzHax3SebkDcGyP26PhqgHdroNys/FUFBD/V9ZwrQhiI+M6IOTjo
	 zoaomhve7q/xPvp0673WvzapXxUkmxN+YHJbhN1AOvx9d0Uj5VKCSbBpIGbvyoCoEo1iD
	 vWgW4dCyFxigBaWb8EJLtnqxFTjzb2RmeCt5qT3e80UaNkfTdYbl+acrtCvlYfSlF9xq3
	 bkFKkLJx00Hbdv2EXSVQTNpmsMRV4hlh6T9AbzS/dJmV8I0jVmtP6Mf+w5BJtEs8cHr59
	 Bkypd5MtGk8ktwSsB9PtgtowjoqO3lJPrhE96b8131U5OrC/K56qxQBh0eQdvdQmWLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
	b=nLl0a3LsAV/rNReg0BQG6EEmH0AUniTU/aHCDFvlvifs0fc6YTnwo3eSuL+fcVRW2S7p
	 Sn4/GiQmgidLHNlRKszj3+2dDIzpck2CQ9mvzlmpSA3lkCuOQb8gMO3C2HEokewfRLMcN
	 wjnQ8bPrmZkyTt97ovqJRRuw/m6YCGv/ySkDg743FFchpwjFYYtW1IquQkYje1llIGpqv
	 sXZWTnMco5xFbQCFENwnSoQJdvSOSBBnjCUd93B1EGIAYmBHzS0auNSVC4GngOXI5Nc3e
	 9ThzejQ8FNufz5A6AC5RdQyWhI5iWfIKwwzlKEdZy4CtoxCQwxPecQdZhBzgBodX7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdd9TiMl;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D818606A683
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 07:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D818606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdd9TiMl
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so45093945e9.3
        for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 23:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441478; x=1799046278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=tdd9TiMlcmznJRUQ1EWwk3IUpZbrB5blPJ1VYvwnSYDmx2J2eG4nXPf/qZi68wts2R
         zOa7gvIfxg0MmPz1W0rFMErneDqJrOgRQWOZjxqfyRH7db2hooAG7ohfoeGC9zZ1Ohzu
         g6eK0LbkdpfIzp0YV99S7pZkQYdIggEppY4kgTKMqZHR5vsErMil7tu3vQ9nWcTipEgq
         4Y5veSjSOYkbQ4nAieY3uArfKBQ6r8tZ0IVtTTbO3DYWdx2rjyIOeHTW3tXmpZMWlXfT
         4Nx+ewGTfJsp9aT7njWJ2UwcEyjwhKQVVb1h5S7NvHDzZiHFUKdu1VgrfvH4pr04fHil
         XRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441479; x=1799046279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g87m/L8/xYIS75Ly1v3AB7At4O+1Puq0iHAsW1A2u6s=;
        b=w6GR+Ru0ggiFL4AZX6Wa6si6rcZdIUw5GcmKKuaeg/Vz3+SzBcjHFUgB4g8S/Ig8sU
         ECbLdStf+Tu4yvVVDVYatN0F/ruPRGaKIsSjaH760s2JlVMkYfSKf3JxPAWGTq08sUGQ
         zSZgnhYUGroQ4uWzrSHvhmcFM8AyX+2Qzt072MBMSTtjTtXeFUgjWR6LomAB6xiNqHM7
         Q1dqdAf6HaSafcPIRvxB12qqfjne3GmRRJBm3IScbZO/1ICKWAj7fSuWy4RlzTVRxG6/
         /KhHPXnrGTvzR/vs309o1Eyt721HqO73xHK3M+tmjHP1hIQ+3M9ApsqJt6MMWAh/x1oa
         ff2g==
X-Forwarded-Encrypted: i=1; AL+hErHULiSEaMKn/CchNaewMujdei8o2L7AT6W+yDtfT4Cdpvjam2YB3fanZA9PlVKjtnWM0VUnYMV+EoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsgQnxwJoUqZbmBeY71HNmpSRSQSu8X+QfXzlvFIPuxI7IFVgx
	azaqbH5gmGIQYhhWdJ+d7KtBSQLbjPe8PAl1gCTXLuqYnOnIFxZjx/eo
X-Gm-Gg: AZFdTZeGU1MXsxG6oc3QQAWuDgHFLjEDj4IUqZVQ60Ydj0A3t1hOrJtUy8U0XONeIbO
	2rcB7+APtGWPnOaExHeAghVi3ZZOWe2iT4FneR/45+5rnh12aOcHxzU8boin/M2/B8Q6xQ/NW8A
	bys0TlNXyG4BOuPWQVaKWIOB6x/yQ8cqymFcmhRTmE+XbOdP3XbEU1kjf+8kdG7yR2gg9b3RQzO
	xEb6pKfbClaUVvcHSepDHxHMN+lnkMps2k3d+kY3le9K9NpaLLd4XbTPk0l7FmXyu7RBR5NSDS7
	Pt+pv2ncukrMzjyKniVTJgkXVdpz/t9q/fG0Q2DfPDUIsZzGg4ipG3+Pquz96o54547JtDVt6TO
	ckhWz/jdV4pjdibPoVDMwlwuYdHXQstGDal3jPeMjE90+OgitJQF0mVMskOR0pbjE3DAxGrv0YS
	AHLIRIaxS6v8HHqbZE8zYx+fw63vzsS2TbcAfwd5eLeYZadj4g5vF/jzdHvJp+EIdnLATWwM8pQ
	g5/TbgNVvcq0rK8Zk4vfsBrcTX7v5Iqsvh2Yx5b1vqesC1fK3UQTJ+EXoiOyMNtQ/WotDNas/Yh
	/u7r6QPHt2XoxNu1H+qxhiRBvDYq+04+i8EDX1gSd8mj7LIF8eB0tw9uz9NEy3b2EB+3h6MyCt3
	ncgxLg2JWAPX6fw==
X-Received: by 2002:a05:600c:c114:b0:4bd:cec4:1357 with SMTP id 5b1f17b1804b1-4bdcf8dab20mr222017485e9.26.1798441478402;
        Sun, 27 Dec 2026 23:04:38 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:36 -0800 (PST)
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
Subject: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Mon, 28 Dec 2026 12:04:12 +0500
Message-ID: <f60ab2d6a468d10204b439ff84b0dd77f9079914.1798440271.git.haseeb.ashraf@siemens.com>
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

kvm_counter_compute_delta() converts the distance to a guest deadline
from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
64-bit multiplication can wrap for a far-away deadline, such as an
all-ones CVAL. This can produce a short timeout or zero for an unexpired
timer. The nanoseconds may also not fit in a ktime_t.

Fall back to a wide multiplication when cyc2ns() would overflow, and
bound the result so that it is nonzero for an unexpired timer and can
be added to the current time. Preserve the existing conversion for
ordinary deadlines.

Fixes: 53e724067a4e ("ARM: KVM: arch_timers: Add guest timer core support")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 43 +++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..da5546f 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -28,6 +28,7 @@ static unsigned int host_vtimer_irq;
 static unsigned int host_ptimer_irq;
 static u32 host_vtimer_irq_flags;
 static u32 host_ptimer_irq_flags;
+static u64 cyc2ns_max_cycles;
 
 static DEFINE_STATIC_KEY_FALSE(has_gic_active_state);
 DEFINE_STATIC_KEY_FALSE(broken_cntvoff_key);
@@ -239,20 +240,40 @@ static irqreturn_t kvm_arch_timer_handler(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static u64 kvm_counter_cycles_to_ns(struct arch_timer_context *timer_ctx,
+				    u64 cycles, const struct timecounter *tc,
+				    u64 max_cycles)
+{
+	const struct cyclecounter *cc = tc->cc;
+	u64 ns;
+
+	if (cycles <= max_cycles) {
+		ns = cyclecounter_cyc2ns(cc, cycles, tc->mask,
+					 &timer_ctx->ns_frac);
+	} else {
+		u64 ns_per_cycle = (cc->mult + BIT_ULL(cc->shift) - 1) >> cc->shift;
+
+		/*
+		 * A far away deadline, for which cyc2ns() would overflow. Do
+		 * the multiplication wide instead, once the cycles have been
+		 * limited so that the result fits in 64 bits.
+		 */
+		cycles = min(cycles, div64_u64(U64_MAX, ns_per_cycle));
+		ns = mul_u64_u32_shr(cycles, cc->mult, cc->shift);
+	}
+
+	/* An unexpired timer must not look expired, nor overflow a ktime_t */
+	return clamp_t(u64, ns, 1, KTIME_MAX / 2);
+}
+
 static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 				     u64 val)
 {
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
-	if (now < val) {
-		u64 ns;
-
-		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
-					 timecounter->mask,
-					 &timer_ctx->ns_frac);
-		return ns;
-	}
+	if (now < val)
+		return kvm_counter_cycles_to_ns(timer_ctx, val - now,
+						timecounter, cyc2ns_max_cycles);
 
 	return 0;
 }
@@ -1454,6 +1475,10 @@ int __init kvm_timer_hyp_init(bool has_gic)
 		return -ENODEV;
 	}
 
+	/* The most cycles that cyc2ns() converts without overflowing */
+	cyc2ns_max_cycles = div_u64(U64_MAX - timecounter->mask,
+				    timecounter->cc->mult);
+
 	err = kvm_irq_init(info);
 	if (err)
 		return err;
-- 
2.43.0

