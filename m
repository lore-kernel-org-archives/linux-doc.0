Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543405;
	b=z4XiqyPSXwet8tJ+v1Jeks7xpF42UAmJtY4OHzEHtwB2UUy8MhbOqZEuX5Ct3ab+FVPt
	 q2fQl7SarzgOGFAu4RmXYlbTrzdk0tbWC64A4TCXZ1mqPJ3lv2Gdo9tG2jGwTfCkL/I/h
	 d7BVNMtRIorrqazDqqwsV9qtOf+qVPGS6SrXwGGF9ExmaY1xQssbu7WnuIe4v2iiMZS65
	 I0dvdM2EE9Rid09v0pMJlWSTrXAJpHWpfRoFTWNXCNopwGIjt3xmQZq5sWdYEVBasowEa
	 dFzpFywCvhFBHMlKqNeUDONcbBAkDuyw60Nhj+/JPZebBknBp4H65YrYL8HEy08RKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
	b=MB5jCe7gVV5+jJKBX3lcPpZ+WhHNXFyH+Tjkc3hHr4CoIr1eIlWn7nDT28/47QcZO3tr
	 +KpgI0C/+D9XV75Pqi94X9o1yFR1GX4L2/FtoDhd7lebJD04XwB+HSKR2HLhMSQ7wE5hU
	 AvAEi6/MTDxNba0Bwt9PwymMNNNGTb+XYIzzOcomwp6iJks0u/h/+J3ak0srP707DzybL
	 jMovHLOCdoCOzRnE1kGPY6PPAmyjoMl/91K7Vlytar5SgZpM++Pgo4EECTSXe0Q18ZfMd
	 xtOkTpWeYHbIX9JbMbZT2dTwD7JzfDdHVwrSW8ns85Mq7MwnE/ilWy/gWnGfbrI5nrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UryzZgLf;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165EB606A684
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 11:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UryzZgLf
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3924316f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543403; x=1799148203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=UryzZgLf1e+vsEmFtzQEGm+TENOs38ot8pZUrKx33sAj321dCY0qWk6/MHsbxGmHzz
         6HO/cTg+xg4BDDSdTnB0epb08ZlMxfwgoXjOwZdblI/hjYTeF0aK1zxW0HSm5qohgWaR
         Tqv1S12QQ7cVnxzRJvWlk6GA7bzi9TdTUTQmYWzkBCBBwsgGu3Sv+jgE82k3gn/9G7Sb
         voNKVfXIy6dfO7lgdjYztvGUPBFBm+AJ6BWrEehcxSDxkzkI4Vj0JsVXAZCS5GEUuCFn
         5yaj5ZLxyq7I1Q88bVBUa3eL5L0v/RrzWI5xzyFSuv7H2w4TbH8W9SrcdPhkSl/uJ7Il
         CSrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543403; x=1799148203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mK1BJEjZHeJhfjidQPX51/cP04mL/MgCS2As9wHuJDA=;
        b=tRur3zn+3fyxviDgSGNm3AxzZkpuVr4cEjEa+MeMQ1OncCu3AQpX6leYZovCs6hH6P
         WQjL1RPmwEkDUe7poap6xgzIUJwe7aRzbLMV2m4jNFIOvqiy+LnjG9Kui9kb9iO61m/N
         W5IFNbvv9KTS7BiCVMr1OlHA0gJhcOHAm7ex9/7/Rpsx1c80e3CnKlMiVm2yEMHZbIhy
         a1AMDuZ9hCThaBZZtBF7aMdUN39V6BNK+nR+3Gra8+VTQKNPNJghpQg38AqwwS4svvah
         dGrfx9WLh9w7XJ+Lea1dTCfuKJdt9/wIzerVbg163oOnRJPeoutTOd8acbmTu6PXD5RN
         ch7Q==
X-Forwarded-Encrypted: i=1; AL+hErG/v8kjVl7rg322cDIIiqixbYWX0od8B08mgnIV5WrfFYQIh9+BqfQQ+hVuBtIruH63CJ4fgU/fIjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF97HX7HipL81pzq6cfKbshorKBewex30MXS4QTZ+JkKXXxFyYd
	GSy+JrR1oy4vrNsipzNAq3gg/VvMyu4H3cpf17gIkMn2ubC4cnSMQeCM
X-Gm-Gg: AZFdTZeyumW9SOCL0KiUWG3/XaYAYb6YtClqC2swWqfy2Ru5RkU0Ef9mWhusg1EYqgo
	KSo6rfRMA03VbaW817FmeXio5uk5PuBBN3LEzKpeeJ8stqPzltMddLYer2U6Z5CYzzDBHbZMwZw
	2gF5ZqHsxc8a4OLfwAix22XnxPGXT/BsdIjvO6JXAC3+qL2UAjzpiU9zJSfrz16wEO60tZBKfA7
	3bhaUhwHgYYSkQyw6KOC1kuyta5Vi9j5t+pNPqYYC9e41VvfOedOtu/ICaHJ0xdmNFzm1Dv9xAn
	bOAT4NjsFNkalzCvViXWeoNRsX6e4Lyxt+k1op4BhwvvBtq26A/3NbhpiK157rTdle2wpqvKE+D
	oHSSLm4SP2TEz0B2FJMpFn72Zm7Vh3VJWL07LjCGuAdYYLW00va6ndeCOfzdDvYdtABenjTtGCp
	DRw4zeGkrUBU/l325q7FGqPjummN5/KOVYtFukG76Bj0e1gPMiNxL8os/m5SyA6ZBxEnsFMamMg
	1tRuewxvY4M0lSKvtRdp1vzeItvh+x0Ks0D+CrfaPv0gHR8RVOfFY31OuR/nsAyY8yDTf5IOjW0
	2xXGiUOpuKVpLDIRW1EZsc6Tf4iTyH1QDE+coXkZgXS23XvNyvoWzXfecKN7bfAIJUGGuGNUvza
	/Uw5uZHGS0wiODA==
X-Received: by 2002:a05:6000:25c7:b0:4f1:61be:3931 with SMTP id ffacd0b85a97d-4f161be53cbmr14729184f8f.34.1798543403074;
        Tue, 29 Dec 2026 03:23:23 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm11330416f8f.22.2026.12.29.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:23:22 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Joey Gouly <joey.gouly@arm.com>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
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
Subject: Re: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Tue, 29 Dec 2026 16:23:14 +0500
Message-ID: <20261229112314.369596-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87jyksmpdf.wl-maz@kernel.org>
References: <87jyksmpdf.wl-maz@kernel.org>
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

> What do "early" and "late" mean here?

Relative to the deadline of the guest timer. The host hrtimer is armed
for the ns returned by kvm_counter_compute_delta(). If that is shorter
than the time really left, the hrtimer expires before the guest's
deadline: early. If it is longer, the deadline is missed: late. A
wrapped result can only be shorter than the real one, so the hrtimer
can be early but never late, and kvm_hrtimer_expire() and
kvm_bg_timer_expire() already deal with early by checking the deadline
again and rearming the timer.

> The wrap period of the 1GHz counter is in *years*, as per the
> architecture. How do you end-up with a 31 bit counter?

Sorry, here I did not mean the counter. The 36.7 minutes is the wrap
of the 64-bit product: (cycles * mult) in cyclecounter_cyc2ns(), not
the counter.

At 1GHz, clocks_calc_mult_shift() gives mult = 2^23 and shift = 23,
so cyc2ns() computes (cycles * 2^23) >> 23. The product reaches 2^64
at cycles = 2^41, which is 2^41 ns at 1ns per cycle (~36.7 minutes).
Any deadline further away than that wraps, not only an all-ones CVAL.

> Not sure I get what you mean here. A timer that is sometimes wrong is
> always wrong, so if you think anything needs fixing, please say so.

The bug is that kvm_counter_compute_delta() can return 0 for a timer
that has not expired, because the 64-bit product in cyc2ns() wraps for
a deadline more than ~36.7 minutes away (at 1GHz). 0 is taken for
"expired" by:

- kvm_hrtimer_expire(), which then calls
  kvm_timer_update_irq(vcpu, true, ctx) without looking at
  kvm_timer_pending();
- read_timer_ctl(), which then sets ISTATUS, so the guest sees
  ISTATUS=1 on an unexpired timer;
- kvm_bg_timer_expire() and WFIT, which only wake the vCPU (harmless).

At 1GHz, with an all-ones CVAL, the result is 0 when the counter is
2^41 - 1 (and every 2^41 ticks after that), i.e. for one tick every 36.7
minutes. Any evaluation that lands on it gets it wrong. That is about 1
in 2^41 for an evaluation at a random time. I dismissed it previously,
based on these odds of occurrence.

But the hrtimer recheck is not at a random time. The hrtimer is armed
for the wrapped value, so it fires when a multiple of 2^41 ticks is
left, which is exactly where the result is 0. For example, with
2 * 2^41 + 1000 ticks left, cyc2ns() returns 1000; after 1000 ns there
are 2 * 2^41 ticks left, and the recheck gives 0.

What decides it is the distance left at the recheck, 2 * 2^41 + delta.
A late hrtimer (delta < 0, the usual case) gives just under a period.
The result is 0 only if delta is less than one tick after that point.
That is rare, but much likelier than 1 in 2^41.

This can be fixed with the smallest change that restores the contract
of the function (0 only for an expired timer), such as by the following
diff:

@@ -251,7 +251,13 @@ static u64 kvm_counter_compute_delta(struct arch_timer_context *timer_ctx,
 					 val - now,
 					 timecounter->mask,
 					 &timer_ctx->ns_frac);
-		return ns;
+
+		/*
+		 * 0 means expired. The conversion wraps for a far away
+		 * deadline, which only makes the result too short: the
+		 * callers check again. It must not make it 0.
+		 */
+		return max_t(u64, ns, 1);
 	}
 
 	return 0;

Regards,
Haseeb
