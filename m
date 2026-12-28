Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487780;
	b=V7RIxXC0xaJUL9993eqdoC6eXmFoX6/a7IHDQ8mE4l8u2S+TMPkR4H7RfUix0JxASNGY
	 XhuQLg9LZsGSZldJTzEguKLykntXSU5MQTHB7Oiyws9n5lRMqic5lXDZy/aR5lOLo4Sd6
	 ar97ZDGzdLdTMNuKBFX7Xn2U+9pLot3+wyYtBOGGt2vPQ+vIjBrthRAcoH5HKSaqjJiXv
	 XyDH36H3w40nsMRPCQ17zAfRKOnLqbbJ1B8p1BUXLUnS/DIvRcdcuYFAtk5CRX7i9fFSn
	 WRJMle0c/mP9F1VzppzFldDGzRoZ32yow4vzHOXXrIsmHNGP/X4noO01dC+guvsPHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hH2wfbDHoaIeNj1vG7wDZEPqxMwRly2vxtSbk2iq7aU=;
	b=m4GZphRdJj7wR7t8Gr9WzQzRU3otphLNb9UvEchRuKbMJm4mEOJUNf7I3J6Cbtpwvwcx
	 8k5+DWa7RYHMG0Ptor9ZyNSXnXo9w0laTwjOfhHU6I/UCeX1iVJd7kaunni5IODVcqDbW
	 6XgG3kSPKW8FAHoCDTI3EP5DGC+qky7z1tYa2rBcTcSzkpGN2Z4LkzgrSV4sKdUA6ZmaU
	 L6wKukYieiBcOHUlM7oXLhZ7UtoKyxrAJGxXo3QOhVZacSumZQxknlRdhGXuSsxe8M3Pj
	 S5VQ1omnCXE33DD/4qTF8va5QbEk0B73vMlmsmsI443Yu2noHj6QZu/8cGg553RG9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LwlksqN1;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F79606A335
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 19:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F79606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LwlksqN1
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso6532821a12.2
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798487777; x=1799092577; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hH2wfbDHoaIeNj1vG7wDZEPqxMwRly2vxtSbk2iq7aU=;
        b=LwlksqN1yQYNoJWgdWSHN88o84c7jYrRK1I+IMHsLi6KX49eEC2AJeRaDayflrmiEQ
         w2VFguv/czIzyosVjP5T0pFBGwR92b3PRxp51ziz6drstehE0C/V/50xlTaSp82dIe0F
         7fKlbak5moe48Krty9QOP76TfT1mWzxfhRLd0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487777; x=1799092577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hH2wfbDHoaIeNj1vG7wDZEPqxMwRly2vxtSbk2iq7aU=;
        b=bgc0BQ/4PGtjpfFYiZTXSuQIDfwRtRnYyrY2tuc+QrN/EtkvN5UidfZ7ZX4FqPXtWO
         c8CGg5ZVND89cvxEuXv/CuPbn6B0+pgg3N0XSkP27e7AJLuN6hTyzR9bt1DMU81gwCDt
         R2chAM969AQQo1W8pXR6CZok2MEXJ97Ut95kxVSeXs+n8D1oAnqgJ1PUScqQ0Nyo/EL6
         AvHJNtmetpu+zftjv/RC90S5ZpHJ+aUTFZiKbGEJj0LcJPR0oJwTt+YMSePY1J/NEIC6
         gVLEoqkHig3Idoo+xCjrTP/fzyVi4GJjqitwNZ8LsxkmNnrGsg1d8nxwQJ0thSAhlInb
         mMuQ==
X-Forwarded-Encrypted: i=1; AL+hErHgqzEGXe2LLD3U7NuMQRVL+3982nb/Ls7nugimd4nRmCrKyeo395GNO1wnhZ+0/hjVA5d5wqFOhMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8HBW6IHSktyKxZ4kEmyF4v3d4ZRUoE39+BpBn3q2D/qn6+Fu8
	lLDUslG//aA/8mE+Q+gghp4mt2PRfQF4lLjeCPm4KiqU6zz8HTg8AEczE9hqvjMtbkPUKDM0qsl
	j5Bks9JA=
X-Gm-Gg: AZFdTZf3OHysx7IXTkz9Ii5OMW40rKjMf6YqIpG4gChb/+Q82zvLriblzFAYY37sqHz
	YE9L2Oy3f8+F7VSr2AKAo+sfdHCgeW/insIqSKZsK3czcT5g3iIRkTRIsiBFuxYLF+vKhC1IJto
	bxgjxOOVxH6EzYJe0eBkoTSjXToN8luEgEeArZ3khLZcPfU9te4/UlAhkR/WIRLK15envRSCtcl
	8bC3GrOQAYcd6qFX02nby3B//0EX+rVmlxcM5MKn+g1DMe8wd1fDWWfJTuf54SKdJaKr7xqss9j
	qbEjjuFnBUVOiPj6jaeAIN1x8RWUCYW46LLlQei8U/uT1K+tbp05oHxOWolej81unxTzLA0Nj0L
	q+6YA+6uSezEQ83iHq6FjkDnxLNJZw/UDzPQ9uQ61zYT3meGj5qRwdjW4N8+ZE8gDjBv3W46Z+o
	TeiQzCHXuYnhmTMSMapyQrCrgd94cnuIEkSpptNo0KBes4B2zoyZnY/3JRziljS+qZXay+OmfgZ
	+CslNdV9330OXCQlKgkiuqZq7VxjgN2OHHynfehPSrq7lFQM/2d0XDPNrZea6VX7PinGCGt40sr
	9Q4qRuHxySqF72ZCMQ8MaqWqSWbgzBJNFNqs2GkVfMu+TPBsEMDd9ozRuaYTUGUTOF25JrqIjix
	0lh1zgjKXekiEpUMZRtHtKixjFAbXLHC99I8tEqlV1x8/bQ==
X-Received: by 2002:a05:6402:274e:b0:6d3:898c:3e5e with SMTP id 4fb4d7f45d1cf-6d3898c7c97mr11939147a12.44.1798487777393;
        Mon, 28 Dec 2026 11:56:17 -0800 (PST)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com. [209.85.208.44])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d65ae04cbfsm4059343a12.20.2026.12.28.11.56.16
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 11:56:16 -0800 (PST)
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so8933990a12.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 11:56:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjZui/kvzDJ7L0ZT5ip8xWt2q6siH+qDiOz+sXWFm2LHmtv/j8fHg3huIdyy4BQUwp3Y9ad99jgY0=@vger.kernel.org
X-Received: by 2002:a05:6402:1e88:b0:6d1:98ef:50f0 with SMTP id
 4fb4d7f45d1cf-6d300d11283mr9424376a12.36.1798487776746; Mon, 28 Dec 2026
 11:56:16 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <87jykt5gxw.fsf@trenco.lwn.net>
In-Reply-To: <87jykt5gxw.fsf@trenco.lwn.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 28 Dec 2026 11:56:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
X-Gm-Features: Aa3M54qwRd_Nnz8Mcvs5h3rh7iiVQGKK-OFaJyW5qLYVsPhF6EuwVnxfBL6_65o
Message-ID: <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
Subject: Re: Acceptance criteria for documentation translations
To: Jonathan Corbet <corbet@lwn.net>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org, 
	Konstantin Ryabitsev <mricon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 11:44, Jonathan Corbet <corbet@lwn.net> wrote:
>
> Whether these new translations should be accepted, though, is not
> entirely obvious to me.  A translation effort that brings together a
> community that works to create high-quality documents using consistent
> terminology in the target language brings value to the kernel.  Somebody
> who just uses an LLM to crank out a bunch of text in a different
> language brings little that cannot be had by anybody with a web browser
> now.  That kind of translation just seems like a way to fill
> Documentation/ with low-quality text that quickly goes obsolete.

Yes. I think in the current situation, we could actually go further -
it would actually be a lot better to set up some kind of "automated
translation" tree instead of having _any_ translations in the kernel
and have it also exposed.

I'm not suggesting everybody would translate into their own language
on their own - even though google will typically do it for you -
because obviously that would be very wasteful and not everybody would
have the resources to do a good translation anyway, but it feels
actively silly to have multiple translations in the kernel sources at
all given how good machine translation has become.

Adding Konstantin because docs.kernel.org would be the obvious place
for it, and already has that language selector - but it would just be
done slightly differently in the backend.

Creating a git tree of automated translations of our docs - perhaps by
language, so that people could get only the version *they* care about
and have them offline - and is incrementally updated every release
would not seem to be overly complicated or necessarily need tons of
token resources.

                   Linus
