Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867809;
	b=XBHaJpXn4qqsCr96zUlTvIExVw2s1aBNciwBCwy0ENQiwf6LWqkJ/odRpdtZjP1DmFc6
	 zOE0xrp4cAC7Alf9s6ChO9xRErcA6nKi07/8EPiIsWdby97+z81h3/xYTSGNFimWy/pf1
	 IfwI8PvG7M8E+QPyoA6GWhn4t5MAYAnBBWR0pMWMjF1gnxJJoQLpCEY2Lo9B62gQyALdx
	 3Lr21Siez9aSNcgE+lffcW8AQ7lUrM8mVoBK5YgnGkS4vu2SyNn1od9ZxHNNA0jLEPBoM
	 9vYlr/D7IeXXTmoYLZdhBiIcT0lv+QLSRlqgEcuqi026IgwyygyN0/NAOvwfGFw+Rkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=3nqlsp9kdIpdQnH8XCzhYn3lNbkCN8jeFQihIDnZ/Qxyi0d+yo5ijdfgK91D0S41VLnD
	 LfD+rRZoX52HjMhd4mfvc4+ifHM5eSy1JG92BqgQeLJSWW0eT1NrDB2tNKdNyksdW8kW+
	 reV2c3iIMN3FkMvVxDSaQx8u+ObbTJc8jjCmy2D2T4fijcKKAUDynjLSFluym5H8IkdkD
	 sRiK5kW7oIHm0F/KNvydjRFUh3P9EU6Rx+MO13S2/zjFMpVonSv2T9p6ebzPGu7k8vfRq
	 D12Dmx6MmVgjR8JjWuQI6iCAGQW2lU6r2PIDwf/ksvHbXLsuHBc6hqYGRuc2Na04NXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CE6606A325
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CE6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5336a723adso199723666b.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=rgbLfMaW0IEBCSAuYnDIychGPemYu/5Ze4vCvq9+Dy5qrhPeq6F09fUNwNU5994IKq
         nll2E6WtOKlOjgp3mnQOizXxeNyhkL1+ouZsEQsEYC90AtPuiqM0PzSdOaSbXOIE7UjB
         XV6fai2L4XJVuS1yIuPFyEby1xnALqBWzO/RRt7wwEuIVpNWmwPT6/kqq1yJ5LaRFw0k
         Aoz5KSjLewsfvghhR/MCukRsIMuKnVvjX+u00ewm9rUpQDzN3RvOek5N+fwFY5P7Y1If
         SquAAMrfQ++uXmG9cvqWt/yAd7L9bfRQKQEsIXQLS9xrNk4oniBAYis/7CFsqkK2sIia
         8w1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=9WZt3s6WqoMyhafsvtIhaY2T3EzYgI+WSz44H18+yNo=;
        b=GiCCOPhmOllCa/PwjtYATxQA8U3DFoW/MWb3xNY2X73UliAsFAZxyIXKzOW4uJDqHy
         tAhq6yi1eE6ld41p1n2mBBkr4OqOCkVlKOwN3zsMyqffvHJzPFedHj3obKlsXRWtsym2
         03hHzVPwTntceePAZslFzHPZ7WLbqifEEiGfNCLJdmgY/W9yRawSDfimuEWkTW7ugxb5
         Sf4MeErCMibLT1ys0copsu1Xli0JalxoRNThFxXMiXzyPAfQ+hQQj4WislO3tl3DA++1
         FXCVcvuCViHJ1zOKKQCoAjkKqUXSdh/Ezq0AQfM9t9z8gmSNfTI2dl3GMC9Tno+wupO7
         GlCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=hfxHeNWExUs4PCfCEU2TuCarmRZ3R6efmFd1kvI5Szh4Y+xmd/IGwEgDF9/nJTYivN
         D6QDsQjqk0Q21dzdj/XHDPQysBRbouvgtt2mqm2fGaQ8aZCVRRYFcf9VMlKRwiChriQI
         sFrMYUmH/d5frPlM0huBSztkXdzY/RdbvYwgntKDb2stcCi/LuXYt6+pFdzerWWGKbyR
         p87zBk6x+UcGWCeUaE8QpR7vIv2XHzbe1A1Ecea5b0fTZ0OpVZWCq4c/5bIQGY0K/V1J
         TmswIp/e0PmWMbzuQaeHxJX2VLNyResO1Z0We5dCQtAbW3tYEugyedytk56EQC0Phrvx
         aHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=MknFn2wEiBbweX8lbetPf4n8H3JagdClsyUpagVHDNLYX+EJJlSriGZYRIe806/k+F
         VWOkWlAwjYgk/+L5aJ+12ispvDyt+kCT+hVEirIY9+N6Pg4gk+yeUtbxkFxEZildEoCM
         YYc8hmR5WFeKL8qKHSu7d3SuZDRZiyjaEXAVH+Jb29jxoB28sXx17VuNYpY3fpnfdOlb
         CanLqJmjAVe/wXh4okM3mWV22owLbhyXrV7rsNsoc5UEfkddDg35tom1owShs4qCl5I9
         oQ7M2VhDKQDMc4wabQ2PfYO+6MtSgsU4YIqHkbKJeTkGzK1YuOP/6vt8NrkWHq28+cXX
         LtKw==
X-Forwarded-Encrypted: i=1; AL+hErEJ48bhAFZrp/N0vWt7XKtCLBfIVSHmzD/+s5m7sNgPYVM+xQ7xT6EQLnB5tiq1JRO7bKVahAmb7ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhjZmLJy8ETj2ILVjxXxvKZUpGiQCe4aQvXGiHzcWyPe8F8456
	XYIyErnGUkRvwHuqTXfsHNGvvwEybRyw9LmCJdPkzOeFHgZFfOKol58Qkbv8RZ6IE38jinJ1gMe
	yJLWM7+AejpE6iuisV9/Pena8Cx1T418NQ1/1d6XA
X-Gm-Gg: AZFdTZdnY+Zz+csBQdoB58AsXq4+KBXTC+3HplsBAEtPwQTKwpygnMUtOBbo/umEuaf
	itmp2ElA/z7OANdD9+jQCJ9z1PpeqCj6J90pOv2L9lxj+teBY3ZnE3BtwGWHAw56onf13xi62lm
	3K6lj2ZfuUcZyvh149QHiOXbeAtFzVjaqyzrXhxELSEY1l5I8l7P8ubZxotWNrz2uDQJJdIRJnX
	jFWJTmjsHvJIKjoMGa54MTb8p3mZ1nyB5NKWXm6C0fIH9QIKTZwJlfmQ2lF5HiGrrMopkMFPw4Y
	D8abjuH+62mGeZo9KFEnFbDwhgdcgQY1OK9+QsbXToyK+kGHQQ5DzF3/BUoubN+pxmr6ILjW5dN
	G3XSYqKIE6AJAEQdafJRVX/j6ZODgDMXCZkxAFUxbIgL04FDrYv7LHUxuxk7gZcHTeeQHtLswTr
	YX+hmq+BOEhXYsBjja
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
