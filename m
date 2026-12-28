Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502289;
	b=3gCLYbJeHxLVrfguwi8NtWSzdjZTTuFlYwJ/mCchew7+l4WNPeCkQYnkqsBmvJiY0Wof
	 xTb0edghDrbxxJueAFlWB20zPNHBTdxE4/4gIx5fM+psZP5mveWL4kG22rxDpNEF6DovS
	 ESOAOgzFEh6IHKOqau3VCoSUiYmZiuPy+MHvXUZ8GMSdkgYHqGzCtBLpF0ZFnniz/JBvc
	 g7546HMSh691Lvtm/OubJRh+mqliMdoppkf2THYbGEeIPDmqbJGTSiOFlZvPYQHGOMYCg
	 gapucvR0OawQQgKmrzfOIc8MYky7ee6ruEUgA+OVZuYXjcZaIKiMaN1k0qr5sY2NPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
	b=bw9AeAm+Sh+fMCgMYlybBiw71triYQ1tU+0GpKUSEqZ60pgeav4EPxm61wi1UxKrNFv2
	 3vFQ5vLh2j/yEqfyzZXepLikIDBSVeKmEhb2w86gxxkon0ZKBc40oiDncr8W1aNOqfTSQ
	 i+UFhj3hyMfHZ5+BXLFSwluC0Z4jeOT6rFVnktyhR9tJjmUKAAuFQpvwST4BjERZzKxQc
	 R5rPgeBzAd6jPX84ac0mr2Q4HjpPmP6eh+8r051JlliPvjGAT4ehPxAmSrtFScoWUJYTW
	 D9dz0NX1iyamgxJ2CEpyT3e7ovEfpWLqfcvPwzR/MOfZ/hwHoHxZwip+1SEzC423uyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFFvNz3L;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EF2606A330
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 23:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EF2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lFFvNz3L
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1522692a12.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 15:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798502288; x=1799107088; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
        b=lFFvNz3LYtwAH433zOXvTe6mZNlyMCZkY+f0DclKoZyZv5Zgoy4wVuI/j6nGtOc8tr
         OW7T4z2hhTmS3jmsiHKCoPtKjFbgxZAJRevSwXHuPpzFZAqBb3HsJUqHJEvO+09dH76F
         y092aDlE8YPvuJZ7hHSBMaTAnp1J2PQ0kj/yjydLktPabf0GAaQv9uV5/530KB4tecsI
         pzXb6r6j9QZfo7G04xMqIFaNGh9ACMBh2yicQ8y1MA+iSRR9JmEXJcQxpJ/mZLrmK2h9
         2/U/otBOePmCcBVxO+SgpmwzPxtMrg0USGnNHpwUXc3Ma0wycJOMuhcWMYtDW2sS8bmc
         5FvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502288; x=1799107088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NOI1QlGbEWo9ivNQLrs7PupGWba6Qh0m+4wypLrHP+Q=;
        b=rHcCwgJfdjEMoCTceltgvZzFgMTAR256jNKpUUi6cCSxRxKGGH8DhsnucKEFMKCiIe
         izvmJSuAYCboYpTc4RgQLrzrXEXIA+XxQ3S6uuDHRrpjzpeH62nsO8UaaIwqGVf1/Xop
         uBDMQga5Am9x6oeNgjuaSQ9IDNzNcuIDumusxt65fwz5JfHHiHXPibplphwGq9P0mLNG
         yN9JZ1yJaV36SQ+LLLuTTuBYH6VNcYY+G5QzhlyBp3hu8xzCzEaEopwhPZDz+sEqZ7z+
         nYqUa14Zaeb4Z8Tt+IpaseHfZ6co/LtQrrc02q4egd8fxS7vVicgJQ+bL+TKcvnxZ8ej
         q1QA==
X-Forwarded-Encrypted: i=1; AL+hErHd8VCHXk6Vu2fW524U6duR+lP332RVWaIFOb5HTQXSB91GogElJtcUwYHR6gLuyvOA4Cgd60XQMno=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4cXfkoZfOsYhghgQQQYmhFlzML5YkRjE7z3xGThMTisiGLWR5
	WMb6uJdyGGWqqrdJ5jIO0FxXMVR8HIrOm6TBxfXhMqZzwTvsOoc4ySn5v4rKHdgBCA==
X-Gm-Gg: AZFdTZdEPvd6qcw5GzsX1DKv/I6GSEypDiDYdZr8b+PcCCXQjOOkSkF+oT9kxqFhJ6w
	8g93uLQ8zosERlL2iiczVanJ4qIrvBqtotzL2B0B6zZnBq5q/Yb9cnlsSfz2OZZ04I1zgXjcCt4
	0hQzOp/n5b3PjSFNap433xfk/CqfeXRsjjZNCDmJvNBpI6ph/COnynSuA2Rxvcrz13TZMkKTjKo
	GiYI2WgJgpQ1lWnyd6LYKpx+xezrUJQUPpt69ZlkYIOX4jkPr0j082ra2AP7ITmh/1wKAuO07oF
	D1O+ynDymx/iocMprGuGhkSAJ/Uxes0RwhD5IId+C08i9O60IqE8nkewslj2xeTDYPz/effOaBG
	TEZn2QX7+0J4zZDfSJrD18RL+l+UQZ4GuLePBMdThzMfOR5YLWpzXWeafqiHW3syI9YY1rju4Pg
	kzFzEiPMtEhwSX/DiG7GRwYtDYh+nl+fTP+Wyde5djjo6GWs3TZpsbNRqvubwTrNBhFW2uZuFMa
	vbewvs4Ou18iNf6HvI7qyljqmXknkJjUjyuXneDn8Y/R1mUzKpcGUj/0gM9ke08icl8T2UZnMwe
	PhkzKdkrDKid/okF4Rkif0s/bYW5iM7QkG0KXEMfYRssN/TCl5RfO/Dcf51GA8YcTnv5gjWHrJa
	+OPDPhRvEA6AepsGu
X-Received: by 2002:a17:90b:1c09:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3bbbb4a87a5mr16683570a91.42.1798502287537;
        Mon, 28 Dec 2026 15:58:07 -0800 (PST)
Received: from google.com (174.29.83.34.bc.googleusercontent.com. [34.83.29.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm49094422a91.12.2026.12.28.15.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:58:07 -0800 (PST)
Date: Mon, 28 Dec 2026 15:58:02 -0800
From: William McVicker <willmcvicker@google.com>
To: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kernel-team@android.com,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND
 PMU erratum 3006395
Message-ID: <azL3inxQcvciiPoU@google.com>
References: <20261210214539.127240-1-willmcvicker@google.com>
 <20261211205307.GG7232@e132581.arm.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211205307.GG7232@e132581.arm.com>

Hi Leo,

Thanks for the review!

On 12/11/2026, Leo Yan wrote:
> On Thu, Dec 10, 2026 at 01:45:36PM -0800, Will McVicker wrote:
> 
> > Erratum 3006395 is a Category C erratum affecting 17 PMU events on
> > Cortex-A520 r0p0 and r0p1 (fixed in r0p2). This workaround only addresses
> > STALL_BACKEND (0x0024), which is the only affected event mapped to a
> > generic perf hardware event (PERF_COUNT_HW_STALLED_CYCLES_BACKEND) and
> > the only one with an available software workaround.
> > 
> > Hardware testing on affected Cortex-A520 r0p1 silicon confirms that
> > enabling an event in 0x003A..0x003F in PMCNTENSET_EL0 ungates
> > STALL_BACKEND regardless of its PMEVTYPERn EL filter bits, including when
> > all exception levels are excluded.
> 
> A nonzero STALL_BACKEND count can still be too high or too low. For the
> consistent counts, the doc [1] recommends enabling STALL_SLOT_BACKEND
> (r3d) and at least one other backend-stall event, such as
> STALL_BACKEND_MEM (r4005).

I tested this on Pixel 9 which has the Cortex-A520 r0p1 (with an
unaffected Cortex-A720 core on the same SoC as a control), comparing
STALL_BACKEND (0x24) alone, with STALL_SLOT_BACKEND (0x3d), with
STALL_BACKEND_MEM (0x4005) alone, and with both 0x3d and 0x4005.

Surprisingly, adding STALL_BACKEND_MEM (0x4005) actually causes STALL_BACKEND
to significantly overcount, whereas enabling STALL_SLOT_BACKEND (0x3d) alone
(without STALL_BACKEND_MEM) produces exact architectural counts across all
workloads I tested:

1. Without any event in 0x3a..0x3f, STALL_BACKEND always reads 0 -- even when
   STALL_BACKEND_MEM (or any of 0x8164..0x816c, 0x00e5, 0x00e6, 0x00ed, 0x00ee) is
   concurrently enabled.

2. With STALL_SLOT_BACKEND (0x3d) (or any 0x3a..0x3f) enabled and no Level-2
   stall breakdown sub-event active, STALL_BACKEND satisfies STALL_FRONTEND +
   STALL_BACKEND == STALL (0x3c) to the single cycle, stays within
   STALL_SLOT_BACKEND / 3 (SLOTS = 3 on A520), and matches exact cycle counts
   across 0-, 1-, 2-, 4-, 5-, 14-, 15-, and 53-cycle stalls (L1D/L2/DRAM/TLB
   misses, store stalls, ALU/mul/div, VPU, and kernel syscalls).

3. Adding STALL_BACKEND_MEM (0x4005) alongside STALL_SLOT_BACKEND causes
   STALL_BACKEND to overcount by +1 cycle per non-VPU-queue stall episode,
   violating STALL_BACKEND <= STALL, 3 * STALL_BACKEND <= STALL_SLOT_BACKEND,
   and even STALL_BACKEND + STALL_FRONTEND <= CPU_CYCLES:

  Workload        Config      CYC      STALL    SF       SB       SSB/3
  --------------  ----------  -------  -------  -------  -------  -------
  dram (300k it)  +0x3d       16.41M   16.11M    1.7k    16.11M   16.11M
  dram (300k it)  +3d+4005    16.16M   15.86M    1.9k    16.16M*  15.86M
  l2 (1.5M it)    +0x3d       10.99M    9.49M    0.5k     9.49M    9.49M
  l2 (1.5M it)    +3d+4005    11.03M    9.53M    0.5k    11.03M*   9.52M
  add_lsl (1-cyc) +0x3d        8.0/it   4.0/it   0.0      4.0/it   6.0/it
  add_lsl (1-cyc) +3d+4005     8.0/it   4.0/it   0.0      8.0/it*  6.0/it
  mul64 (4-cyc)   +0x3d       20.0/it  16.0/it   0.0     16.0/it  18.0/it
  mul64 (4-cyc)   +3d+4005    20.0/it  16.0/it   0.0     20.0/it* 18.0/it
  int_div (1.5M)  +0x3d       48.00M   43.50M    4.0k    43.50M   45.00M
  int_div (1.5M)  +3d+4005    48.00M   43.50M    0.5k    46.50M*  45.00M
  kernel (:k)     +0x3d      123.73M   64.34M   31.00M   33.34M   48.77M
  kernel (:k)     +3d+4005   120.13M   61.24M   28.39M   54.56M*  48.25M

  (* violates SB <= STALL and 3*SB <= STALL_SLOT_BACKEND; on dram,
   SF + SB = 16,160,630 > CPU_CYCLES = 16,160,452; on l2, 4.5M ops
   retired with SB = 99.995% of CPU_CYCLES; on kernel, SB jumps +66%
   over STALL - SF.)

In fact, *any* Level-2 stall sub-event alongside 0x3a..0x3f triggers the
exact same +1 cycle/episode overcount -- including STALL_BACKEND_*
(0x4005, 0x8164..0x816c, 0x00e5, 0x00e6, 0x00ed, 0x00ee) and even
STALL_FRONTEND_* (0x8158..0x8162), regardless of EL filtering -- whereas
general events (0x03, 0x04, 0x08, 0x10, 0x16, 0x23, 0x3a..0x3f) do not.
On the Cortex-A720 control core, all combinations match identically.

Could it be the case that the Errata says "count most consistently" (rather than
most accurately) simply because once one Level-2 stall sub-event is
enabled, enabling further top-down sub-events no longer causes
STALL_BACKEND to jump between the two modes?

> 
> > Register ARM64_ERRATUM_3006395 / ARM64_WORKAROUND_3006395 through the
> > arm64 cpu_errata framework (matching Cortex-A520 r0p0-r0p1) and work
> > around the erratum in arm_pmuv3:
> 
> Would event group meet your needs?
> 
>   perf stat   -e '{stalled-cycles-backend,r3d,r4005}'   -- run_test
>   perf record -e '{stalled-cycles-backend,r3d,r4005}:S' -- run_test
>                                            `    ` STALL_BACKEND_MEM
>                                             ` STALL_SLOT_BACKEND
> 
> If so, I'd have the driver warn once that counts may be inaccurate when
> hit erratum 3006395. Driver could continue counting, so allows the
> tooling to choose the companion events for STALL_BACKEND.
> 
> I'll leave the decision on a kernel workaround to the maintainers.

Event groups work for targeted `perf stat` runs (using `{0x24,r3d}`
without `r4005`), but they fall short in a few practical ways for
generic `stalled-cycles-backend` users:

- Portable profiling tools and telemetry daemons requesting generic
  PERF_COUNT_HW_STALLED_CYCLES_BACKEND would each need Cortex-A520
  r0p0/r0p1 MIDR detection to inject a companion group member rather
  than silently reading 0.
- Not all perf clients support leader-only `:S` group sampling. For
  example, Android's `simpleperf record --group
  raw-stall-backend:u,raw-stall-slot-backend:u` samples both events,
  adding ~3.4x unwanted PMI samples from STALL_SLOT_BACKEND and more
  than doubling runtime overhead in my test.
- On heterogeneous SoCs, grouping `r3d` in userspace for task-wide or
  system-wide profiling wastes a PMU counter slot on unaffected
  mid/big cores too, whereas the kernel helper only consumes a counter
  on affected Cortex-A520 r0p0/r0p1 CPUs (with all ELs excluded and
  interrupts masked).

Let me know your thoughts on the data above and hopefully the maintainers can
provide some insight in what they'd like.

Thanks,
Will

> 
> Thanks,
> Leo
> 
> [1] https://support.arm.com/documentation/SDEN-2444153/0000/Errata-descriptions/Category-C/3006395-PMU-Events-might-be-inaccurate
