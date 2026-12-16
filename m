Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797464996;
	b=aF2DJ5bddWs0nvl86tOWU6dz0DJt2SeBxpWZPTsdeuvmuSpW+YoJ827kK9AAWumL1dt8
	 qPwsfqnJhYOLLnBaKoiwnS36drrVV1ysWL/2jK8G2ynue4P4Su2oI4h74ubwZspbcJ/Yo
	 fwA6N5H81KW1CIeKDLiG6l7y2Me1i1O4eEwLJM2ico4Le3Y9pzifqK9b8icXWEWWuNwcL
	 fU2aElloWtnOsTnWp0+IOY5vMzQhy6cpovp5tSxsrFoW8fzMUsDjVulRWdIxMl+haI2Li
	 1zJks/QD6b4C4I0wcF04njNNkFBcQIxUYk5g6diWsB6GHqgMQAj0tKMiwdFXQdVbscg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
	b=NmqDSnbahWlXiaetcOl6DzCL2WIVc9HwBpX6WJqrdB4rzbSmol9jaPjn3YgNoKVDatAi
	 4a6+JKnkW4j7Goiv4ad3Wt0D0maKesONBqjzJNyxHMjLLYGVliWoB4UtrlfR6sySlv3fl
	 LOFN6LKlqveey/s8Q9isLhJyGFlI+bQs6YW/VQU+ljiKhKINhHP81r9cAcO8beYRftvCy
	 ow3DjQ2wFdidc2RmpOysvXakPP6ltgMlNRcrl9mir+9XqcRykL0rncFhHVPd2P9OwOpJn
	 bpK2IpevRxCStmXOmT7fNKaXT8M69wT61rs9+MBWsbq9Vy5usJXgcXa40OjPOF4DbGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BB2606A332
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 23:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BB2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=WytLGWOy
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680b1c496b6so143308d50.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 15:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797464994; cv=none;
        d=google.com; s=arc-20260327;
        b=KDf1kmNuLXGiVzngKywbl+UfuD1Us/8QUwk/o6o9qlFv3YJp4IbAR2UlZAjqsO+M/j
         beiyBF9kMy/2VRPfkZsqc6WYdjJDgXEBnbHTtdQV6ysgnZbQ7Q59FiN8cTSFU/87Fi+I
         Jz2MXuOuPcDjowcBnTJ/0W/msp6iAhpdT6qhldCWCHTjHp6wiLBgnGSKqt9i4FtRGm9d
         d2HP+nTcB5JmQGaz7Xu/BIzBNphGMTjWd/Ni4O3QQ3UPPldwQvHhAFWgyEAOHD5+7RRV
         5WmYBYWC+mSU9tsyIW3fGiFWIx9ybaCPy87IpQm/2wR3r+TU2UDo88Qk/5UQT0H+M7Iq
         vQQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        fh=i5qYVrohwgJ9fiz5nWmef+xHbFFkwQ1YpHNgJVpGzLc=;
        b=CE0WXFPg5kqUdPPkvFXgMEvF8SWmzcXr4pgJ2iXI3+D5ZPcLtgVmOBKBFYrmvWq1b9
         2/btDKPsciouJD1EVApwRtIgumj5OmU1KeXfZarOhv2GiyOpMH4WYtIT0EsPJuKsQbjX
         4+YxOzM69IVgilZjUUbVgz4IerFnMj2/yRVB3G8xcjxgrbCb3EDFXBXclBP+HC0Puhjx
         UnFti3+Lyn9kIw1CMqVOgVpTdIbrWntqpGQgMaQOdpwhbnfzq7N71Pk6b53cX8pftEK/
         mNWTVlIsTVKNp95Y+3L4eoPOLz85n0K3QKUVodkZdj0paEWmo8/v7LFNzFs+aqN4lleF
         qG2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1797464994; x=1798069794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=WytLGWOyEUNqPkvFjzgQZ7oBjwVUAR9ziHiTULuwIXcmPlwQ20k8a7/paB3CxdM886
         m8eVTbKiAhSp7TagWPSqyca8R/+LWoznYzl7437KhmiZ/lAMkd+3W0WGL0DAS2x7CNIx
         yj152Augtb7h1jFhT0+DXl0AAUVdOpvkFX5CmOaAHc0bcMoLL9X5WzWu4U5G5Uv56uHV
         /WOpuCiea7GyPGPQ4K9bs5BLeAR3IUX5cOCq95MW41USBpGnw34n1bsqYbTLzOAz6OUW
         SYC1+75+jU7fXIEYl9ObCwfyNmmuaZCp889uIgf333XVwxcPcIFaski9GX8YU02hW0Ot
         X7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464994; x=1798069794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Aw6SZ/jeo4EDjp8ZzF6dw/la49USsWjOia6TlkCM5o=;
        b=s2qkgFO+wGwUu9o4lCXHGmwZbVn6mjU2ZEW95kfqUNVWqZ+hbEWXdfV2f4DisjoSjl
         QjoSsliVCtGJKceUx24W+68BX70dgU7DqoEsGkrXg5nmR2U1/7BrcdILHaFaJihIfkpu
         HyBQGrknW07MeMECpNc7Y2ShAdJQf0vSkzOFHB4RwlIze0NtIjk+czbPJhiwK78g04xl
         CGP/tRfHaneOLYAvj+CLUbxDQVgzOCDOltjpS6RaZbyl4d5GvmuwQA8NzMQRBVVXEPJM
         O+5TH4GUUodPlmThV7AKgj422Cw+Gza9pcnqWsYRiM75h5caJXRa74UvjaP49t7BIbsA
         OhXg==
X-Forwarded-Encrypted: i=1; AL+hErEvHZKd8rdbDrF0uDvDoP2ACJn57mD5/ph5hYJhAV/ZJepP7tIQHYuaH+szDW9twlTY4NULtcV6aPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTVMD6zK6bwZVWqOW9z0dy0UC9pEE2rZ08zVbhh80juinLrr++
	tAFf/YWsH1TrQ7sn4oQKi2npPS5fxzFIavVu+aSiFLQK7+PrnkqVQt7ctPlYc7WT7NIGV+T0/oG
	3itJ+rLkfoGCMQl9Ro/UKPuFVIXh6WKBW6TCVYUdBKg==
X-Gm-Gg: AZFdTZcfNUlQzwt5wTLgHqcDbwbGlk1DmbJgkQTraH9NKB/qe3z4m5k2o5LE44sjh36
	KxwVxtq/dZ5wpw8QiF2dd8Z7GUUT/mBhDBTb0mfLl/rZ7M+EXendRYfbvmFycGb4TGQC8AatSr9
	L8xRUN/a4d9V4moSl9tHi50hDg794SsOBFkr5ytGl6kAQEAZvDcVNl3kK25o5XJB4S04sAfoHnE
	gV60pqS6TxeQye50cLaf9pEzkX8R89apL66X6QXTXVi6qNq4uAlYGcsml4Rt17HCQVT+0o/54ht
	7CqLnlKlH5UWgZk8RNSBK3ikryzxw8gKTkAnj131XD93ncnBIxeHbFzKYtOCEAW4Y34hXGV7UCQ
	fypO5jCUXgfqABs6qgbtcYbCezKJzzxy7krGVkoJjRe5LPmvynyC58puBH5nygXZqYJBXkic+qW
	papwVEWTIhsQahMw==
X-Received: by 2002:a05:690e:1686:b0:680:a710:b0f1 with SMTP id
 956f58d0204a3-680bd5ac871mr46915d50.55.1797464994516; Wed, 16 Dec 2026
 15:49:54 -0800 (PST)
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
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
 <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
In-Reply-To: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 16 Dec 2026 16:49:42 -0700
X-Gm-Features: Aa3M54qrqItQrh_Dd25VF1jkLvFmr24HYyamc8FSaggAziVGJatU4JC1WI2RD4Q
Message-ID: <CAAv61uR3OxFGyEkLMV7dhc6YNU9HVktS=+Snm2Au-Qsd2E7-yw@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 12:32=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
>
> On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai>=
 wrote:
> >
> > On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google=
.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > > compute_score() scores a listener bound to a device higher than an
> > > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() ret=
urn
> > > > the SO_REUSEPORT pick of the first socket that beats the current be=
st
> > >
> > > This has been raised multiple times, and I have local
> > > patches to address this and related issues more cleanly,
> > > so let me post that.
> > >
> >
> > Thanks Kuniyuki, I am fine with that. Could you please add me to your
> > patch threads so that I can locally test your patches in our local envi=
ronment?
>
> Sorry, I noticed that I forgot to CC you just after sending the series.
>
> Please check this.
> https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com=
/T/#t

Thanks! This patch fixes the issue for me and my testcases are passing
with this.
I will keep an eye on when this gets merged.

-Kalash
