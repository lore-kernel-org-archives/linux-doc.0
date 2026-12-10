Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=vVv4fuQRf8LJ5FysSSPtqHypQzCzrX6HfYLvDuNoxV3gQw/Aj6rV+S5uKxdLlMs1jtb4
	 GVoLJ9BwJjQwMQzxizLTT8H7sl2/nF+G5DVN0akmJ9SLEjZXfRYZOrzjecz5LXKMO8PGN
	 wRNhvQkMduYt6XepK0eL4wGKPjOVRsl5a3yAg+Q0eZ2sDz8wxmmf+hjxZLU1d7hMWx8+p
	 kR4IhWv7oBwW6XhfffjGLqbiEIH2DGMoyjPeJHAbWc9/FV0q2ZV7J2z1Ba5tNaQiLwyHg
	 3Kt/hlcH47Q0qBxZ9k+7gLe1Z04tyH9mM/UHywPiN7+BI4oGRdwCWStQvQ7I+aXBPFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=MXRh5ifAHtfEPiMD4eGHcO1hwSwQTzBYkXiMG7lTCKfMNQ9BPTM80OJ0Os8GNBUlL1RW
	 kgjKZ2PlEi52+jTyns1NtWBQlwMrOyVhvbekuYdaYR3qtdK+Xip+nxXqnkvvsDVXuCygE
	 RCWMGP+zW3chNINOVfHnBLtSYgLjDaipOCrkI4jDT5lhwfbt9TuK27IWUP072QEp+H1zS
	 m/7ZbvHE2IiXfG0aPbb9TGfHyKM/8dLRQENpGj4i+U1NbDtMLUSrddCOikXeFXKBKBIxd
	 5kmxqXD4XSV5rvC5FBHshFpRY18G5wldwZb7XX9KiTkBmQ+R1ds7av3t5CkMxB/431A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3581606A33B
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3581606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso1541319d50.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=zFnYvy4Xe0H5WO48eRxnAn7h69loH2xBG7NWZaGq1B1SIkSHHk/KuLEkQvKhbAJqgp
         3JrKCJedDfcibMfuHyiAi7J/k85x/jQVhhijkj3WhElIjJMsGUNHmi8faF1L0FajdkTO
         aeBVOhxJEdYMnw/G44CiT+FZRYGPvKtCFB0ege9sVLzhw592UoRjDzpvJt6aoI88nXuv
         i1Vn39fRAVbsAZo61cfSTFRKkcYzL36I4H/ZTUgf/HsAUTD3yC6it7+VLdEyrpDBJqrC
         PhPp03MXixbEsPw3nONo0WMfd66sGguV+9PAtDz+L8Q9fIN9g75udRmbdFXBkUixfSzk
         xicg==
X-Forwarded-Encrypted: i=1; AL+hErGKRMkb2twDSbmeZJwTF8HigsYuWIGFejYUhQGcwYEdd+vUjmKNfPCvxAJwUxzyDH8mqiP3tpBOnbQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xuWBESCor5NnxLGWffDVpmbUyqBuy59puRVYnBcf2T2msuPkF
	V/a9JjeOmND05OgiVuzsUvTFbmmMKToydpPp9ylYvQfDL4l2KF9Bny/edaTjKygpC2c=
X-Gm-Gg: AZFdTZfcdyrIkJ+yl4DUmFuxznsFTnmbgxcwvF3P4W0g5iST89qUAmEwql3CTkPt/Z1
	8pmFAavswJ42yHGUUM0a9OmK726GKcrVaJ/OwYgABcvpTU+9I5rDd7BkMyasMree4TsqTn6sMIL
	xTW+B1dRLDc4jajYKur3KytbnqjYOsViKSo0Fvgxy8c8iDQcwLOYYvilabYubOP8H1EcdxJbBwz
	FEwvGT6jvQIDHGzVzNoTPuBS7q3CogrWCocwbdLyLiFqRaI1iEI9yMmzRJ1AtoGunnV+yoQEJh7
	U5nxsEvJ9eT7eVuGjbCu/s/shJ1aZTyvyif+GopPIdqubKj6qr1l88w0swstJfFFtO9ZKL80KM4
	cBxh57GsGcaYen/EcgGPlxvRh2eQVtod8ufvKxpNul5h87zznfjxsbxXN6JniIyAZbggheD65xS
	PqzS27pLS5dFE3cwlQ32UwJDT5+wMZCzO5HyWf1KIRHymMSsvWqc29h8YyEZjkusgX/LD8ouKkD
	5XahUhwpoZyCwV1hDzUZfSayMczfYyC/M1zpJ2xjgHZR5Nh5X17rAbTT69m7Orp4RGwffe05EnU
	Le2kKRC8nH4NtFHB2jNHA10+sSj6u8C/Mz4Xc3aLU3Q4iKAGN9F3B0KE22eQo/KzyqoB9oSaXfE
	lw8ze97vOnMBVUXcOhb3/x4vUl04g/o2K5teGLGipTSqQi9CIgk+RSeKcU5G3zD/vXNokG8z+hh
	scgkP2+9a3m/Uw6ZOg2whAH+NnoYCViN1IQRMRAlnd6x9UfJK2b9NLAujh9Wfe/qQmTKxGgvTSS
	+Y0rwwlXQcwdYq8/dc=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
