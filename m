Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238756;
	b=1lJzHPW4LxfjpweRzGbwSKhId5CEDzQKK8LlMG3XNDOv76cKtitck+8YnesuO0Pqb6+q
	 maQlxviGES4eogySKBCZtBQOYqZTpx5TOeCr/9wYUnvmqP2DYpGvHjc4jZgXNa7U8C+F4
	 EPrHU1NT+HRy2VEYDVEtLMh0r3u4C69u9+YXwa2ez3fpsjaUS8ZbesA5jrcyck1HHyo9K
	 WxJjMloLZrlMZNCoAUv0CItmU+k9qAniaTqjcdtuYnIVaVudNqWDRPsQbuVMtIROii7yF
	 56c9eGNqySK9i83woto86kaAf0BeXtqQlL4rKdKr9VP6Eftsb+JWzt0zm2CsP8X2n6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
	b=K6oBzofwWUdanmervB+Rd1K2y9sTUqeimu6c1Ec8+HoeofLM0Y51T3TdRkBwRufx41Gh
	 nqvMcVbwmcbOWL/jMvpURXFKdGy7Wv1pQOyvNjMSZ/J3M7NlDmAS66v4CaBmp+qFZuz9i
	 f/U8QdjxTPKMsfNosomKdAwhQO1mLA1Eu2RQ2iFXDwUMUc/JeNsac0nsTV3mKymYs35Dz
	 eNTmsH8/EZstnvhQKEV8hlDgSHVkwhvhG0AELu9cdx32Ywm5J/6qDKLBbrdF6Mf9FLjey
	 V5x2QpRVRl83uwBmn6mhBPWuX3GJLMMXXmjjtb7Y0xxdw26vvt0G711Vm1ru9l2DWbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TNqh4n8S;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AGkZTwrR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD4F606A334
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 08:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD4F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TNqh4n8S;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AGkZTwrR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
	b=TNqh4n8SPBW+rCJvgEBDJC0elzb/q42JfmdcbHkYa1AR8mg6Hr/Z9U8R4Q2t0EwtC3yDnf
	rCbo7FPPX+Sjkov39uDpCHFqEyAZgNkq1T05Apt9Rv0yQorUFOyqYgmEImW8hTpMwosRTO
	XL/+3dxzsEHOGHqwTbLN5NjHAoipc50=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-676-aLUxwU5jPnSBeos2hy-0Zg-1; Mon, 14 Dec 2026 08:59:12 +0000
X-MC-Unique: aLUxwU5jPnSBeos2hy-0Zg-1
X-Mimecast-MFC-AGG-ID: aLUxwU5jPnSBeos2hy-0Zg_1797238752
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-492b5408dedso1627276f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 00:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238751; x=1797843551; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
        b=AGkZTwrRrH2Yq9FVXzOaSsOHgttTpCJdPlkKLSk/r4YDWdgsfUca6nb3IXyaB7UU1t
         D8CzMEuPK3s8RlLdCjGFtj4eX8csSZ7G3KFIEEmTwT/j8Bi/G9QfHX0EA/24j35fK6nL
         jIUXlNkjUp1hBXmeeE4P92DXfbxJsDXqY2LwNmIgH2bh6huz1BwATfYo4edNpB9rktyn
         r9ZJCSsgLPZlwsn+A50DJp70VEx1wXBujsQm5bj7ND1mdSFqVfXBVonHwHJU/IrCon33
         wthHWyGphou4FYa4wc7flItTizNApjIsuiHiK8oneDhQVi/hUMwpv9GfIwwBp54nz50P
         8FYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238751; x=1797843551;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
        b=0OrJrrH7rdYWc5C1rwAkWn8aU8UouJV9xzqdCtUii2KPLlUZ0J501XH2CZyWyo2nvY
         KWhfvHFggOKkawAJiOymqs0QxkCQTZv54YEU3ccZpm/KWBQ2qesiYCyQNtEzzb+NIquJ
         80UJx2Zo8Xgk+Mmg4OLd6Q3kLYmoYiirYkWLU5p138NCSLrWv3CT6QVLflWtVT2a1ILA
         Ut66+VhAf74OlE/+z/fdj6FPLYo5xHjJiyzgnuV/oP2OS/Br8k4UvSaiEjQXBERUqK6A
         Qd5bANHgalPq0BHZgOKPQSpI/scQohZfjpapnntS3YOWf2cAYX5m46MEGpNyfUX5jVJ5
         OG3w==
X-Forwarded-Encrypted: i=1; AL+hErGecXHZgl8K2lQjLr3LHtkK2NG7GrETs9qCnlVJ4AJ+EMUtJ1fqGJYB73vH9i0Ns90u7ORvk7YgWJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uECYnP1YbYd/PwhfvZI8LqKUXns7eGsP319XtxEM5uDPgUUMBa3
	y6/HWCBjtXptel8/gnoKlf93YvCqT/bZp/IR/KrUlsPzYn5VGjIhOdCoQSW2UwmtCD+bkxeB1VE
	3bzr2spYts75HZpQTGEmliRiifUhrMlvgY64bOZfxMMkYk3n9jczAAnr1qb99vg==
X-Gm-Gg: AZFdTZdQ94BYGHYYoTBV03F9/oW8L1Po0KnEDir3YcLLrO6dnGH+mpHeYePQ3l1aDvn
	/kBwpE0PJmZDX+jSshNPFVCekZunyw8zoxnsyp56ljVPINPVXGWoylPHDia9dEfUQamedFI7eXV
	WFKEJIOs5W181GCNvE+GSzgXsU1u3E9dbFxJPmfbnXp5kYZgCq+N3+fSFV9lYHPKEGPxZGj9n/X
	IbFi/UIeVMFpOfjMFDMwEsTEKM4T4Ym860BVHtOlMWmMLi/cafYAbYOGpr58pTKSo0Hf1rhDG1R
	NSfkGwMJaSnpzpSvGGa5ryygGi17qF96hoCvbyC+c7Hnnq/1CF5e47tX0KQIVMQz/X9mwRsNlc5
	WuOAAeCZOrvAKgowleq25rjSutizhE799AREp53IjBXOvirX6w13OV24xnqmVkMqVnH8QQPG72w
	pt
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr8516495f8f.29.1797238751481;
        Mon, 14 Dec 2026 00:59:11 -0800 (PST)
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr8516458f8f.29.1797238751014;
        Mon, 14 Dec 2026 00:59:11 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm9433783f8f.24.2026.12.14.00.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:59:10 -0800 (PST)
Message-ID: <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>
Subject: Re: [RFC PATCH v2 0/9] rv: Verify generic IRQ context transitions
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>,  Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Ingo Molnar
	 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Andy Lutomirski
	 <luto@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot	
 <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin
 Schneider <vschneid@redhat.com>,  K Prateek Nayak <kprateek.nayak@amd.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Wen Yang <wen.yang@linux.dev>,
 linux-trace-kernel@vger.kernel.org, 	linux-rt-devel@lists.linux.dev,
 linux-doc@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 09:59:07 +0100
In-Reply-To: <awq_lh1x7P6NQrx8@gmail.com>
References: <20261107171252.25090-1-kmehltretter@gmail.com>
	 <9419fa94de8acc8f1ae445004b77d20d0be3e98e.camel@redhat.com>
	 <awq_lh1x7P6NQrx8@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Took so long to come back to this, but here I am.

On Sat, 2026-11-28 at 12:54 +0100, Karl Mehltretter wrote:
> Good point. With the BUG_ON() in preempt_schedule_irq(), every irqexit
> check is already enforced elsewhere.
>=20
> It seems dropping irqexit and its scheduler tracepoints is best.

Agree, it doesn't add much value at this point.

> For irqstate, I injected faults on arm64 and x86_64, with and without
> lockdep, and went through past IRQ context fixes:

How do you inject faults? Do you change the code to allow some unexpected e=
vent
ordering? Or simply simulate events in the model?

> - Its only unique catch was an injected traced entry paired with a raw
> =C2=A0 exit.

So if we see something like this on a real run, do you see a potential kern=
el
bug tied to it? Or only wrong tracepoint reporting?

In other words, if the tracepoints you receive give the exact representatio=
n of
the system (no missing events) and the model is correct, what may be causin=
g
this?

I cannot think of anything else but a bad state corruption, not something w=
e
quite expect. But I may be missing something.

Validating existing tracepoints are consistent is also a use-case, by the w=
ay.
But actual bugs are obviously more catchy.

> - A leaked PREEMPT_RT serving-softirq bit was reported first by RCU or
> =C2=A0 lockdep, even with lockdep compiled out.

Do you mean even without lockdep, RCU would eventually report it?

> - It would not have caught any of the past bugs I looked at. Most were
> =C2=A0 preempt_count disagreeing with lockdep, irqtime or nohz.

What bugs are you referring to? Can you think of what is the rule that is
essentially violated? Would that fit an RV model (e.g. DA/HA or LTL)?

> - On a Raspberry Pi 500+, it added about 73 ns to each
> =C2=A0 irq_enter_rcu()/irq_exit_rcu() pair and had no measurable effect o=
n
> =C2=A0 hackbench or locktorture. PROVE_LOCKING added only 12 ns to the pa=
ir
> =C2=A0 but made hackbench eight times slower.

That's reasonable, lockdep adds a significant overhead, if this model can c=
atch
even a subset of bugs you'd need lockdep for. Having it on production kerne=
ls is
definitely a use case.

> How do you see it? The results above only measure detection beyond the
> existing checks. Is irqstate worth a v3 for other reasons, such as
> running a model of the IRQ context rules on production kernels, or is
> there something you would like me to investigate first?

As I said, it isn't clear to me if you could get this monitor report violat=
ions
that only (built-in) lockdep would report. If you could, that's certainly a=
dding
value.

Otherwise, since you're adding most of the tracepoints and then roughly onl=
y
validate them, we'd need to see if irq folks think they are at least useful=
 for
observability purpose.

Thanks,
Gabriele
