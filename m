Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388287;
	b=bMMprHtzLtLOnn4NV+8cedm3TH/c+9KleQyaw/U5E1EtLo1lWngEN78x0zXMNWjYRA/a
	 SNtl3M0UMovz0F+lzhpbXxyV9AAw/n3gi8YR9EhwQddb+CwOonlWc5+c0sP8zWBfYnJaf
	 KF8KweirEsXpF+80VxfQMzi6cSXezwfOnQN22m+GdXfFt+KdS0O3pa+vJL6T+T+zDYczD
	 aKH/03u49Ro4OHne3J0c6QO46c4T6WeeM7+cNlkyy8Jbl+HzZDv1Aesgqj60J+3E3QnkG
	 BYXSm4KkYr6ooIs70xor62qY5F4XeghX9iEqq8JmSZAm8sluxA/0N0KJwKXb/68bSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388287;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
	b=MWOYxnLmLD59f2vNu17cazdHg8KGpyT7hMXJDD6eyJLpLXKnA1jQqL8lhTvvz7iQFs4Y
	 eLeCsFConz4gifxW6CH0M7CGsABHGGjAVMZxstca+LdYoa7bhi3Auo1Me4C6SSSFnt/TJ
	 NmhH0pelL8YhE6Q1XDk0YRHBGpvaIHk3APc4o1KbbDS08rrFBDBg3ZUcDZgJBJcmLEZ4q
	 vnKciL+sWFsVOV7ZX2FQtaPdzqHVaYBzjvpUEBoxyRIezJ3cCHAtgm5w8cMA4ywkNJwhr
	 Spv01EdO0RKW1BzbMSox6mAJONMrKCv8DxFQMVN6QYVbV21O5fpvTcs/MqITB8si25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkZHb3j7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INCVXVe2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A86606A333
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 12:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A86606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkZHb3j7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INCVXVe2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796388286;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
	b=IkZHb3j7BWt6fiUNgIMXritGL8gLg+vveW5J2/8kP7x/XFOPOS2F4xW2ZwGsv4xmnjre+R
	0iF89k83i4+VkPEdh73ufAYT6UXxpxTVq9co85ymrcQsx7GQRlqvxWAzUiozpJ+XtxJOkj
	9nwD4uPA3zsyF49wIIAsU91n/atC3D8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-689-6UNUTuUVO0amVDQ54JGhvA-1; Fri, 4 Dec 2026 12:44:44 +0000
X-MC-Unique: 6UNUTuUVO0amVDQ54JGhvA-1
X-Mimecast-MFC-AGG-ID: 6UNUTuUVO0amVDQ54JGhvA_1796388284
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso7162085e9.3
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 04:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796388283; x=1796993083; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
        b=INCVXVe2iTeZyhl1j6iyQcBKhAKXQt22Wd/ZZ579dxbeFmJNRcA+8ZvEQVHY/uc9c0
         thoNAHWTxiulfV+BdrSLv4aatp568/QQCGkuR3EWJY8P+9NIadV0Kbmlvwcxjfrkp7Q7
         h6DaRKDsYXMgHgyTbDa7LJ6jj9vGaKRINS7MQM/01pGBJ2u6gmtoNOQcD4ZSPbb9BFLR
         U65EibAnsB6CBcizBfVpo/9jLG2oPYRSAyQkobAWx97mfk1ETe2zFl645hPLjQLvKcPO
         MZJ7Wh9vj0jQCKRrsnLnR7oUxln2Z9q16gDU4ZR5eM/yEo7eSpy73R3xNwR8nW3ZzVHv
         dYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388283; x=1796993083;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2VnKzAq9iqEE+dDdc4Ibpx5PkgfzVgOFeBH0LygA/j8=;
        b=g2YtGNrD7AMnAKCzrStDvi3/F+Yfz3gn6DQIqsfI4lRrqrA4G+c0Hdj4RXe1rM+H+V
         h2Hmblb52/42mv18UoWS6rnmd35wO5mEL9mZl8lwQFrE1UPgFrgPmVjmIfn9q/lq22E7
         hnxVico0Ne6404STBNpmMQxAvmmidbXr51ycy8+EJTBoV9fORt8wCO08wFedMOHIlNqN
         qG1ZDfP41e7vXndkpJpZkI5pAAh2LtPghjq7Ahh5J0ztdNUkt7Gm8stPi+60tZ3cnVBu
         N8lDziHJdIhE6zf7wycMbD1YYLf5QMPvthGlHSvfoZdZ/Kd1sQGL2XkBhKOC/vbpcf7P
         A4qA==
X-Forwarded-Encrypted: i=1; AL+hErG+a7UPpYcgzTsd0K6y7zBJdcH44M6TtS5oGASh7LRNKcO8OMZsC1+td4/pkemPFfzd3qvDNZw9dss=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TUBWPdLkd4HonTXLG6h83hAWXzKT8EUlz9Ed6NhMMBhzMiBKR
	a8F5mEdZ37BRiQj1x3f+Lljlg3qaHmA1explKAzaXVddk4v2SjYREcCzW6GfeKwPO8sR6BFWmYQ
	0yJbxid2WbJQkJN6U8DORkbQ6eRzFkv3JYvQ+0q9QK2mbCCK3UF0hCs7zMpYL8w==
X-Gm-Gg: AZFdTZdL1b40D+weMulSVsBnXak7bLSTdCuMnLPu6Gp6+dySPnEAb1BKi/z8ZE5itpM
	T5Vfw+9NCm1FIaKS7075R9/1y3osQdxPqkRFqb0mLBqB6ToQEDhsvZ99CPWLkpizdD1plN6SBqe
	4ssFLNBXldsqizxyMRbst+fKVA4Br0bFksAUL7st757pIWvke1nm4Knr243MDHYnGxDPEa+Sjtd
	biFHD91uhU+yauBKA3fsGTg3Cy+XYDsdn3xJWAjICwvy08emowQ5F2EbV8ZCf3uF1bho0MbCnrM
	AfdbvynPqw1gEjizfkwNpZQayBIOjy/8kPYCwMU68SzouZZWs1cekZf2fz32WQTMokQPfb9mkCt
	cxOk5O82PcokXyvH3W9r+Z+TzDCyuvlL/v6LY07ONJjpIOjDfhex/yoMrJyY5exRc/bFqWuKsrX
	5v8w==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr37932875e9.20.1796388283594;
        Fri, 04 Dec 2026 04:44:43 -0800 (PST)
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr37932485e9.20.1796388283297;
        Fri, 04 Dec 2026 04:44:43 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm153193945e9.5.2026.12.04.04.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:44:42 -0800 (PST)
Message-ID: <cfcf0a32a1ad578e8ad090e94eed13f839a35acc.camel@redhat.com>
Subject: Re: [PATCH] rv: Adapt handle racing preemptions in nrp
From: Gabriele Monaco <gmonaco@redhat.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet	 <corbet@lwn.net>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, Nam Cao <namcao@linutronix.de>
Date: Fri, 04 Dec 2026 13:44:41 +0100
In-Reply-To: <axKV6PhOz7eUZ4z9@gpd4>
References: <20261204080908.129943-1-gmonaco@redhat.com>
	 <axKV6PhOz7eUZ4z9@gpd4>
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

On Fri, 2026-12-04 at 11:28 +0100, Andrea Righi wrote:
> Hi Gabriele,
>=20
> In addition to the issues reported by sashiko, maybe we should also add:
>=20
> Fixes: 53bc5c556b82 ("sched: Set TIF_NEED_RESCHED before calling
> __trace_set_need_resched()")
>=20
> That commit moved the tracepoint after setting TIF_NEED_RESCHED, making
> this inversion possible. Before it, the callback completed before the
> flag became visible.
>=20

Hi Andrea,

right, good point. That commit isn't really /broken/ on its own but it's
probably the simplest way this can get to stable streams, I'll also Cc them=
.

Thanks,
Gabriele
