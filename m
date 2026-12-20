Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782792;
	b=MO9pWawy8Ino1xku8xLXN2V71nqVZ7FW2qFb9byuFfYFXVXB3ZvBUx+JgX/QoPgU7+Uu
	 TrwuA4pdd8s0wR/OmYtqtAnmBhLoJyvIUjALJaFgYbzfEPeQOlMKjcn2GqIMGPKjx5Ui8
	 OBZk4Nu5PlE558AVQOmD0vLODIU4Of8PVxgzM91ZqBK8P/gA2m8bjasOlynma0AFswz9u
	 QK9JPIFT6Q8tXbsNaUu7K0HEWZNEiSzH6/bbdSJFfrAHsRVE5oXUCb/iiC0eIIwXkjiLt
	 RMRB65OWmgWDIbVLdMVCEpVbpkO28dvoIq16Trw36gM8CcXN3Kpg4LPk9/4k3HX+vnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
	b=lTubXHcm8lg9EnE7ifzADO5lZJXabDsZU0Mfus+N9+GJjt0mdH82SQzZFW3yZp7I0aX1
	 CAa814juMZrsM/n/PqMqINjuUnt7K4SkIHcei/Xmr5wkzLJSHnSpMWrTvCy3LYeT9yWbO
	 sxpx/rT8DFRhUbnsEwOv30zQFzl4Y90TNBSE3dbKEyP/+onM4Jo7QN7MzJ/5OU/YN810G
	 MDRniIVxRsf+OoeLdLMQ+R7YsVyjcSa7rHJ+7WqayN4dKDYU/dFC43cJs8Aw23wqyXcqu
	 eQPihJjGGBSaZoSjW9WGSN9wmREt0+eSJjnFBWMbHC+igS01kXc301hkyPFe19cOQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AA6606A339
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44AA6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21438085e9.2
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=eZEhvzse4VfPQlqaHq32tWFgdE3d9dRoXPibTPzt9qPhTmbOtSAVRwC2BNJDQZ65ge
         32shf8kHVZg+wck+UKqvXP34NBqlPiAfxch6S1CnfFiaNdQHcFIqT3t6vgiwWrbX4EtO
         dRFn7UTixRJd4B1x9BUX6uJxN469xbxHZ8mzU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=wYvAoZ8kPnCTAXWM9oFEyOkr74SSuX0FME4EL5G+/yMvZlmPKgJKQo/rXcP17bVk6N
         qZwDrRX7RHziraXgDJ4LaS3X8d0ACgZzlGygzPuX+GCWx9C2P4fGC81tT7i+m8HV0AQO
         V7alGySJ9Xq6MLWbZPG5R0+65gdvu+UYfxCJs4U4A++mbX1Cyrxovf+NvFHyj85GFew+
         kbR65D/Qzw7if9Sms4VtmPtI/62bwlFUJDan26bYePPYJeEsxBZtOCBDqe4Qiad8C3Rt
         wUTpKmatieYe1raIHbKBJFoMNkRxR741SxD52zx3CZmXoAuhlTHAQAdIjr8PYd7RgmxX
         2tZg==
X-Forwarded-Encrypted: i=1; AL+hErGqBN+Gno+HeZXKLkmsXma9f9XQsNJhYNomMvfZbJCw/L03ZRhZjNSzSoNl7Ps5mtHb+5l0YK/COFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQVfKuRGCGMAV/1w5pnaAhWhTPKNPw7me/hTI227vGDkYHy2Bh
	SUfsH/JFufsJhK4l2OywRzIITH2hkhYIlkRd+HV7/A41+028v1RpO2BFuRRLxULVp1Y=
X-Gm-Gg: AZFdTZc0DH39tegQcQXnqdiAtfOfpYyOHrEJYHiFCPPKVoJ8k/hycwm6u9aw611hiUb
	yC5TTuCWWMO1TnLW5RNnOTc08EMM1e9cAV8a/p7Wl+szCy9fVXl2PH0cIw5EB+Z+sLmBnlhr73T
	820QT4TEbfRhlEfhu89BQiXngGW9IV7zbz0RHSItFfX4rS15uXx9Q2j4Al2jzxwF/G19Q+w56zz
	hragRWv/DeBGyZ8msb8OXcxdViO2yvNPYKDzIkBR432RXMFQ3C92ErM3yAu3rC2tretWBr1JdG3
	iVSUKA52yegcA7fhX4tQjUBrRsD4vjWMol6iz0QyNDxx5/zUE4E15/5zSpWTvB5TpIbk0nT3iF2
	JWsUohgM2XtdDpV6knZDLpEaONYytKpYSK9T7iqyH68XxCoInr/d4eBYkFnfiFyr3osBocR+mJ0
	FoUpjdiW1+sIrb8Ip3IZV95fJcpWLbfw0Jh5NnAy/7DLY2jJq2HCAOC9FEq/4Q7TSMSQxBLwwtq
	n0d8NBlK0kGZmD1Dx0cF0xgN+8JSl3R9sOGggfTAgYeWDt5x1qZOPFRDfmXjS/rnD4gs2+JBRfX
	+u5kHqRwjXJzewe+i/ZWIl/BiJJkUpkqZuEHnkEwzhFxtNdCKTJedkIKLri1QyQypQ3IzZ3iS3U
	2dg/yYQPghpJP10t/0vuc7YTTz0/YTTFtvWmYuvSdU2nqCOVNY5Hr9sTz62sr+CWF26lr/jws7p
	pOdqqLf7VLYamadN0KKu+D22ynWf+eBeUh6cSo918Zxmjh2pXH/vpAsPaB/B0Iq3cKxsjgkIGKG
	g2O5C/9T6fWIbXLteEGGbwiDtO+H34E78tUwqlb6rI=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin
