Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117436;
	b=nfDABzZEujyjnSTrpYsGMfVvflOeZTrKJixBmSZcG80cgbFUSKTg+mirfLaSrbISTSEj
	 mRuAoXNM0n8gNfttxo7/L4hIe2OiXR1BglgaRZKUB1H3OW7G7aZYr+cDwkTCSGkrXEpI8
	 6ehNGCZz5Qjb3RRZ0nF56bNVcWBnyn03TXEEDO0hNzJdEF1jEWisJZigEynBleIG2QB++
	 kB8twWTD+EfNzGa7jYMY/nX5sb1CRb9hcXIIXSH6mK12KDfSEYgEn83XUI+AwwcyMVOiR
	 cjxKbBSvrqiQ9bG5iHTrn5+uSVX7c7TAuj7+Bno1OT6UHO+j64fLdAovpLCEbR2w0nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
	b=QCyfM1G9nlv+LtRRJBDn7uyNbdMZ5XXtiKheNnQxzN6udwcrHGdymNl8qMHBD7cR2oft
	 ExW9I7aqjqFmzRZAr6N4MVBpp8Is7sm5eXxcxUPNL4ZVL0K8QND0L/yUgpd7yHmTo+hPY
	 Wf79jZ+8V/fpQ/M/VyGqW7dHS5TWLzP54kmotVhQhqWY1GRcFPQbqcTj8ePYi2SPjVdLK
	 P1Z1U2rYTEn426JmvSveB85uUJ14VW++hIaHREOGJ8FGkUbH06OjduU126ydCMKhTaD1b
	 2XIoz9/9lZZWRES63S7vmYqIou2GrWXWlgHMlFeLW57sOCbWnQ1P6Chdc8fSZFcuJLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G95s/YDI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F69606A320
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 09:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F69606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G95s/YDI
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso15373468a12.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 01:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117434; cv=none;
        d=google.com; s=arc-20260327;
        b=m29ptqaZLEGL7cwJJ+5FYMNssGLko90bP7YQUx+l07Yw4AywWEk9m6D006vnaRjOr9
         rfUYlzomhJcqlEbbpygiwinJz7v8TqiC0yo0cETH28Tyzg8r5scZDDNypjmdwQG+yxxg
         MCtG2DmkzDQJf/NWlJcX0KJkU7oOHHvjNjOBe6MEeR+cA2l+u/+8PcaeBNxXXpu5E/nq
         0RQbyv2QgcqmLXm/9pLdDOUEkV9aOUJRDv61a5rMSYWbAnEDSEZw4GmYcPoYqECS4yKt
         n1v1VXnx02seqe9uMHiJ0++vD6ePL4Jgu7MSNw7N4dSROWxPrKFzK9663lzHT1cpBWr0
         o5Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
        fh=wvvB7qNArd3f/cUa59JNGmV/0FV9E8y/uYTIRPZeYTI=;
        b=HSEZcf0e9A9IkN3YyKp8ctMxcJQgkMkFd7aV88w8ge3Pmo4PqCWbgIpq4OumU2fcSP
         s42C3Q8yAUAQyve09sRb1F+asLkg+XODJ2om7HTgU7kJufT1K2UR2ou87ft58snbt2R9
         uclyq0TYi88X95TY/4KCQR7H7cxitJJHu1Uq0Wt9vLlLzGFWtBbYDuHL7tyJ1A+a/M0Q
         X8Z0y83VLoQkft2Zj9Imx1H2NlzEfH8DtQw9ev4gHV364JXEG8iie0Pf3yq2IkpiiDlD
         q1FSkmbwnUdbnBgsrQ8ZF8KCLvoxliJoIfD/eptUW76PT6cWSm2NULWZNXUoVnn4tF9h
         +q8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117434; x=1796722234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
        b=G95s/YDI3MdxP9Cjw50K9JzE/42yL3OaCxlTCA3AQyGREJqvNjiKwVAwd301T0b3kB
         tcKRJ10L0YUZ7TEgnoV5okaQqn2GAb9Mawj4LK78jgpZXW2spEO6iShFEHLd07YJl2Nm
         y7MUqKrn7pZcJzrKSmG+dQ8WDLBtxyzqN0dDyk6gO24VlKTHzEmuDEGmRVh/5kro+ASY
         dtrcD+ZWaGPEJgStcZgCZ3EohNdTuzLT+9QaJ0qV3Znlvo0sI6Yr6VhQpv2tNzwv5t5n
         mPqlnVaQqFOfTUCcBBKL/oITbXpFMxXCsZ4Xgfckmechag7paUZClMrNbewdLVmH/VZT
         9n9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117434; x=1796722234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGBWOlWM6mic/aLj8NoryUjvPdwtov/z147UuXk1pxQ=;
        b=WcCVGWQGEfYO5RPjv1Eh8UEBDuNKCNFohICDayKkGDRUOiRgTc1As3ZKF+DP+taULj
         qfsR/xjfJ6L/tVfcfMfCm+EsRT6O4xf44Hwt7eEuCcT7LSWkDw6K32pDAkPnA53cjmGY
         dMZHd72yK7xwNtNneQLj++mLCXbnBmzIQ6mcWxYVUQxCsQf/ykwMeN+vv5wXx6NakSD9
         X3bPtupBRduWPijuPxLxleeLrzycY5PaelRTVtDdgGGhuNnk+DmIySN96cNkhz2FDkAY
         pgrRpB1FM1qHToeyoi1qJirQwyXWuKudocsMfDaylNCHmmVpy4S1qQhbx4qMiowBlbE2
         IK6A==
X-Forwarded-Encrypted: i=1; AL+hErEBCjGs0SMvz5V+lsVPyfnkBxcccJZy4Fuza1GGfee0iZ86Yyvu/cqTwSZZrE9bz5ZQ18HEUco/THU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rJTCfo0oQfRkLnAIzoKFeQ1MkNeC606wTu6InzDEKea6lZ54q
	+AOXOPXNyhtLHg/8J8I8CVF+cxASTwllwxF+3J1i7LUeXjntCO1B8aInf5pp6iAidsIwHsPtG6z
	gVcZGY5wG4IBG5xfGzHrCcVCC7oU6Sms=
X-Gm-Gg: AZFdTZeclCVk8dQMFUOm/gvnjr7q4VRyOJiJPUPCGjE4sEBZbgvBTwQpcNNcFoF5T0B
	sEsH6JN6icQ673xdS4/XJepuPugqDJ93rypSDNNzMw+hSsIN4/BiDF3pIcFVYMwZQqTZy1pdh8+
	QRnZUl6xFPEqBEnP4h3qTXgJemgr/5V7v4YyypJN95MfpnLY9vf9CqO+QUlK/eDsAJxxR2ZF/gT
	GgX2XvxuZiamNhrVu2vazGY8Hh0PRH/4S7t3PngR2M4ChFOW1Qh2IIFKWqYUcUVhAO1Z6o1BBLW
	QecPcGjxgYfWtPGD/MYtbiya+Vo8Y8yuJwoN0lJ6vqBR1+9Qzkd3SvTj0a2CVCt/iDJe/eXhWku
	HFp4LZVv388RXhWKeIG8IXfxESdBDKh6QE0Q=
X-Received: by 2002:a05:6402:5005:b0:6b8:791e:5d4d with SMTP id
 4fb4d7f45d1cf-6ba638a6273mr22990681a12.27.1796117433997; Tue, 01 Dec 2026
 01:30:33 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118041238.14396-1-evostrov@amazon.com> <CAHfVqdVw9OQ4OPmpLp4pJQhFw_9E7SLwNDjYXYuuGkU95=gGdg@mail.gmail.com>
 <20261123181346.383390ae@kernel.org> <CAHfVqdVkTOYR_1So9S4pQj+xvvpoJG+qFY0zW6eOFuUzxBiigQ@mail.gmail.com>
 <20261201082848.4513-1-evostrov@amazon.com>
In-Reply-To: <20261201082848.4513-1-evostrov@amazon.com>
From: saeed bishara <saeed.bishara.os@gmail.com>
Date: Tue, 1 Dec 2026 11:30:23 +0200
X-Gm-Features: Aa3M54r6SISzkMa1x-abtBkc5IQgW9q-2LybNNArcWizcuSKXTARh3L9F0OP7OI
Message-ID: <CAHfVqdV58mPf6ABLgvBUtdKrxiVytvywiZkB_djp_qrsdGhMsQ@mail.gmail.com>
Subject: Re: [RFC] net: ena: use tx-push-buf-len while tx-push is off
To: Evgeny Ostrovsky <evostrov@amazon.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	David Arinzon <darinzon@amazon.com>, Shay Agroskin <shayagr@amazon.com>, 
	Arthur Kiyanovski <akiyano@amazon.com>, Gal Pressman <gal@nvidia.com>, 
	Michal Kubiak <michal.kubiak@intel.com>, Paolo Abeni <pabeni@redhat.com>, 
	Eric Dumazet <edumazet@google.com>, Kuniyuki Iwashima <kuniyu@amazon.com>, 
	Shai Brandes <shaibran@amazon.com>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:29=E2=80=AFAM Evgeny Ostrovsky <evostrov@amazon.c=
om> wrote:
>
> On Tue, 24 Nov 2026 11:08:19 +0200 saeed bishara wrote:
> > On Tue, Nov 24, 2026 at 4:13AM Jakub Kicinski <kuba@kernel.org> wrote:
> > > On Sun, 22 Nov 2026 10:32:31 +0200 saeed bishara wrote:
> > > > IMHO, we better introduce a new parameter, that is agnostic to
> > > > push/pull mode, we can choose to deprecate the current one in the l=
ong
> > > > term.
> > >
> > > Agreed on new param, not sure about "agnostic to config mode".
> > > Or if we can deprecate the old one since its uAPI.
> > I mean the new param will be served whenever the driver inlines/copies
> > the packet header into the ring of descriptors, regardless to where
> > the ring is located (host or device)
>
> Thanks both. We will add a new parameter instead of reusing
> tx-push-buf-len. We will keep tx-push-buf-len, since it is uAPI.
>
> The new param is the number of header bytes the driver copies into
> the TX descriptor ring. It works the same whether the ring is in device
> memory (tx-push on) or in host memory (pull mode, tx-push off).
>
> > >
> > > The driver can store both values in one tho, effectively forcing
> > > them to be in sync.
>
> The driver will store the old and new values in one field, so they stay
> in sync.
>
> > >
> > > All the new one tx-hdr-depth ? max-hdr-len would be more logical
> > > but we use "max" to indicate the max value for a param.
> > yeah, max doesn't work well here as the driver inlines this fixed
> > number of bytes, even when the packet is shorter, the driver pads with
> > zeros.
> > I think the name should highlight the "inline" attribute is it's a key =
one.
>
> Agreed. We will add two attributes, the same way as the tx-push-buf-len
> and tx-push-buf-len-max pair:
>
>   - tx-inline-header-len: settable. The number of header bytes the
>     driver copies into the TX descriptor ring.
>   - tx-inline-header-len-max: read-only. The largest value the driver
>     supports.
>
> We plan to add both to the ethtool uAPI. Does that work for you?
Ack.
>
> Thanks
