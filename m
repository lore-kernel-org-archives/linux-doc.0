Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831577;
	b=PeI132gXTEWHEFV/t3p+fusKGy5kE/Qt0rZFTNaLJmHcC1O2tw3bZX1yXLisN01xAV/J
	 +DR9NpPD0u0FdTCOefmLCfI4G7+lvsJ6fOWjs8U1oY4/LcTpHLP6UOdrr0HtGRpDBjgm8
	 oS91RwxAC/FxK3HyWcJ1kEru8Q6/ZgYaSIIckRXMUVFJL7755HNuX7FUcYN8tPtdGrFxe
	 Qah1VcJp6rlh6A/hHv7Z8D0RIr/8HWPDNSYeBhHC2t2D/Y154FvR5awtLxJRpuV5tZuWF
	 mRLmbZTzJLC6dbGaBdswoRp8NFqb+wrYMeuydX2tVC7p6qoRueHVLQqt3AiDsnwJljQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
	b=FgQEcdGgoHkUdhBrMpUpHt48Y9NtZgkBdHXp90zUDlS/gIXgDTLne0MqoZRk35zINAU3
	 caj9ZIP4fvrzYN/Vr5kISWwnewaCt2BUwLX4CWdUOWvbNpS1rI5r253YKTRhqBFm8nEr4
	 SuEnEWfChXFvn9XwRlo1gRMQP1Q5eIGGTWUHvfqlDqOAVUNLwl0wgJdELxZj1Xzv8xqOF
	 7Igi5dOFxdkbLXg7jD3RMuzWI8Hzgc/MwQBvihacB2jli890ugtUqwSxSxHbc5CnYpa4y
	 3aDHOeCyj9t7zKcmOCRrT8c0qRYaNVFdrMUhaSmAuK2QYvTHBUWt487TN8pROFcNXpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8B9606A33E
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8B9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0dba37a7fso9860097b3.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796831575; cv=none;
        d=google.com; s=arc-20260327;
        b=QBvabSc9++oW0MhK1qo54O7+IL6+DJhgeVyCPLZELiwKgmFgLnwgd7JV19wPkkFIgu
         bSYoym9BnVRVRXTRluuVCh8+kcUM6W34Npcd+k3bw+2j5tPK45eR4mLL0vEwH9suHxzB
         URIbl7kUX0sNuLsnSAwuCvv9nz1YqkKKUvMz96A4qAsiLdIXx1DfgHYWaGgShoOmraw8
         Gp00xDHPFXoCF9UaNlp64n1XOthC4/oaGybwXA+CYRPhdk71CiGyHy1TAYWQud3VMZwo
         b2XsishWVqp0TcAP0CeHeWnaGkAr4k/C512YxL9s38pA9ubpv6KbhbKr2AyiU9chX+Db
         GDSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        fh=KILwN1mr7Yz+uiWOQuqVeDyIjIEDJ3G8+odpfOWFWn8=;
        b=RdoTeASwoBs3AairR7/qyMp/v4bVahPvnMR0yE5SPn5e5Q+HLVOoUPSFNi9UMBCFn/
         w4eyIbQEVGeTeBYKKzv4sVKZKQymSEbp/C+WVJWC4/G6vZSCvQVsQf/zAIj6GRIrVcao
         GshRl4Q6dR82Lkvc/NebRNy9VIAw7lWFAbUTZ5hN/QP3mrn6ZcbPSZFZspfCbfkj/Stl
         b8I8zJsBm4sMKsAVZP/tkat7iv7ZUqLzkgDt/L61k+KKg9iajorI9/CZu0UiJ2Ai4QW1
         MPrTF/I+UUdVG+ezsrFgzn1jiOsoBHfXf8FqQxzd9l8d9WtVhgkcLQlSSl3EE890Rn08
         Y78g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796831575; x=1797436375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=gLzhjMd3aGyRURG//8WCLjl12Ymw6aRqZrWpf7zTh3F9EOo8tPKyN2j/fWAq8v72zS
         BPdv2T7VHUrA5jpVroh31RsBSVntGvrxLrhigVGo61oD9zOLEvhWwyE47stOQ+Vx2Z+T
         Nvbc3iu1NHim5SHLWkHwxWg/MLvgaqLxECM3R7nz5ttJT298oCj9SWfIjXA+5ocFB4yr
         /CvwlR1s4R8RbI9X/+ga1ueO8g/3uoaBQd0dmtC6bPCZBX2hAixrWp1+0nHHcu4ioWix
         qyby1WhOcpbVuump3k2WTj6xdgziz8/n4HSjOkRPUu67cv6NGKH3t3KEu6gyJCWtr7mg
         w3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831575; x=1797436375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=sluJmg292bXveqUuLDXED19NVfFnFh5khv595VsubGCMp6UTSvyssNRrEaiHgxG1IV
         bg1/hhq3wS8/q1DbnAGZtdKawS9OaPymD9QzPklVXzRFe2tD/2sCLWYQiLwXANMH7RNU
         Du2h0NdmEl1FLO/tpAMXSeuI4rNmp2ez3M87KUck9YSKPuSbxcn+xI3tr22PDAYujoRG
         DMdEIclKzwGSMFVizhi1cxf9bI+EZe1Pv3kWaZloJqp4tOwwzHYLY8uU2RcG795tcSod
         LosgOTPiPIKuWJI6D6kK3u0KM+Jj6rbJoFxfm8X/8h+aUaAyIffy3k4ONYlgxjdFeF4m
         nspQ==
X-Forwarded-Encrypted: i=1; AL+hErF9E2Mtwb6K2FZEoDbpp1CcviH1p4dt/pRYgIoWrdXwzggpIDIrN8x580569Gq+L0RmJ9zlTrKl+OU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Le95LAT/aiZHdVWlj2chQkIvSF0B3oDL5k+qmQnaRx/VsD4/c
	cS0f0ri70dfIeQAjtC0xT8DqZAr5Xy126dOKQWC6OpIJwUMJlYSdvSJdvhbSJK2FX4qJxE0D1EG
	x66LnZonqcLfzYbA57I3fy4IPk8GFqf1bFaxwA8UymQ==
X-Gm-Gg: AZFdTZddn9rPKihIk3i8CTRPXta67z+ZFiq83ealY2wkuNFHWzQjC2ezjzfy5lzDgT6
	AmmPUYwbJStVAhieFZaPgusSGtsx4Q1mNhS+aTvKX6kSnsPUYQ3hj7CSZUsZ7jiMjFBn3Fhc7iv
	dPF1zA8HnQaKcWErZ5AsnrGIWvmRjUmYZeXfUbDqUlEPKbM9fTZYAGfRDFgsbUcuoG0/nWWqyvc
	fziMLlTjMJ0bco95Ykr1ud1BlRW2ZLM8V+EtI9mTPWgAXxHIbCv7wgL4XkoCCKZbzxssBV+03qD
	bTGF6Yvrai4XjsYFNkAKAXRpcMjN0zQYIAsdlxOUhalJQOwvH9X6EUkxfZCF+9mEwh7wvbxpoX3
	hSmI7CGAtreX9YYnMowP3Kp5M/ulIH6n6o8jHzzs75ra9OXnTPMNu5Se3rgZv3pnyZsuu
X-Received: by 2002:a05:690e:12c8:b0:67d:ab75:a917 with SMTP id
 956f58d0204a3-6802dab32d8mr1048468d50.60.1796831575436; Wed, 09 Dec 2026
 07:52:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai> <axjS0mZGabl_AzvD@google.com>
In-Reply-To: <axjS0mZGabl_AzvD@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 9 Dec 2026 08:52:44 -0700
X-Gm-Features: Aa3M54pXRP3ME6-u0qkaoUag0FNZ6e-cG_VuHC2eYDR7L6IgyM-mf_If5JaGvEE
Message-ID: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > compute_score() scores a listener bound to a device higher than an
> > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() return
> > the SO_REUSEPORT pick of the first socket that beats the current best
>
> This has been raised multiple times, and I have local
> patches to address this and related issues more cleanly,
> so let me post that.
>

Thanks Kuniyuki, I am fine with that. Could you please add me to your
patch threads so that I can locally test your patches in our local environm=
ent?

Regards,
-Kalash
