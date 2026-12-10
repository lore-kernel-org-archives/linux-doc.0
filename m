Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=sXAHvtko2KZE52mpfg1ecrozoIemewhvRZ2oNYup3J/k8JLxEcMcVNVhl/TJ4PNBIhUz
	 2u0vgqDgRkID+822eQf03cYrkoSusrrtZTf9VC6sVs3kGSRKAiFwz8GojQ9Y7hpwir1+V
	 bBVIRHZeYkkfJ6k6/UogbkEEYKT6eOZbQYgyr15GQvyKgV/Cz/erv32e/rNd7vmhku37X
	 EshPEF/gv4ojUvBe6Oen0P074zWkoONZaMItX3nMFGyF+Tp1uThPj85CZQPbKoeOLHeiC
	 sAGLaBL1E/9/cm/Mo3QuBi3EcsQ9Zpwch2W0y8UhiLpmuOZYYXxqZXIabEJ+vz1uaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=RSENgYNk1H1wxirNhYKlG39p8nk6+ISbYzJWEXAA5dYiDk4ThaFAdc2DTKcLgveprjXU
	 o24ZKR+Hsvl2jKiE1v/Zkq26KiWebGWbD9CpddXUKSemMaohame+Brpz5hQPq9zq05jea
	 2RuUuu9QzqVV1p3Ad6TZ1cC0vdMCnWJsUMzY2LLbwOAPnXea/1pU76CPkz+iSDgF3jxjp
	 T3RCxDd2xc2AiWFifMd28xiR5Q3qxeA8ZazfsQZHbtQ9GyNT72a81TagJF6CXFH7bdR/D
	 3dccNyXH2z8XQ5pMxI0qZ2DrAvycABcWsSkDjfRHbPfg38gB0y4eJ/veLof67Q6Qeew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C68606A325
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C68606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b10d24345dso13753337b3.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=SwbgwuCFvPC9QJ6ac+VnEL3qK5dfcQKDmKwIZRVwiBV+OBKhm+9mbWNcbi1ltGwigN
         fXMZcHbEesFb/BM/gPTNy1uG816Mmav2gHmonaScfxIvrE/fnY93ApJAPyLu2iKJhair
         7rv/OMvysoSB58jy/PdYcpz3non7PWf7T72Z6hdL6T9wp+Z7aiwu2vIupak022BCYA48
         bClzhxhpGSO4eMNlMK3t3btqUD3D9VVhgmLt/w7X+vhiz3+DRBJtlWbO7hrTm1xEULFa
         gqqKxt3Tbxzus7qgZLxIUzeMcAHwGZ6dPZhydpa8sOrvWsIUjROnz8+dx1+e+w4BV7rI
         dT6A==
X-Forwarded-Encrypted: i=1; AL+hErF9huF+25PTYaO+uNz/vEvpt+Q8NXM6JFv5XnHVG69KIGR2U2ZDqQWs8lGF6E/YBNAypuVnfWp0XqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6BXmn/2NUc4EEnq3Ht+ICCQD4fg6ZO2HXVG1JIdsDOE07itVI
	JVUJhZeK6hsAp+qT5fNVCHN36XRsQgq32q7EbFBWhVqfGnGhxQXXliSQzopZFaUgP0o=
X-Gm-Gg: AZFdTZcUR+WIJs1jn8upVBQXXzb60ctdpa5/JEZmXmyQZfxNRjXVdeLHVFUgQoOF7R4
	caUtvEE3B0dxPb1Blvwj4B/SGtJYrFg5qNULL79F8Bx0SEHM9m8diYtOki+OUsc++9c/XJPM+sm
	lMgZU3XO32jn4uQiXr2fBWQawFAFPWzPvuyEDBFhbLX4UH4q1heYkHdXiLTtGcJrrW65K0qZ7vE
	ZB0D5I8ninfEi2619IlH6SgZr8FXnils5i1i2arWul01udnuqUinyvIy2K51Po+cisDzzkKXwdi
	DyfysJMoARnyx6XvxYDmtPrP0AObYiJAdJex5i2Ybk3r4QSCZ4goPVjT9NXFlDq7DU/iu1m18ll
	orhNeR20g4Xj0eaRMVsRWedoumV2pcHTb84ZNA2bIhMr1I9Z9Ss3TsikCTclTV4AuM1HnZrzPJw
	RWQmh+rLlmtmuDDlxD571n+Fgm93iVViNYrbrMjBtcGRXzLWtwTT2w84YMx3NJBYlDJYJ3Bw3nX
	Jp6qeFAEHANMRIBvPX+6T0bDnhI9Ga4zJccZG0Iz3Yvc+RAFfqY86HjfGednly1ChECK4+GNBIW
	THLidOLoip4sXoFGk/U9jYwBmqJbxiPpSKFgFgqll8nI8qy5Z4uA/W22jM840aIVqnERQdPgZsk
	vpC64AUKIktquwInwsHvhz74wCe+grgvie6gopKwf+3pmvwrPz1ALtxeSZJHBqhFTVGuvNEd+l5
	RiPIGukA+zGhhugQt8xMhP+93j7m57oa2efiruRvwYwVbRtz5UcHUfmlBdyhTR0KmrkUz6S44pa
	xV3KEVSpE6Z3CaOPltu
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
