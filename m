Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652756;
	b=mzVYKkdHAI+gzl4z0Mo8bTW3HkzLvBO5Ucg4I/sn3TZIv9MJf6qtLEZ4HwsprTXOeZMR
	 tw1GcxOcNT2XAxKg6RnL81hRL7JRoP3qN6E6OYvXvYaXEWb1cnixTL3ffqC4a8c6Yo1Hn
	 L6duM6UghMvpwbsAjoOscXHZGSP5KGHaI6RvZpwfWmmCal2X7twjaCZdsHqSvU5r5zvlr
	 /Inj0/g0K9nEJMHrUMDwCF7KNeXUiCk89ARpKf3l4M2ZlTO+wkMK76ph2qy9i8RvzCigy
	 VvWEFBN8pA+L1Y4gtLHHtVVwfKc8/ffjWz6had+CRbJQACQf1h6aWiEcBrR1wulARcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XLT+xsPku8GGgfsQMZ98QnQlsY3JGUWGwfvBdqcwOhs=;
	b=WezVyUxT157n+Ezt5Ewp+ByHE4yYjZtFzjIuHYiMsvlMJIlk3iE0ji/pbtfH4K1xtNA6
	 ndj4je8YZCu/WkZjebRv2fMWN/a7z9HoAK9nE2hwlfWNpeEQKV44tGTP9wLmRQGs59/nM
	 dN3smkII2Ck6YNDKXz7GvXHzjziRAgtZz/v8HxhI6bDPXLvqnMS1bUKGuaA47Lf+d3P54
	 /tJcwSL3YIjx0Nwhclr9dbKADaD6g4ARkGpghCDTQqNawBqxGV4cgSum9bH8K+5IsEiaI
	 9xD/EhZHsxGNhbYwwbHLLwMOn7rqY+kfcTDM+uaGPe1lZzMqQ8kZwqljD1EDknAvVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SQ7SaOBZ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905A1606A683
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 17:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 905A1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SQ7SaOBZ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566cf8359cso1141775066b.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 09:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798652754; x=1799257554; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XLT+xsPku8GGgfsQMZ98QnQlsY3JGUWGwfvBdqcwOhs=;
        b=SQ7SaOBZdR/jXHHdmfXfQBKU0zkyEHkE0IwIWlNBHm1k9YGRiGi3zzCSH3+jIGR4BA
         Z29rzYQtMHFqKX5ZYqNnEGhqUGVS2GOT4omUOVzA5i/QvIyO4d4uUjmflEK5qmKcGfl8
         fRBblrmRikjP/MCd39/+RSZefuk+s4CtsUaBg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652754; x=1799257554;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XLT+xsPku8GGgfsQMZ98QnQlsY3JGUWGwfvBdqcwOhs=;
        b=T6iaKVZNZjrU4FgBhJAsd8Y3GzBhcBULSXAP0GKqO6X46aD9qVnzExocnEf7k+XjvS
         nKaPUAV1H87oAQ4Fe6NH8W7RB30ffY9XETcmhNYaedmBlK6p49Z8plEwLR7/+l1Nl2LC
         r4hxEC2Prvct7gJ1ZNmaYIKV+mbb4I4eFT5C4grwUx2TPR2ncl7K4ndRU48SV5OHeGij
         p6/2gcWWfFc4J3SwLYf02gAOrDyClbmT0FGopgk9z9wwA+BPWYkH2pYHkLs/njNN6Mei
         h/jYWr7p7wow/50x+RHPmU3bkXxVE9aGkL+E63y7Gk+33j/L8og5vXETn1Qy/8VLAO2e
         xjjw==
X-Forwarded-Encrypted: i=1; AL+hErGGTNk5yU3rb9jLGR+JsBaNEhasnfPVJj9Bl67S37TlTU2geg5zG/Y278k5Xqec84RIoKXpOn01O4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMx6SSNbF7gCdXmyr5NfJSHuQklPNEyTTCEgDyCV2gQan1hVjK
	43wCiAeGSoVNdVi2BSyoankHIXmoTVhvnMhSXcakFl7cxu/jiqkm9TmG3KwRD8XwJZ2+djpCCGV
	P+D14Ce8=
X-Gm-Gg: AZFdTZdNxLXLj1mtqIY5QM/7yy9fYuc2PrEYkBNWf7EsmOGbc0stK0xuHzTO5LHsjJP
	9DUxY1Giu8P5axyrlh2vT+Xf3EHSydyK1HBEnSQkWimoOO3RIYIBSISM5HOX3M/G9eHI35bZW1i
	djQjk3SHrpsVvj2nEsgSGVOxpD7MLANV4tUz/lzwRdN4MncxhWcs+DKC8BAxXKy+CjvF7FRKGWl
	gA4nBO10C2nbbIrwyzhkKGa80UXAGBNXcmx7yxAXKKyV6xHnt1ZyHvcbbHFZedswtK3z0Y3AtF/
	6EGcTFcqYcmNKwmOPpPyETo7r3j82AvespqKyfa4G0OdTmS9uKryBftUIRu+AaBM50X4AUeg+ck
	AtUTI6x9pJGzTr78m019O+RWLaObtVkcBHD9elE2A1FJem3wwBPngsutkdQXH7MxtObLpmhGJil
	DnoX0Dkq0D7bzvOHP/AFJKOtM3+dAK9SRgpd6w4hxk01JtKZsSTicn/HbAruLy854SU5nNr3Ibr
	6LgE0E6ve+d7T+BeiKdlLGSggV0UDf8npSgxBOV3B+CIo0qYAurhVMhq1RUD1kHyyHBhb32ALNC
	AlhsgWNIayJCJP6NCQiJFeg1igMg0gNtcmzoTUvR/3s1VUQXZqxHcTh8ko93CbvDE9wUZ6/ICUj
	MU1Mm+RLMHMcoYfgVRJn3TVoH
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c59ea80eea6mr1663158266b.35.1798652753720;
        Wed, 30 Dec 2026 09:45:53 -0800 (PST)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com. [209.85.208.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f58b49bsm447782466b.15.2026.12.30.09.45.53
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 09:45:53 -0800 (PST)
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so3466364a12.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 09:45:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZ2ZYYDlR7eUHnYv3IfVkFd9m2rfiqSB8k8I2zW60OjBKqYiGIdy+NS0wH/35Y/VdKB1DQQQaq8Jw=@vger.kernel.org
X-Received: by 2002:a17:907:9610:b0:c40:b59:f with SMTP id a640c23a62f3a-c59ea92f4c7mr1437388466b.47.1798652753000;
 Wed, 30 Dec 2026 09:45:53 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol>
 <87cxqk3we8.fsf@trenco.lwn.net> <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
 <azSE-kw6Gw1QfUr8@wyuan.org>
In-Reply-To: <azSE-kw6Gw1QfUr8@wyuan.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 09:45:35 -0800
X-Gmail-Original-Message-ID: <CAHk-=widS0CR7m6v_LXEhz3UBbC3fzuts6rM9r_rXy6zVdyb2g@mail.gmail.com>
X-Gm-Features: Aa3M54p2y2sjMi9rMklySvt7DBjutPotSfAiFWnd99vD5X__wiyl7XKlagA3u74
Message-ID: <CAHk-=widS0CR7m6v_LXEhz3UBbC3fzuts6rM9r_rXy6zVdyb2g@mail.gmail.com>
Subject: Re: Acceptance criteria for documentation translations
To: Weijie Yuan <wy@wyuan.org>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Eric Biggers <ebiggers@kernel.org>, ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 20:14, Weijie Yuan <wy@wyuan.org> wrote:
>
> I have a bit of a impression on this. When just double-checking if
> there's something missing in my review of a new translation,
> sometimes LLM would told me: "hey, I think it could be better to say
> like this ... But it's not on the translator, it's because the
> English version is not that accurate. I (llm) checked the source
> code foo.c line 10, so it's better to write like this ..."  But
> still, we have to take a closer look at whether the llm is really
> finding an issue or just nitpicking.

Ok, that's an interesting different issue with our docs: I doubt a lot
of core kernel developers actually read our documentation very often
(I certainly don't), so things likely go stale (or were never quite
right to begin with).

So I asked my tireless helper to check things. I limited it to some
core locking documentation just to do a quick run of things. Quoting
the summary:

 "It's common, so Weijie didn't just hit unusual cases. I found 22 real
  errors in the 20 files of the pilot (39k words), and 11 of the files
  have at least one. I'd say 9 of the 22 could lead someone to write
  broken code or make a wrong decision. I read code to check these and
  ran nothing.

  The clearest ones:

   - hwspinlock.rst:326: the example code has the hwspin_trylock() test
     backwards. It returns 0 on success, but the example treats 0 as
     "already taken". It has been that way since 2011.

   - robust-futex-ABI.rst:182: says the exit walk handles a million list
     entries. The limit has been 2048 since 2006, and this is userspace
     ABI.

   - vfs.rst:901: says that without ->writepages you get
     mpage_writepages. You actually get nothing: do_writepages() returns
     0 and writes nothing.

   - vfs.rst:774: says adding pages to the page cache needs
     invalidate_lock exclusively. It's taken shared. That came in with a
     2025 commit that was updating the docs.

   - filesystems/locking.rst:597: says ->fault runs with mmap_lock held
     for read. Since 2023 it may hold only the per-VMA lock.

   - preempt-locking.rst:88: says holding "any locks" disables
     preemption. That was never true for mutexes, and on PREEMPT_RT it
     isn't true for spinlocks either.

  Nine of the 22 were wrong when written, and the other 13 went stale.
  So checking docs only when the code changes would miss a good part of
  them. Several also contradict another document, or even another line
  in the same file"

I didn't check them all, but the clearest ones are indeed pretty
clear. None of it strikes me as some huge problem, but I think that
first line is the interesting one: "It's common, so Weijie didn't just
hit unusual cases".

A separate small run of "random sampling" of other docs found the
results from the locking docs were representative - the random
sampling found very similar error rates.

NOTE! None of it makes me think the errors are catastrophic. It's just
'not right". Examples from the random sampling:

   - iou-zcrx.rst: the setup example assigns khead twice and never sets
     ktail, which it uses later.

   - sdio-function-drivers.rst: it says the SDIO irq handler must not
     sleep. The handler runs in process context and has to do sleeping
     register I/O to clear the irq. The document's own reference driver
     does exactly that, and the document is less than a month old.

   - cpu-hotplug-spec.rst: it recommends additional_cpus=, which was
     removed in 2008.

   - cpu-hotplug-spec.rst, again: it tells firmware to mark hotpluggable
     CPUs with just Enabled=0. On bare metal we now ignore those entries
     unless the ACPI 6.3 Online Capable bit is set.

   - hdspm.rst: it says to use a clock source control that went away in
     2011, instead of the one that actually works.

   - hdspm.rst, again: it says the mixer control takes two values, but
     it has always taken three.

   - pat.rst: it suggests set_memory_wc() on an ioremap_uc() mapping.
     That does __pa() on an ioremap address.

so it's a mixture of just simple copy-and-paste errors, things that
have never been true, and things that have become stale over the
years.

I think the automation could be more than the translation side.
Judging from my quick test, I suspect somebody could just run a quick
"fix obvious documentation bugs" with one of the better models
(obviously I told it to not be nitpicky, and to only look for strong
statements in the documentation and then check them against the code).

          Linus
