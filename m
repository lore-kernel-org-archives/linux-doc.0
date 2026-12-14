Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240935;
	b=YjK14skHu4qwNzMNWI/5x+5QgA5XrQ2wKTAOkhT6P5znLBBYOWLBbhZkRGDn7fPTKCcB
	 kV2inE5XQSaFnXpMG/YDVG0OsBQETY7+hHFz9uvGfMdoljKqbC1FuGf62ASzcME0Slklt
	 o7w1qfXNeS7mP+f+YuMP0+7sGZi/BJjureg/N4asQNTKX/ysExU+i5TvOxSEwMqdMH5pP
	 GY0m2hYiB8mGm/T/w9xCOHIogihWlBvrOiA/PRBoRbZhjyQ5B9Y5EXAW83H6Z50NJe+m/
	 09T91BnlNyNuo/WFx3hYznNeiWqO94VIvg7cf0/QvSJMrOHMoqPHPpzeATAZAn+bFog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240935;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
	b=eMLR8IjTE5HJk4zfHM2dxUmUUJkWY0x4fz9mVJyccizpuF2XmqC2QhYZq0t1Bz9c5c3f
	 eiX77tkctpHEVhT2I/pGseFFoO4QkHXggP0qN74G2h4ggKxa+t43fC4FAZ4d6UjOugS1N
	 Mesv1qw5AC7d/Y6TGsYdtSyZEbZ7Jnf1aGh3fEIVAf0t4V6K8F4zMG9aathBtlXOsL879
	 2qO+SrLvI5jC4ZjnJo4Wf/ON0C+Ddpjw46Kqcnf8sFJpfIv/v4/aQQPwRXrX74i8Wfj1c
	 MCfhoDUcXcu6hVBth7v3g2Og1AAmK6E+JUALEoBtF5s8h57GEXt56T2XCQgVGGe2rLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e66Psb5L;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tdxVURuK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCF8606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e66Psb5L;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tdxVURuK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797240934;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
	b=e66Psb5LFXUKaxVbXBXajn9GH7A5gYLwTQ+4963a8L4b9UZvKx/YWSEDlwam5fDPk2dNWr
	QQ/dAf8xxiljUWMeLPaxD/5PX/E08LcvrBX8dsWohrO5M/e87wLGnRVJAn+HHmCOF3QWQ/
	nwIq1ZPmpeEch6v+jL/VKQ3Zb0pFXIc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-pyY3zDhIOGC5KJGCAVNQnw-1; Mon, 14 Dec 2026 09:35:32 +0000
X-MC-Unique: pyY3zDhIOGC5KJGCAVNQnw-1
X-Mimecast-MFC-AGG-ID: pyY3zDhIOGC5KJGCAVNQnw_1797240931
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so1713580f8f.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 01:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797240931; x=1797845731; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
        b=tdxVURuKC5i89Z2KXvSgHH25pkQsZGxJhhtSgJbwyJsA2RS11AoWczS1/UJJJX7+xg
         H35dIHp8tIFPlp6NfxoFjbIFNoTyuB/dzQO2G5w57x/FKhU1TDAhuM/K19AlzA0PA/z7
         vffghhpCHIAZohgOqE2Kt+jpXO2/8I7Jl/0hqwnX+F4cP+NNII0P4B02PtGl37FyV2Pz
         h4VN/PduGKimgEaA6J6sPmu0xLqFEo+/K8CbVT8rpdGOsMmiNduKQP/cV2RIKTpybthh
         cntMLXViz7t/eScsnOKEPKb5LRyxXZHuN8qbHjmb8QDLZxWvnismeJQc0gBWwXFq8Xow
         06jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240931; x=1797845731;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
        b=jzP4U9UNtDxTkps8HJkqvHczTYNxWnXPbLA9NsVRPAPWdfVyB8EWyMW/6ONOq4+hHA
         TlyJFKEkgd/ddZMomd/srILOWSufe7fj1r2s0ItalG5/fDDE3pcYUU2YfCfOXcfL5hNJ
         l5+KWYMzKwmd2IwrXfB9JWwNYaydrw1uZ7AnSyrHrG5qIjB76DSmKSMS2hKgXlqpTwfL
         LNbBxvUrtWDnpaftDWFdt2BqRbG1AbzxjHryM2ftKGXA6EnzrITqxGGmA2x23UhABVMX
         DMFjERPB1YgrDj28WgEzsUSoMnUGoem09PJNXuw83VLiQLlLpE8v3u54siLycScTTkI5
         pXzA==
X-Forwarded-Encrypted: i=1; AL+hErHS3QWKaMkK5XPht1bAQIzfCe6qsJ19Txl0eVISdXB+9Ah1LhKO1MHXKRihrSiD4hZd8q1IBf5auhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4LHJCHU33BIWcZwqmkPsQyswm2gkHVs1XvV39UAI7OTnlp+9N
	mvifj+sYya/Q+35u2gGceLK98RcaLZplQp4uQRR2GkIoR6Qfh5uv6cayIDHMqpoy7NWRy0PRjvG
	6jf3Kq1SwT80EgusiNQoYpXbbyXC8qvaryojFZsBM+MwrnyEzngK8hYjpV1GvBQ==
X-Gm-Gg: AZFdTZeZY6eK4ydP0eqviOpoyZnAzfaYTENI+Zt/al1aqd0eEoVRvLMhVq+UGjFEYUi
	BJy2GT7bcRYApinwKItvGHkKXWfDlpd+RYjr1Bgmh8oJeDupgQ2SH9CncNJCvBHzCb/k9TGsj0N
	g6GihCXw74FDA53mSOmgE4N2F/ZfQ8VsBSoG46n0sKkkBD4zPXhkxJmi3RPdhHd66HHnEpYSGrp
	yuVeoOYdGXD05wJEz2WFxY58E2FlxGbfHFMXLePnxZUf/LQQqrrLaJFMGTA07tFb5a+KF29gq8Z
	14K0mBJQTq8gpnmJ2dFyVm+aAw8vZs/MD4aGTR9IN6GkrdtardYD4MplYPqY37M1dwsCkATWxid
	Llf5x8Jbzj2tPAmqwZZX1xJLyrnPmMYWRwxZG0SA87wTqgNBZ3J67pDm72brX0bih/u5NMq4WbE
	vD
X-Received: by 2002:a5d:64c8:0:b0:4a9:cbb5:803f with SMTP id ffacd0b85a97d-4e4e78f33e0mr11562440f8f.37.1797240931397;
        Mon, 14 Dec 2026 01:35:31 -0800 (PST)
X-Received: by 2002:a5d:64c8:0:b0:4a9:cbb5:803f with SMTP id ffacd0b85a97d-4e4e78f33e0mr11562403f8f.37.1797240930918;
        Mon, 14 Dec 2026 01:35:30 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2fdf75sm9359518f8f.15.2026.12.14.01.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:35:30 -0800 (PST)
Message-ID: <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers	
 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 linux-trace-kernel@vger.kernel.org, 	linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 10:35:28 +0100
In-Reply-To: <20261202021108.32564-1-kmehltretter@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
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

On Wed, 2026-12-02 at 03:11 +0100, Karl Mehltretter wrote:
> On non-PREEMPT_RT kernels without threadirqs, the opid monitor reports
> a false positive when a task wakes itself from an inline softirq:
>=20
> =C2=A0 rv: monitor opid does not allow event sched_waking on state any wi=
th env
> irq_off=3D0,preempt_off=3D1
>=20

...
> =C2=A0static void handle_sched_waking(void *data, struct task_struct *p)
> =C2=A0{
> -=09da_handle_start_run_event(sched_waking_opid);
> +=09/*
> +=09 * try_to_wake_up() wakes current without taking pi_lock, so
> interrupts
> +=09 * can be enabled, e.g. when a timer expires in a softirq on irq
> exit.
> +=09 */
> +=09if (p =3D=3D current)
> +=09=09da_handle_start_run_event(sched_waking_current_opid);
> +=09else
> +=09=09da_handle_start_run_event(sched_waking_opid);

Mmh, so essentially with threaded irqs, your new sched_waking_current event=
 is
the same as a regular sched_waking, but you're allowing a new state that
shouldn't be expected (irq_off=3D0,preempt_off=3D1), right?

After a quick check it doesn't seem you can get if a non-PREEMPT_RT kernel =
has
threaded irq active (force_irqthreads_key isn't accessible), but at least y=
ou
could do something like:

=09if (p =3D=3D current && !IS_ENABLED(CONFIG_PREEMPT_RT))
=09=09da_handle_start_run_event(sched_waking_current_opid);

Or even, since that happens in softirq context, couldn't you check the soft=
irq
status instead? (only on that event, softirq on PREEMPT_RT is pretty much t=
hread
context). Something like:

  sched_waking_current;softirq_off =3D=3D 1 && preempt_off =3D=3D 1

or

  sched_waking_current;in_softirq =3D=3D 1 && preempt_off =3D=3D 1

Thanks,
Gabriele
