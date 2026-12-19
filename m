Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650417;
	b=EE6bo1lFt10VGGs/mmnsuerbNW4G0b9/EA4Y9MUp2uCxKQAuQ269A5l/ZTuEKJaWBdvn
	 aLtelKajsluwUZEb8SDD3GZ8Id7An1L3z7onq4BHvL80Q7CajqflNIgDc1qAVqsLSgXXO
	 3W1xR/Rh/IYsqnSHqkWYz48MrvG9GiCMrBpi263IOM+mk8xBzEnXTpM5y8Zivl166SEPd
	 R5K77W4MI9IQbgGKM85AN5WTzW30hisP/U2Pn/fF9b6PBhDf0KSoRz0tfS8BLBFKXKje+
	 D3yQcIigEqsDBnt6BheHWDfP3lD8nCKH3Boh7ma8+Wim08JwFTp38wzNgl8TOaiL9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
	b=ACVKOp+Ks3flJeh8mFPyCaxO58kxcY7C0QLLcCO7/0H7Nnk3xO/pwD0qw9ZWhWaQ+dIu
	 SnIWMPmN2i9pcuclqaunNvX6s57CvyHYT8winyHJ4CkKQ2uDUm8a1u7T3Hd92bG3BYGgE
	 8d6gZKOFxn1W133C5WDSbNYpoSLDSSCzWglE31YpuESjqDhqt37Nn/unxJme6r09U93bJ
	 AiDZrs4zWtYZwfguOVaric0TKK1zWfwpRq5fVe7YXoa4SazK/8/LQpcwTQ/AFMLX2BkaI
	 9vN7CaLVdo2kvS6spz/tth4bv+yUXjebRD4jhnxIagXEUeLXd2zCQuBvOzabINgIM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClllDAET;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4B1606A33B
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 03:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4B1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClllDAET
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd84544573so19386645e9.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650415; x=1798255215; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
        b=ClllDAETJH7I8GiCYx/rJfOLWu2xGCN6Pk9cgOeuVbh888limRWPiX47QoAiZIFWpK
         EkqtEujgOxJeztC0gHKDFwmnVHcmzQ7cu/4luUq8qErY0JNTCnhue5vT7OLD1VXlQjQg
         h7+o1Uc5EbUYyzTkQLoSsVGCJiVzBFbQbIRQBRIgE/AamgJBGzxoe2lU6ozM5YKXLi5H
         LS4FrysajMS2CKL5J41reDQ7XbgwvdMhiGcFQNFv0qPCK9w8GkzomxJmcm0m/bpZ/mLP
         HsGzS8IttzYS9T8CqXJR3hMxizPMy1KNNP3Z6eWloHzwYCB73/UDIHOcO863vRNOMxPM
         StbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650415; x=1798255215;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
        b=JIBIgzKjhkDBVhsFERMyncKC61UZlhz6v76RNiKtYTIwxRwsz8e1mCQ3lsrlp04gQI
         RUgEQmnmYb2vRMDfI4W+kpP8iRdZiFlWSuth9V76erZFPFiG+8qKeB9Xb3tiNh29Xznm
         LQZZdTI7BtpeYNlYWSklHFQugEfwrV0mBZ+tv1UmXLmjNuAjKeqToDKDJIYSfwfqx/7J
         TjCcceueNv5Oeu4Cq+492FxjIFOXsBukeFIVoqHKznmXnXHN0m1ZvUXt34/pHAGBL/BG
         1/bHnAK976DKLnrEQ9OBV+7qMH/ZwtMvzuHbROGImdOjoAVBHw6B6BCZvRVHoGnnWdsO
         xyjA==
X-Forwarded-Encrypted: i=1; AL+hErHGP6UXfU9hP1+SLKCkeCkeNQDQSn2wpueG5ijSwNVoifkGcY+u/dQSn7rZtZSD0UyUIqOAIOJmPEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjT5V5xdir5x22aaxQu8FEqsX8+NRBwmBsyqaqX6ayKUYW1+Hu
	G/iJKJfAHRW2X3iHkzkSWmKLM6d0VmhCXMtBKaSQq7wVLE5OLiPR5Jit
X-Gm-Gg: AZFdTZcMsabPdIVobMRRBen05zFWWadrJshoZ62LwMGQDuPbLS4h916y60FsNvql0DN
	MWYcYwzIMxAiwtTjFgtCdJW1poeveRSHffCWc1zAipmmgEHev4dsrLJ2v95OkiC3n5+9UAkuEju
	jeVcm4DvDciRI//ioZ9uY4YmZWc8+7T6+V6DNCKbcdV/ewqQRMoz3l+ki1IfK8o/7YwEsLO9dvE
	GJ40d9Vw7LQ0U2kZISo52np15mWnjKmAZ9beEkX/1hHFtpRDc9iBnnWwvu33XdYx/8Lmvj7O9Fy
	ZujkVHbZlxGTdRf1SYBuNUdDSlyau4860Bh3KqtoVw8GM72b6cbF6NOQ4mVuyD12UM5QI8T0lMf
	uFev+kaQnHVE+R1pqnZTq/upLTbBaDdkAobb2gV9kur9D9H6IKAN2MBTfV62fiRZ7n7t1NGr8Q/
	eXHagGh8D5Vypvt1hFBoLQqag/U9yNN7XkHWJrQWDwsdm3ouMChm8fHhbLUgosEG6OgickOeUgj
	a0eMCmLdogQj7Qdnpk/yIWw0mkML55iSJyeDMZrzn2Fe567vAnIC3YoiwfFynAwR1G+bY4FMRZF
	WrK7wOH0Ejp+cqhUm7xUEiV+VcnusisDqNHP+l13MfZqqPpYKXxVE8EBAqj6kkHT9CR79pFiyvA
	mS1s4lhd+UypkcEC1ie/NU+U7YX3bVLqOGmm2+lIlHgi6raoVxqfkS+VWSRbxZsM2EzysoyfY3v
	AO6SKV5cFhhINKXiH+Jk7VsTveVIenpLqcJxRYbg9ead3qkVXpWO8m
X-Received: by 2002:a05:600c:34d6:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bdb24edcefmr4409445e9.3.1797650414768;
        Fri, 18 Dec 2026 19:20:14 -0800 (PST)
Received: from MacBook-Pro-von-Karl (dynamic-2a02-3100-b03a-9601-5141-2186-82cc-84e3.310.pool.telefonica.de. [2a02:3100:b03a:9601:5141:2186:82cc:84e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm37711565e9.11.2026.12.18.19.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:20:14 -0800 (PST)
Date: Sat, 19 Dec 2026 04:20:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Thomas Gleixner <tglx@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Andy Lutomirski <luto@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Wen Yang <wen.yang@linux.dev>, 
	linux-trace-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/9] rv: Verify generic IRQ context transitions
Message-ID: <ayX2H42VSuCT45AQ@gmail.com>
References: <20261107171252.25090-1-kmehltretter@gmail.com>
 <9419fa94de8acc8f1ae445004b77d20d0be3e98e.camel@redhat.com>
 <awq_lh1x7P6NQrx8@gmail.com>
 <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>

On Mon, Dec 14, 2026 at 09:59:07AM +0100, Gabriele Monaco wrote:
> > For irqstate, I injected faults on arm64 and x86_64, with and without
> > lockdep, and went through past IRQ context fixes:
> 
> How do you inject faults? Do you change the code to allow some unexpected event
> ordering? Or simply simulate events in the model?

I patched each fault into the kernel code and booted the modified
kernels in QEMU. The monitor saw the events the patched code emitted.

> So if we see something like this on a real run, do you see a potential kernel
> bug tied to it? Or only wrong tracepoint reporting?

On arm64 I paired irq_enter_rcu() with __irq_exit_raw() on every
1000th call to the exit wrapper per CPU. That balances the hardirq
count and annotation but skips the pending softirq check and
tick_irq_exit(). There was no generic exit to trace.

irqstate reported a new hardirq entry while still in hardirq context.
So a caller choosing the wrong helper is enough, without any broken
tracepoint. A missing exit hook would give the same report, though. I
haven't found a real instance of that pairing.

> > - A leaked PREEMPT_RT serving-softirq bit was reported first by RCU or
> >   lockdep, even with lockdep compiled out.
> 
> Do you mean even without lockdep, RCU would eventually report it?

Yes, in all four RT runs with lockdep compiled out, two with irqstate
enabled and two without. I skipped the decrement of
current->softirq_disable_cnt after the softirq exit event. That also
skipped migrate_enable() and rcu_read_unlock().

rcu_note_context_switch() warned on a voluntary switch inside the RCU
read-side section. In the two monitored runs irqstate later reported
softirq_suspend from idle.

> What bugs are you referring to? Can you think of what is the rule that is
> essentially violated? Would that fit an RV model (e.g. DA/HA or LTL)?
> 

In commit f1a83e652bed ("lockdep: Correctly annotate hardirq context
in irq_exit()") the rule is that locks taken in tick_irq_exit() still
need hardirq attribution. I moved lockdep_hardirq_exit() to the start
of __irq_exit_rcu(). v2 and lockdep's own checks stayed silent. An
added lockdep_assert_in_irq() caught it, but that needs lockdep.

So I tried one more arm64 RT build with IRQSOFF_TRACER=y and
LOCKDEP=n. An extra check in the exit probe found hardirq_context zero
with hardirq depth one. A local WARN_ON_ONCE() comparing the counts
after tick_irq_exit() also caught it with irqstate disabled.

For commit 0a0e0829f990 ("nohz: Fix missing tick reprogram when
interrupting an inline softirq"), an IRQ interrupting a softirq
started by local_bh_enable() can't rely on an outer IRQ exit to
reprogram the tick. We'd need to observe when the tick needs
reassessment and whether it gets one before return.

Overall, I haven't shown that v2 catches a bug taht otherwise needs
lockdep to find.

RV itself might have a use for the entry hook. On x86, sts and nrp
miss IRQ entry for vectors with neither an irq action nor a vector
tracepoint, for example the KVM posted-interrupt wakeup vector.

I forced that vector into the scheduler windows where this matters:

  sts/nrp subscribed to                false reports
  all existing x86 vector tracepoints  18 of 18
  entry hook + reschedule_entry         0 of 17

For nrp the extra entries also hide a second preemption without
need_resched (the nested preemption caveat in the docs), so it fits
sts better.

Lot more details:

https://github.com/kmehltretter82/linux-rv-lean/blob/766a3b52b6133469067fa68b25c03deafc29104f/formal/upstream-rv-audit/irq-observability/REPORT.md

Thanks,
Karl

