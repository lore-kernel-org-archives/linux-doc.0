Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622046;
	b=gYhzDzmlB5ZI4fqElomukwrOtIM+JT0wn0YIopezAvWvryfC5UzezIcEfEf7OvnQfVun
	 lPQpksJWBMuSR92+kt+z3e5Z4UDSS/0PIoibNH5mC3HktzjfXToA5EtAtW4aF3BqMOr+v
	 XWgmfI6C8AAL6vI7ZZG0VwM5dDR/OYij6dRtPmu9Aw0VRrMtwqCLlvebs80d6iH8oGaRP
	 rh7/bw0zIjbN0WsY8JK4PZsaIbfGPzHKGxXwNAqoVQbsgX6aPemhXL87b6wyHBNjCrhvs
	 o3kIJV71I+tH+VwN/RBlst+o/SpkfO0/32/MVGtAsmjKVxoFF46zVjSR+uBypJOaR2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
	b=BN/Ass0RhSyp/mHu8zuFZHjPKpr6Kpw+jI5J3VqwTBMqE50v2eTWwo7ya7DZV6qwmCh+
	 9I/2wgKwPUDCZg7iATFa+mEOAoSGqmO1NFnx7Se6vZYZW8RbRqmnZvhEnjaHJfeKnw+1/
	 cICAcBNl4+cldlytYuX+xMvOrcyDN7MzJTNXHYdAyjISVz+m9GUhvABgnm1KcHkFWamxO
	 jQDewDeC4YMYBbJqUjpNPMlOWfJQh5hiK+dW3jhX1GinSoKYo1lfSR5TFk/8fN05LzYBV
	 VPm53gCZ6JLWoHW5RHJTa4wzziCzZ5fZMhHYp0Ms80t+mkXkWhDRjIA+6KKsDVhqQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFvz65S;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317AB606A68B
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 09:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317AB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAFvz65S
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd84544573so46317345e9.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 01:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622043; x=1799226843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=zAFvz65SW8pJrdWK2F+wFSZjgfxBw9sfDt+vFPY0SgrKSJqtI+R7sTl/vZ3pyWXhjd
         QNBFqA29BUKzUUfTQRIeuDh5oKF0ZtDVF5su+Wu3w2l5/iKuJmbWnmXhfxQsn3dZkOq9
         mlVxBVEKtyBL1XcV0dSra5WzSp0DJGQ+bg/VsgOXRppg5faS2M6lWyCAIk5hj6/WAwd5
         JsrQNGk57rLSglfuUxFsr9uZVPQC220XRGNrTRoYLlKmA2xGistg5UMchsEIdAXYE1tR
         pShPHsZwKtH6Agj2EH9jLt0bUkr3XLj86mK3luYRsQ3bPVmcub93EPz10GT4qb2/1wm1
         iJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622043; x=1799226843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAQnjSVWt1X0vH/ZjqFzU++wAGOdgAvM6x24kVaYaQc=;
        b=D/8mA4t/0cz+SN4ZMqVitww/PHa7iPRZvJFUqFBqquFzIhDfBkAlhJRXyY1ODlFO7h
         wYab6m/D8HRFcp5PXOYoxnrEJe5OZH3UA1rkwCmCi6bmalpFrsjPKBqE+U+/6UVxYG3S
         WKZOdR+fpJwZx7w1q+Ib6shN7QzAXa5mg6BqeevuEJk0YKLd5ATyuB4ofs+Y8tXRisa7
         9zxAJg8uHq2zGUCri2aFOPCofXO8SlTjP/GGIGPqDG42LkOkOBaKFjgACxReYdYYvzmz
         RGAfceqm9KY+D3+/ZIec+VZYkeVpRK9TB5ta6l5662X4ghC7ixaFubvpdEHhriLv7O4W
         Fv5w==
X-Forwarded-Encrypted: i=1; AL+hErGmUFBIsb4J655DyjyahM9SHiUbi2xaSl8qOPoMVFC2XxkNQ0B2w3iEmfC5qEE5IoniKRkzu/T36z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT1al5oWn9DToP1zcmPxEctBINLkA9MRNK9j9+vUjQf4SvucPw
	lbZY0XIscfTHylt/wRNQdkf7CMnUKn3GCBxg/W5zBCMMUZlRgUMLjT2m
X-Gm-Gg: AZFdTZdzR3Tl9qKN4+22sYISrlpYq/T8rY+tnCiD0kp2LIDKp/QieQBmCn8yWxMkHEi
	fA/vXFwi8zC2eboZ0CC0uZPYiCHYZCjVevEzuvgPHDheAs3bo5oIYsf4x8+sIInHMZP8alasK6R
	o8tEAHh5t1yCypMRCL1MgbxIH4gQ2FqMiZman8xDULUaLC2ZAMXorX+Dx0a86Vi4GMl1VD8SinE
	bQTD1b2IejVItnCGc1HbHgeJojAsX/SMBVgV3zNjbxKRlCvuiZEK8CggZCD6WwWyy0uY4EuzRNV
	Kae+WkUCZQo6ggSTfNERitAguyvUhF9NbPaGike9UG195mIm4okcklcIexhLvMytiHCq2qhugY4
	o0pCf4DNF8Yc5X4ye89WnxNIxRIOk9AV8xrZ0QM03bYLJPLvXcyQuoSyvbQ3VFfyfLGudOpg0hQ
	AsWoqzpkmaEvWu03hXTPUUD/kB0UYUgxfwtvZbapesW8L+wCbIKiA1EtpbZIHfzxPfpbjfUQyWo
	0YM2uoFYxBZHlNSCuyKxKsu+jYPf5vQirj5uozMg5gImanOI91OZ8AdABgBMa4a7+ztP6nN5Giy
	TMYZ03HOd4brxOpNjc0GYdn3myKXtSjNatZgDASz2BYmyftFbnRklqcd76kO3Ry4sVRn1qmcT/z
	yjXq2xJNiypX7Iy/QraVaXN32y11eZgDOeIo=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr380768115e9.15.1798622043467;
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:03 -0800 (PST)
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
Subject: [PATCH v3 1/4] KVM: arm64: timer: Don't report an unexpired timer as expired
Date: Wed, 30 Dec 2026 14:13:44 +0500
Message-ID: <20261230091347.346701-2-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

kvm_counter_compute_delta() returns the time left before a guest
deadline in ns, and 0 means that the timer has expired:
kvm_hrtimer_expire() raises the interrupt, read_timer_ctl() sets
ISTATUS, and kvm_bg_timer_expire() wakes the vCPU.

cyclecounter_cyc2ns() multiplies the distance by mult in 64 bits. When
the deadline is further than 2^(64 - shift) ns away (about 37 minutes
with a 1GHz counter), such as an all-ones CVAL, the product wraps and
the result is the remaining time modulo that period. This is only ever
too short, and the callers cope by checking the deadline again and
rearming the timer. But it is 0 when the distance is a multiple of the
period, and the timer is then taken for expired. With a 1GHz counter
and an all-ones CVAL this happens for one counter tick every 2^41
ticks.

Without a wrap, a distance of 2^32 cycles or more cannot convert to 0
ns, so a 0 for such a distance is a wrap. Return the longest delay
cyc2ns() can express instead. The timer then fires early, as it already
does for any other far away deadline, and the callers check again. Every
other result, and the fractional ns carried in ns_frac, is unchanged.

Fixes: 1c5631c73fc2 ("KVM: arm/arm64: Handle forward time correction gracefully")
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba4..f18c0f1 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -245,12 +245,27 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 	u64 now = kvm_phys_timer_read() - timer_get_offset(timer_ctx);
 
 	if (now < val) {
+		u64 cycles = val - now;
 		u64 ns;
 
 		ns = cyclecounter_cyc2ns(timecounter->cc,
-					 val - now,
+					 cycles,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
+
+		/*
+		 * 0 means "expired", but cyc2ns() can also return 0 for a
+		 * timer that is far from its deadline: it multiplies in 64
+		 * bits, and the product wraps for a very distant deadline.
+		 *
+		 * A distance of 2^32 cycles or more cannot convert to 0 ns
+		 * otherwise, so 0 here is a wrap. Return the longest delay
+		 * cyc2ns() can express instead. It is shorter than needed,
+		 * but the callers check again when it expires.
+		 */
+		if (ns == 0 && (cycles >> 32))
+			ns = U64_MAX >> timecounter->cc->shift;
+
 		return ns;
 	}
 
-- 
2.43.0

