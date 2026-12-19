Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697411;
	b=Sxujq3mcHXV3kKiWrByZUqzJfBa3xanDp11RX+rPKMm1up9ORoahObuYhGkRW4IW5Vyg
	 knOBhnSE6ZyJ50qtUHHJlYsPOnmm8cqNrZBp0ps4bdtElXUVb1GCPc2MVZbAr3S3tjHXQ
	 lpxDp+50wqN67lTGQ/bYFU5JNfFM8L5i8Oxr18rrwl4SCK95xqYZwdjIGXmXdsFWqk6sS
	 vC8zm4pfzP3VJF2ouGQSsaWb77qoPY8uMUMvo+Uq3VE2ZuM8vjz3UDQ/Tj6xZnnbakpcP
	 cwK0Cqvqzh86UbYGXczYCUKwFAxOiqT82Wtw2nb3Yy02LWFugE8nXCxEK2bAqsbkWzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
	b=pUIbIVQHsbFgpXdp/hMMF90CThZJRLBzG8kR6r6KLUiPZiYIJcty1UpncQMJ4q5fyj1K
	 n5z7eNZhDumreB4SC6OVDsMzTz2jGPrR6fyb9FBxPIVmn3MF3DkNfB1hnRTzGr43Yft0Z
	 13ECFYBu+xJPHK1XKM4hdDQ0bHIwN8+OP/EpFlnbULPEnUy6WG/JiYt9kQwBSyF3Vx41s
	 JNb9rxQByKP6eoZ2KEok+xUtRwZ2TyaxnAYgmmzP7KbYK0c8EjX4aSzR4yVv/UvnLP6DI
	 Q3DEw8bKShMhQ/JB6YT6Uooq5EsexPHxMLSph5egnBTSnMaXlJXOu4ko512mQOG0KSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9DD606A336
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57ed36fe509so1634841b6e.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 08:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697410; cv=none;
        d=google.com; s=arc-20260327;
        b=TpPnqDq7102Yg0ESwiu9wznY9loNHCM1wgauCq+8LJyMK93Xc0eTLFePuFK4830cgW
         geuCrDY+uxcUx9As702sXP7ewfiG1QMmHBAuAdLiY4TAcKbmagHtULemJUUptKC17m2P
         L2vft6/hpV9uBK0RH+RWXGefJLlAqzVeS8gL8nc1NV1qgS11lvBdawqh6aEGBO3HQxE3
         dDkaEDlBjBtBoEYCUNC4LMT2iDv1hWGBz9L1CaHK08zFZX+YfrOxyM4VJpS4G5J9WHeu
         Y8wiOByGLRJJn3M5OO3mQl0FRjC328HBxq/3SghZm7Y6ezurChDklyFzFTs8pI5VTE6d
         2+SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        fh=4yBc6V8uaFtR7VQj8PvSO/DuLxRSm80kuKmYwqOtiiI=;
        b=Gy2xj6z/OiE88gaqnOpWsxqOTpMnbTFdg8P7Zx3IG1ZgDKthq72cDqH9TS+dL4RbCR
         ATCR3NrVItqrQk/0d3QT2LzGmOINVZBdGXLMtPTmul4dvjMvvwy3CK9TTjEBpn5NKcEi
         Zkh0BIU5iseCMmOxepiDcHu6De6/6oAdxqSZQBDeRyy1qjdAOPzrwMk8t56WF0RvFZTp
         egp9MuJ5gQlk8weuCwvqlauInJwlbKCqpt+hAXwe0BoZTCQgqXgufj7ZJSjAFXLHnkl5
         cOqLyBK09HNS2ZiPRp1TJlZEIagakwdUQFJUTX4wWoRqkkyu/D6U8IZZJzL6lZZpdUso
         ilHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697410; x=1798302210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=hANyUBZmBxG1zl0XGFMnilWGgobfzWJWM0bYq5VtS6d8J+4GASZISLBIm5Fhd3/ivB
         gSJHcvulaeF46YNilAkqC8CjDph8sC/W7Zu9h/xZ9EPJeZVyV0ZFHi0IBYQB/KhJGrw0
         +d8sr/+GW4fKwHYCpljVB+IjX54gegYN3A/u0I8T5G8JwNJ8TKxRAZ382L54+zDYILO7
         ti4xg3fuChorfPaKwKNEiJCv30HVsszeW9ARyJgfKQOIs+mDKjOXdJUXtqNIpBI/kKDu
         eLhdX2eKnTJtJ0ilg6g01LtSuwO01deG5/rBKEv46HKPGx9fmS6BQ+o1K5PR3oV2uzwP
         51vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697410; x=1798302210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=E1fIRrcY6ldikSUMTIhmOxRt6K72jtE1xl++c6mLUBUGciTI0tXrzVxzAmyXjH0ADS
         QJcpevCZFbAgoOg5XTjw/UVhGV0GvByypYpJxRckzS7Adkff9yquP6vlJaQAmLTcsSgr
         Fhe/ZJJ4ObkwaAuiw2DWM9m1vUVPK2uhsA8ASxzJR7NUlBO+Cb8t+FkBCrRTpUFREh2e
         w1bBy7300WPLXf9+eTepPZO+TnSK/xpHzgsJ60tymCKuRMexv4pmxyK3iNeTL+orixap
         j9LqUC529vJnvmhkBuxs1EZA1NKKTQnqMifKpnc/WeZjidpgstYH8v5MkAIJ8b0MBdzh
         22og==
X-Forwarded-Encrypted: i=1; AL+hErG78OibDkWIg+YDYZauodLnLiw40U74GLfsWRIFLhavZFlAKZMfGAQ3XQLU2w16f9cOKt9wnKnN3p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeeO8pUXduIn7z3fgcXP1XiU9ZNjEnPRuT+53xRadEdFdcmx3n
	ye4gUynWjoGlgiS9J4cF6rTwhEIKRJ660kq8TP5XXKwXyxZ56THvb0sZGq5bR3XEpEw2rgWM4gW
	xUXKuj+5lIRDl6BhWbkX06oQbZHUiOc8=
X-Gm-Gg: AZFdTZeartHRWFxKo4CNnnylGN22EHu18MVkj/ttZQKgBkeFgn71jr8Vk++OvBJIP0E
	SNpybargmKkO7z35QaMyrJJ2YD0qAtG0+/Usw+zSIfVQnM9e5DGBLP5ywBy70LctGSVHw2s6v1S
	QGZY71BVfjlMU7iiydMhkKO2H0Ra+LOmeXFYETaye/YCXBW0ryk8F5Nbe3gaWpwTezfxiEDQuo0
	a9oKfXkgeD8qUzmmBe9hXXoGoBOjQWQsiuwD+EQHu2DGd18rQwkee+QiT7RmWZb0yaZoB6obV61
	t4qe9fJ2bzQAfgupRHk8u5ShEWtXZpLA5T1UBqByGtCb0yUV0/5bJ3X/VLWQwaQUGWNWcwyTZZU
	FuMamJ7zEHZrNELzhq9CMutXLDHC04rOjdOXkanIRUPdab6e+yKToH4t+TsCFKTifzfZA1HFaEr
	bRdVeO6D9KZxVfsJMrNq+eKZ6kWXsaAHIx1WBqSTqXDQwDveFsVqxUZrqtARVEch0pHiBWIs4W8
	HZAI7qd6Yg370TPZ7Ao9gDFqRMbZ5VdgtZ9LIuOFUBryXc=
X-Received: by 2002:a05:6808:238a:b0:574:54c:4dfb with SMTP id
 5614622812f47-5854195b2bamr1828909b6e.15.1797697409810; Sat, 19 Dec 2026
 08:23:29 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com> <20261213140538.d235cdb9ec748da8@gmail.com>
 <ax6yivwZA0cTIWIc@fedora-laptop>
In-Reply-To: <ax6yivwZA0cTIWIc@fedora-laptop>
From: Ming Lei <tom.leiming@gmail.com>
Date: Sat, 19 Dec 2026 17:23:17 +0100
X-Gm-Features: Aa3M54puMT-F0m9uJghF1-V8YlEuGn3vPvRtk_EX586k7vQ0Y5a_T6UiqcDtOSI
Message-ID: <CACVXFVNjK8xeDHQtm-Eo4LpP2ZUpf7z1oRjkfkx-c+VtAnuz0g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:58=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> > With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> > pages match a registered shmem buffer still returns
> > UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> > buffer index and offset in iod->addr with the server's buffer address,
> > while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> > The server decodes a bogus buffer index: kublk fails the write with
> > -EINVAL when the index is invalid, or if the bogus index hits a
> > registered buffer, the server silently writes wrong data from that
> > buffer.
> >
> > Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> > ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> > writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> > UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> > Documentation/block/ublk.rst.
> >
> > Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ming Lei <tom.leiming@gmail.com>
> > Assisted-by: Gemini:gemini-4-neon
> > Signed-off-by: Peter Graham <petegeeg@gmail.com>
> > ---
> > v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(=
)
> > instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> > corruption when a bogus index hits a registered buffer, and document in
> > Documentation/block/ublk.rst.
>
> Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Hi Jens,

Any chance to merge these two patches?


Thanks,
Ming Lei
