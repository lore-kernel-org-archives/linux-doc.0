Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798580549;
	b=LpTcQ6sVeWsf3V9Q04U3svmqXl9gN8kW4dD6Bibg5Ebni/vrpj2W5j7Ti9i7h8UCR2hf
	 1lMgBelAizo0pdl2fPjn4RjrbcI/j+CLL7Eb4B6CFiswghK2psZA+U+vp5MYIYpoPNROi
	 Y2tzdXSlFhSQ79zA/a7cENY0s1ZbUw2vzvjfrEmgKZpMap4HXKnpME4+rXxQlNQ0E2Nr1
	 LuXxB4cb+FVru94D6AMXt3nGcQeEbx2jV7s0ku51Ap0ZIQIhJsLklZTinak+1kc0yU29m
	 l8+R8+nDZhpEFF5qLxL9UKC+wx5suY+hWyZYnSJjbcNEwA6S+7vz3T2/v11LVdiDn3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
	b=tEv0oUMcK9DFGpJ5HNibDXPblGajLKB31NHwBg3T+1ifEnyRg4I8yPgHdRLdibtjNoNc
	 Z6lR1YOLNTZ2HHZwvBrEn1R5XkgDe806CB8qxgh2aMOEWCo/OGyPtNclOPs6PwJOkR/7v
	 mtITePofg0GPMFqBCiSWkImj7NUW2JRW01HbVjHHCd1MxIR0zKAmVj8oIBjcFmG0kTveG
	 YBdmb7uQXrUOtUH5wUjEkCs5rT9N98BmoMdJER6oF0WY9HG/nQA44iAv6WiDTyMDwEfzA
	 IFIl3NYYCFBn5kZnIPPlBjWgbv5pgS/dOEsylz998IXKRfV62Jqk+u3qNlouBpTYwzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkQBOvMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAB1606A335
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 21:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkQBOvMz
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso7435771fa.3
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 13:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798580548; cv=none;
        d=google.com; s=arc-20260327;
        b=ep1xuG60fszTVXGzEVFvCRZ9S8lDHqJhKtuc0EN3DuMncXw8fcwpDb42d8Wp9Zt7IY
         qaA4KwXpwnh2DC69ObZGD4YSnT9zix2XMKVV2U02qsZGggHz+8G1Kx7Z1S6zuCms4Xb8
         o8izatEmkf1TigU1YhZsmMOo/5quF3Qx3QJE3uZq2Xt7xSoImbk04A6P9JYpfNEeV+jg
         lOAmA0lfUHArfjKUzlDD0u0LHgEF6unQ07ZnPCPWi/8oQH5jc2KbxQmLgSLgSjn7FrFt
         1xSyEbVM7/0GViV+E90MpRrhmXgI7UCYnCDQGPWiyA7FQzpuNBjQQwaWWILWf+id71tn
         nDJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
        fh=JYNKaDVjUCOojbwhyJ1cZ3rUz+9YKsEdLL8Gz0GIMa4=;
        b=BCNJxcv2Lk5U1Gxa3CZ8SLNvpLjjAmjLm5sNuYLLahpp5YoC0IRE0d7TEk5vcYnzJu
         FCIIxbm4fncLWA3b5t0MKv/+lA6UComyT1iWpZ4zJvtSvTt0LfeYW1il+Mh9UekbxKHh
         eNrJ/w0WBUHd4jABAqJ2s8Z6SF8gaUAx7Jl2NergRiXvQmt2j9eFyPZGb/o6AEz/9i9d
         2YZgPfuUHtMi/XhJpxCLZlpltOkplvL/SpEaTzRaz7DoxiHfES/U3JCuDv17Mc0fyUSL
         l/EYcsBL7EGkKE0eI7cmbgfzUqXPUXLSFiot4J5gQPFu77pvB/FtXO/hSVfAKB+4VyVL
         c0aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580548; x=1799185348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
        b=qkQBOvMzEqgytYkWSDI3JsVeNkBoLP25ipZ6UttjlyeQ9DI/xkdL7KZQ8q77uLrvfC
         SZkygDsh7nc8EaKbonyTPPndQJ2BXD+EChYKJCpmFGIW8MqOVspROSi1zQD3J6ddqw6F
         TpkwAhf5EIdWnjYDq8SH0H6pDyKnkgMHB4StSJBUzxo5Omkfh9OVS45jndT9VHrdD5kW
         t25fvcjHZt9SMx0rdeR6IoyAJaakpQjPOCjLcwZ5gk3GyAwe1NOhcBpZZniS/4emLaMu
         g4szaDOQ0mZoAz8GDVS67+T6V32tVhRaEh4OWHtn2WJO47EdEneIDjJe7fy1GZxh3+Oz
         fLBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580548; x=1799185348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s0hfNDi5Fh5EVRh4/Q06H6tTU/LUaG6RyaF4pVYU3qU=;
        b=O2tbRpLjzfSqrnUXwf/ajYDKSeQMlAVYMVA1dIdw57NP2MtzX2bXc+s8HQd8AjgsHH
         33N1Dz9h4hX5OIV0fgMoRtbax4f31HSyeJy0DhloHkPjyGvkdD4UzGKf3F6pAuXDZfDA
         WQ7T7lMINULpi+TNJc1J/7VCIrMIC1SkRS7tD4o4boNWyJ6w+jOIYMIiPdAGg25xGok3
         m4GRIer/yT8rTSl69dpQfMo7580KBH6LnBBueDZ5ow4VsXps87ypbSqvdl9z+ESgNGLI
         8lh46/GDY/onwctJ8VZhuDbm36j4BE7/K0L6v2I8jOUMAMNBzQKTTO8v2aHSE5XT7Fgk
         kd/g==
X-Forwarded-Encrypted: i=1; AL+hErEF6Dcl5crnlD+qLc2bpSO/agqDhqn+tg6ABuQH6l0eY9ApUT+IIzdPUN810Z8hCncIMGSIrT56oUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEueOP66x+SoFJMlR+EQN+G1E9fz/y5J1OAIHBmKbckng/SRVV4
	xFQdDOdsRz2n1OoTZFCHqOhmgu+Ez0MUn5XRFkQnuLHaLKFIFCVA01qlUuTRKJqeya5t3nqU3o6
	LGvpDkAlQv1hYj0Qo2UEKO6xIZJqIV9M=
X-Gm-Gg: AZFdTZdMxkEGualaRNdU1ojEZ79NVj+LW3Pjo2KfyYWVYfRaCidfrgJ83nXoMaebFhh
	qhArTmkI3RIgHtmgAvat9U4ex3Mo5i3MZeuPV5u1pHuwgvMIUnQx0z1yp6REO322MeVA890+OrD
	1fDJKyU2yj/VVhopytWnOc1I7r/4d6DFXLzSl4HlO79+GuauBEVbmdkFiTtjavQOBLfr8UO9XFc
	KhKHkIEWgxT0YXA9zi7+Dqn+MJqb4uH8QZMNJv9wqv74FvXNeKYR3+An7Tu5nloQytKAmEoboTw
	7C0UrabflFDNLoTM9OAMJMQiW8/0bBA1W/PHC2sf+r/6IkvwmIutn1h0ZOKsnaCBiR10kaui4NK
	T/DUs+FV1miXpqGYwVcTGG61mkBWRHB+ySmPRaCI3X0ZJ2CrzheF6dUMi6UfiIFN6f8S77mwyfz
	sHaSo01296oyIhSYD42cvmAEIocqRwStksIq3SRb81KUcsHHgLNXc9K3BwCYrqLea3GeRw3koqQ
	16Jemi3ZkQgHkobT1sd5UUQ0Duui2+y0sfDxcPqhOEIxPydoZzslXKZhVEeZFodb6b/OmGLaOt5
	OpyHkakdSeBj/Yag
X-Received: by 2002:a05:6512:31c1:b0:5c3:99ad:64cf with SMTP id
 2adb3069b0e04-5c5a401f811mr6767558e87.6.1798580547411; Tue, 29 Dec 2026
 13:42:27 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol> <87cxqk3we8.fsf@trenco.lwn.net>
In-Reply-To: <87cxqk3we8.fsf@trenco.lwn.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 29 Dec 2026 22:42:15 +0100
X-Gm-Features: Aa3M54oNCyMudNv12V_Zi2pd6ZyObGd2ir_mD2HWNLZSt-_-nGeAGvzipPAH7m0
Message-ID: <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
Subject: Re: Acceptance criteria for documentation translations
To: Jonathan Corbet <corbet@lwn.net>
Cc: Eric Biggers <ebiggers@kernel.org>, ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 5:05=E2=80=AFPM Jonathan Corbet <corbet@lwn.net> wr=
ote:
>
> A good translation project, among other things, tries to maintain a
> consistent set of technical terms; machine translations can be much more
> variable in this regard.

I think one could have automated translations (at least LLMs can
follow a given style, to some degree), while keeping maintainers in
the loop and new people still welcome. For instance, it would still be
good to review the most important documents to be accurate, to
organize the set of technical terms you mention, to pick the right
voice, to sample the automatically translated documents from time to
time to find ways to keep improving them, etc.

If wanted, one could still know which ones were fully automated / not
reviewed by tagging them in the generated output. And, like today, one
could still refer to the English original when needed, so it seems
like a net win (at least from that angle).

In fact, by doing that kind of work, i.e. having an LLM go through
docs, it is likely more issues would be found in the English
originals, and thus it may be a good way to get improvements to the
source too. So we could get a feedback loop. Plus more languages and
thus possibly more people involved in general.

Cheers,
Miguel
