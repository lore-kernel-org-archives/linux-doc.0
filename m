Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234506;
	b=qGpXJCDhiwRmEPPkUI0ntVRE5es0ff5FThsvYM2ly4nHbExnMb1ioidzbsaV8cFZQ6Ks
	 +FiMxjTxQn8trcvKnN4I2FYs4qBWFAlFQgPQyTIPvVb8/001o4KqFB6d1H1F1MvDXKW+M
	 yZCcjaa8unXZYzdTDOW2Vak26hZdgFmxaabjtz7rGgBD4JfYkA6slPEbv7GAeATTHbqVd
	 Btt2j4xue98Iu4qm1M8FHLC5zC0x/j3bSGYYzVBXrsmXmkUV5R2OUY9Baw2WI6PWOlfdI
	 lkfEZToxUd+bLJQajf5SNce4fdb+6s1evXSrvPAqvvVo4qkcalZZKVH6vaF7BN5vyeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
	b=UhIJmBCzCYXhoTVAxurwcx8JWdPxP8jqK2PmLSE+tRi+C8cUDByqmXBv9S+q9zW/2UZT
	 MQ3cKSeRpK6pOfghUG7r7RF9c2czRYpJ8NJcc1WiNiBhnY4o/t6CPFS15k5oH1aHh0P6g
	 QUpeRFbDg24L/uQfM+yhvMj+rqiDGVn8EjvI5xz4cTWiHpeNvtt42f3DOsT2h/pktB4cn
	 nGM7TDSe3T35mGA20fBwL9qc4di4XtCwoF9/XiRU14AA0sAk4vjoFBbxmub1KvbxbIrf6
	 6LOYST+clFTgSiofasEgPOdomia0cLfN+jlsT2b7BwVQjHimDjK3V93tGlhkrrOyzDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ABF606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01ABF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923e1902276so23618746d6.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 23:48:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234505; cv=none;
        d=google.com; s=arc-20260327;
        b=Q5RsxT/xgJn67f9a2xDaV9WMd+bwMcgt82+DCNtW2jPk9LA6jCNAim/lt+TRtI5IKf
         WFU4CmajyaNzbI3Jd+V6IfvglNhFKvpsFT5tdOpn6bx93jnzRX+tyemS6zaUMxfDMzSo
         QCYMuBYKho5wOCBsKW2dZ32Lz9wIJEYZh8yDRCznTfIQ8unPqR2mUSe5dKIZ/jk70BXc
         vrFJVpe+//Lf8EPG1hR5mk4wvOAHVCU04MKTRwIm/bIEVRMLllKvEny6LMedG6TpNcH5
         +fVSSn4zOn+xkSq8SlYL/nO+zx6IYm9AIR/FhciAf1RxjaMmqk++VgfjuMoigkwVXEwt
         eE1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        fh=IGbc3zSchRcGE7pljArfGW5ErYeWEw+WAkIezsM2oCs=;
        b=m5zq2ovAcvVJ3Nv1lP1UrShXm4Lklh63E98xPN9Jd7R2oSuCs5tv+qxF1PPaun9QT5
         K34c3S0SNZUzLJHBdCr805XZZRT66HSRT+2GLGrtZaQdXQkf3dMBTzqKQyIQ20aKowBB
         LgKmOWghsQvr+IyAyQHcj/YvZKM6EiSwTlV2MUjx+KT8y465Ak6yqYgh4Yy15qtg0/CA
         e2wWojT98WecvTCv1Y7l3KVDHYDBnaXyJfITu7UKAEw3LAESNLDzWvNU1h3+fewrKUVf
         uwRrLTtCW2VLaLjl94LsTAFuhlmW/N0bpcWp1ysDJ7yC5V49ZNnWXe04whi2GlbncGRA
         gqmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234505; x=1797839305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=sweB05LUoHMcI8bzcGw5r7Zj6dhRS1W1oV9oHhP+p/DtzR8psEfpCHkQlRN+vPOLix
         taE1YclGEG6b79r816IyZUWRnUGpMecyUHoeyB5EB/AbHU6qS+YFOpQ1OzXi9gvXiG5Y
         AGLEvZmn5HokHwdF336JZ0ol3ey6ubYIy2RADCFwXt51dk9QQbI1RkCskoBQSSS0Dxp4
         Y5sev5JZjUveUzf+UK19YVicWv22DqdRr+6aHXzd68X46Dz7SKe+PnzkNwTUPXPoswHJ
         hyJTJUMP8Bn+JM04yxBvZAqhCqFTtPWGiNn/KXqyjaKm10w9+JzJiYph6634WidoWyZb
         tgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234505; x=1797839305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=GrPUPHH9+/OgQxR+YkpM1YRzKRrYTo3HdMMn38OHmhnXRVgIbgeVDFi7a8g+eduEz1
         x14UwOkqn7Crfz+d3kJcQXE2TAsVtzZS0bF6zs4rGzxj09L2Bth8x6+xi8SE+9aRfzQi
         wYKhHD3oiSsOM8gqEisAb+5qqDXphroP49Sa09iB7n3FqiK4bZZKIrciUK/6j8gUk91C
         +OsyMYbYp015Xyk9rqUx419S6VGpQ9nN67EJEKGkp5eFI1v/06Z5ziu+QRhgjHhALYZP
         N/oGnK2ay2QseQvlI/1NxUXMU7QwUsYOoPPNl2j3NOgorjw5N56W9MhWrTrWi6b+Xh81
         sr0A==
X-Forwarded-Encrypted: i=1; AL+hErGRV+fyl662jClzgZIK8Yxbe0qh9a7G1RkVXR8DF3t1+qJkdSkuF0igMwiafkLYyc7RqxuY5Jt9w08=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBMiOsdZ+7a39w7crSKTtjww32ELIZ9kB9YYlbwrF/z1KRMSiu
	eo64PEHS6DysazlfB5WdDGi+AKCS+OBiVdefMPqPQxiwN919qhu3n3fBQg4A+vfFEO0LOHUVd9T
	BLAR+RIlWZ9w+QK4Ys71mJSSORB9hmmk=
X-Gm-Gg: AZFdTZfwm+vPXeUW8VfUt9Le9eL06AancTGqZtk3GaTLz2xXiv9H1WXHrPJQEkLjei0
	Pcx0lhtj1SRwVIpxDsvlW7owJcB+svOb/5nKKoUVHYlvPcYqc8wJnoHZyiz3YjUW+T/MI3pvb9J
	UL8mJQ6T7YQolXTCF5SqxQq0u/O+L0yF0DRgF+oeQwyaK1bSEjbcb6HS+AI6TWT9W9PvR9d+h3g
	hvPtBkszw57K93BoeykKLat3fctTaI3idgBTekZyJwqHljAPo9hEuZdaZ3Trw1MFXJ/3TgCpHaG
	nYuAgZ2Rqa0F58/urA793t/c12PHxr99MHS34BBvdlnSLSMToeRzZBbBmoKz1n2870txq7SolIH
	RvGReXyO5Pa/Jgtzg916AD27UlY8a6NPUzGv3kVzE8Z4XPObgqfejhyPOQg==
X-Received: by 2002:ad4:4eaf:0:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923f5d15c94mr112988006d6.6.1797234504725; Sun, 13 Dec 2026
 23:48:24 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210123421.2340826-1-zxyan0222@gmail.com> <20261213112220.533100-1-cyyzero16@gmail.com>
In-Reply-To: <20261213112220.533100-1-cyyzero16@gmail.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Mon, 14 Dec 2026 15:48:14 +0800
X-Gm-Features: Aa3M54oguiG3gEeJhs-cQ7zrWpd0tmsPrkFK7Zq7ejWoCMarnyeSNIq29k4325U
Message-ID: <CAP7veTJmm+sB-K1FMiUmmNgK3jea4oVFg6qHE_rs7qFiTDfxOA@mail.gmail.com>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch, chenhuacai@kernel.org, 
	corbet@lwn.net, davem@davemloft.net, edumazet@kernel.org, jstultz@google.com, 
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com, mlichvar@redhat.com, 
	mohd.anwar@oss.qualcomm.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	rdunlap@infradead.org, richardcochran@gmail.com, rmk+kernel@armlinux.org.uk, 
	sboyd@kernel.org, skhan@linuxfoundation.org, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Yiyang,

Thanks for the detailed and very helpful feedback.

> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter.

You are absolutely right.  The mmap scheme interpolates assuming the
PHC and the system counter advance at the same rate, which is not
true.

> Whether the existing auxiliary POSIX clock infrastructure in
> mainline could be a good fit for this use case.

I agree it is the right approach.  It reuses the existing timekeeping
and clock_adjtime() infrastructure, phc2sys can steer it to the PHC
with both phase and frequency correction (no discontinuity), and
applications read it via vDSO with no syscall.  I verified this on an
arm64 board: CLOCK_AUX0 reads at ~44 ns via vDSO, and clock_adjtime()
with ADJ_FREQUENCY / ADJ_OFFSET / ADJ_SETOFFSET all work.

So the shared-memory mmap ABI proposed in this RFC is not needed and
I will not pursue it further.

Thanks again for pointing me in the right direction.

Regards,
Zxyan

On Sun, Dec 13, 2026 at 7:22=E2=80=AFPM Yiyang Chen <cyyzero16@gmail.com> w=
rote:
>
> Hi Zxyan,
>
> Interestingly, I have been exploring a very similar approach at
> work and ended up implementing a shared-memory-based solution
> for fast PHC reads.
>
> > - Is the fixed 10 ms default refresh period sensible, or should it be
> >   derived from the PHC/counter drift?
>
> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter. While periodically
> refreshing the base timestamp helps limit the extrapolation error,
> it does not compensate for the frequency offset itself.
>
> This may introduce time discontinuities when the base timestamp
> is refreshed, resulting in either forward or backward jumps even
> when the PHC itself advances continuously.
>
> Similar to the current proposal, my implementation does not
> compensate for the relative frequency offset either, as the small
> discontinuities introduced by each refresh are acceptable for our
> internal use case. However, for a general-purpose interface in the
> Linux kernel, I think this is an issue that needs to be addressed.
>
> I suspect that addressing this properly would require some form of
> frequency estimation and clock discipline, which might introduce
> considerable complexity if implemented in the kernel.
>
> This made me wonder whether the existing auxiliary POSIX clock
> infrastructure in mainline could be a good fit for this use case.
>
> Auxiliary clocks provide independently adjustable software clocks
> with vDSO support for fast userspace reads. With the auxiliary clock
> support in phc2sys, an auxiliary clock could be synchronized to the
> PHC through both phase and frequency adjustments, while applications
> could read the synchronized clock without a syscall.
>
> It seems that this approach could achieve similar goals by reusing
> the existing timekeeping and clock synchronization infrastructure.
>
> Thanks,
> Yiyang
