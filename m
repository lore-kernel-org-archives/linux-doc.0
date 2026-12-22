Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936586;
	b=nFGxELLnbRb+Qu2KCGZRZnzXgmh+KzJXIuUAxPkX1diBmjrdFiWcNe8VbL5j3QoTL6kr
	 5YqFb6NXRMt4m5+wW7j8R0+0mVsDDDG1Aa9Ep6KKzM+7zGDJpJLK4SH+NFtOTR8CWHQCN
	 U7OKkntpTejOOj/qPX+VnMMzwIMu+XL1B34tj6kFK4cETwZH1w0OCjuNcEESVpSl8H/ur
	 346+IhsWZW9MtfeiJDccDnbKyxMCUqnnUpMPPhM4/AN7DlUzvMZ9u1GM0wxzQQaV4pwYu
	 ld+WUfSK+lld6dvj5ROHDU5yuaxt2D/20GPPxnPcuvCbVr3Knzr8GoKYMG4yTBuI6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936586;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
	b=YEs/WKCRWRMwaQF+YPI5y17PQYKztO7YqkJaJFHaHXK1RvVWwPQQmUyr7yz1Q2/dmi+V
	 i3nvy3eN9fMNLQxDUVTjvtL0wRLRzKimS5WKi4zxaPrDYFUBoBa67M8wup/iTlj1+vqmi
	 +rw+ATfoqliKf8OmTmxkRIRXptod+gwwkElxbf38b3Uqne/CbUcUHssrX8rn2FqyvdOgN
	 ZA9DJMfEkEKNtzbwVVWbLM9FvR1kLt0i9pEnXmddJuSoPe1fdYtS1G2vbEoLbGTuL7acx
	 IN85SvKZ+8owkPgDPFROD5Vjhy4/ywNaBTXVGSucpCCkbcGRIxcr3V2MiVHF9Bq2zvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PusKD9Vf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PzHlFHBU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDCA606A336
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 10:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDCA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PusKD9Vf;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PzHlFHBU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797936585;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
	b=PusKD9VfnJnBrOO4s/YEHjOB8JjTeuMntOzHolAFKyyb962F0t/kzQ+bV1fFtbOpVsVZfH
	VUvjYgdge40O6+N+mSD+YMwf1tYk2YcGo3GUXGYBqSLpxkQNhQVSCmtR6/bs1q2kujITch
	LW6mwUBrB+zgaT8q2GH5IIQ6l/3/d8U=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-312--kA3ZkCNMxulWuFqPXlcsQ-1; Tue, 22 Dec 2026 10:49:43 +0000
X-MC-Unique: -kA3ZkCNMxulWuFqPXlcsQ-1
X-Mimecast-MFC-AGG-ID: -kA3ZkCNMxulWuFqPXlcsQ_1797936582
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdd3968dfaso2377325e9.2
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 02:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797936582; x=1798541382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
        b=PzHlFHBULMidZWc888NOse6sJcdAx2M9edZknfVPqEBF3iuz7DbUx43mI1Ov+LSVpl
         XI+ruPEI41jlb7SsAjuP7f/UEw330YgZKTV38xteP9KghWY1+i8r94NOMnlQywN/7Iyp
         hAqxbzj+Pz/rMuFngPrXxm0jTcKYDEyNr/g0XZD6TSMJ5gXP0ePwS64MYTmWj8zt09pd
         qjEyt7dtemXurK5yZLwdPm7GoUAOCa7zSbSLTWKE3VEV2eHPc0JKIUciFWB7mHghb0Gi
         uifTlcF4ppG4/76wCesLJXg0rTJT1r9aT+m42EZHG2ZN4ADfSfusHwgVt7KmfdiptemY
         sQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936582; x=1798541382;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
        b=vvGaUYquhnREk98Spka93AZFTU2znN4UPgbnkO0xMjfIEOMuunlOkVBmFL/wo41Fez
         RSYJP5Wp5vgvBjOpmKBlh1Ts+tc0p9Ia+cfhak9/FXbwi10dNpTU4d5zkqbm9pYMed2r
         Aeod+X8XLwUWT+KHjpRsrN2OGx6oRC6sTvSL+c3rdju3uTfO36VmXmWy813gL7iUGjTm
         QaDs4JYL9e2G7OgUpnw8RGbFU1KtrUsC2q0R9Qpa9moTkVEb59dCgRCVH+Urdz2sz5oL
         npI3RZ+Pi0/0T/Tzkhd6dFp0Y7DQ9f8qs0b12dK0/XCQxRUMOB+mG/tyhcHuOCfnHPu3
         Pqyg==
X-Forwarded-Encrypted: i=1; AL+hErGvMQKRkpS6Ijb3JJL0pmb4QUVtexAp8Ed95eh+izEMADjW65ULGLGL7MKbYUs3bOnyhZBSrjLZfGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt+Fu8N84tWCbJ9Q31uuIXZR+vM3yVFNn8pZ72YxBOB6oewwap
	0LUdVTQsgwYJHLlA7IBgncgbkmeblbMgZMcmkB7fa04tn9ltqiUdRVJcnSlFIF7/1JmPg3hcyIX
	2Q/+Pwpq4VP9AllMxHN+palvGxRmYfv5Ft9Nw3HHFRPbBuxvm7adBz/nMrKI9gg==
X-Gm-Gg: AZFdTZfk63LinmZyj7kuzbhPLMF+4A9DsTwMP92RBpmCxK8DZLJwXjWRz2ZlXT+NYes
	bWTk9LWcqIdi4QGMyvJl5UBbs/9QTja+bI93qzXCNHnDrUoWaRSrwQ+JXwCnNlR+IETcrjLC7IV
	MdZHYe52Kl2Ivw2J3P6ulU0vWf+56TBb8oWEf59iy6t4lUS+GXzp4XtW2q7Mpms5xggY+G0is8m
	9v1GlXX1murwWc0rOO7LIVo367P3yLgQIDhAS9/QBaeb0uvNly5damF99qqrKFiLztOycU5D8ae
	Nl1+gdi8MAtAzE6DQ+o9J8weo2q3FMwbe0z9mq5bM4F4Pna28jw/WY9BZI5wSjB1OTfRyW8YDYO
	WdW6BqaFzHa5P9vmviLYwlksOUqGYxTD0hXf6p4vyb3GQxP9hJJjFQNQkWQ==
X-Received: by 2002:a05:600d:82e4:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdcf8e39a2mr28333015e9.27.1797936582436;
        Tue, 22 Dec 2026 02:49:42 -0800 (PST)
X-Received: by 2002:a05:600d:82e4:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdcf8e39a2mr28332735e9.27.1797936582088;
        Tue, 22 Dec 2026 02:49:42 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm68268185e9.3.2026.12.22.02.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:49:41 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: kmehltretter@gmail.com
Cc: rostedt@goodmis.org, corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, namcao@linutronix.de, peterz@infradead.org, mingo@redhat.com, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
Message-ID: <hylki-gnLLLP5DI3g6wBuLdy@redhat.com>
In-Reply-To: <ayXSX2_rWiK_St1p@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
 <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
 <ayXSX2_rWiK_St1p@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:49:40 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Karl,

On 19 Dec 2026 at 01:47, Karl Mehltretter wrote:

...
> So I would keep the v1 condition. The p =3D=3D current path in
> try_to_wake_up() skips pi_lock on purpose since aacedf26fb76
> ("sched/core: Optimize try_to_wake_up() for local wakeups") and only
> needs preemption disabled.
>
> If you prefer to keep the stricter check on non-RT, p =3D=3D current &&
> (in_serving_softirq() || IS_ENABLED(CONFIG_PREEMPT_RT)) also works. It
> passes KUnit on non-RT, threadirqs and PREEMPT_RT, the SCTP test and=20
> the
> timer reproducer. It describes where such wakeups happen today rather
> than what try_to_wake_up() requires, though.
>
> Would you prefer that?

Alright, thanks for the analysis. Thinking about it, the condition p =3D=3D=
=20
current
is already tight, such local wakeup means the sleeping sequence didn't
even schedule, so in fact, there was no sleep at all.

Let's not complicate things and keep it like your V1.
The in_serving_softirq() isn't even a structural requirements, things=20
might as
well change in the future and make the model obsolete with no gain.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

Thanks,
Gabriele
