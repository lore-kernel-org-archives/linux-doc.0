Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=EBHmMxSBO13jsp/Zr08+b+S9aBF1fBg7wE6eaXY09VRs4EwPcLy+UG9IYL9rCRrbUEeF
	 pHFwLdRCu1r7dr909M+iz8JRtsYe1HaxFlTN6IxssiLV90touZbauaYVDO4EsjfGLlPl1
	 wweBEY/sWKPt8dZ5Frz41LBu/nt3kd7eF3i53jjUYFN32AdzGkbverySk7nmKjGuEqLFq
	 bU9EHKcFnSWybLu1/tnxV72HysNxVHo4CKOb6CIIYb4oz7HdMjbdUxLxUYLz3TB+F6pbF
	 whHgPesivr1Vhi41crMx37mKOQcBftvt5wXvRwDoy8XxuHbUFmeNCkXSkv3OvXqnSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=LdHyJ9l0zMKRFF6TUrbRc7HMOtp4gFYA1PQTTqfwmWa7UEk5ZbQdfBGhHBmVVL+d+wDt
	 y9ZP5ovN2r9XYFqzZDnsH9vx/htMwEHmlhXtnZRyK/YmYgvKCwB3UoIWTHRmcmcIDuqp0
	 6u5ruEBOrOjsBAdxSBs7S4lGXuo8ZXMzDaCLinOmASAkjNq8bAZ9HNWpHP9GaffnfMX7o
	 he2ocQ3BNDWM7qM0UhwFGK3Z5/6wVERNenTyefue3JqKrF8ITFRl27C5x7oBiSJvhzbB0
	 krgZdHHumpuLMqDnWMMSToGJK0uZWnxwFRnmWCRfxsafICZcoUZwIkHddXob7W0tewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE6D606A339
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE6D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so625001f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=o9N092564ssUTo7/enqyJIj5KpN/BY/iCzwXoJTN0HNqRYEpsMKjnmTrbJzOAMc1NC
         wEjo1iGOKh9eySaohYDOy8xSLbzWt74VG+nsuNFGIUqU9YfO07CEQCbOMkmuNoyTN4pQ
         lHak6Hvrtf3IIuHCI4ml7uosuQXyJ6pQEXiZGMl4ZWno3y7vaY6YN4eQbLkdPIf8Fb9e
         szQBoLd1bw/W7tMg2Y3a7IkR1v9ohBE6azjVESXdbpegAwtEd9WdVYS6wEgNeBvkyFEz
         fl0xL2lB3Kr1hAvj6o1xvBIX81YGpiW4pm6cRZBZtOw8oKPldEBPgbhyJXtyg7vNVC8c
         UKqA==
X-Forwarded-Encrypted: i=1; AL+hErGaTRHzpAIT0/sAv/zI3TjJw7jhNqbAlIzbkMn+Hwh9ztYbukSFk9Xer8morO1FfOWmaVAsExfXyYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYPXRV6rJAM5RseytxeomAtwCAEDYZSx+Pb+O8+a/GxOj0SV0K
	dnNLE7Fth/jWvYgUyTPUGLD88z6uMqaYCIy/ZQG8+tWEVd96BKC6tAuThSBET46GU48=
X-Gm-Gg: AZFdTZdAZhR00Cmi8SUXjR5HHt/WF6PP5Q4hsXc1X5WVYGBM8Z7B+0lAcoOqWeCrWot
	iyeqqWCA2WUZHFP7bFYvNSv+kU8CvvKQfaN9UWM7VDFLSub10rS2Y26UGR1f1AghSqEYwaDr7lp
	EW+uxx3NSMUrmHCd4nPl/mqtlg48zpxm6vmPCpeJmXvF//G7uw+euR3ToRfAPhnYxVp5UImgEf9
	f1cux3NUwJqM1em4MuaIYWTUXEUlpxy+q6xHFA5qpKrZG4Nf3f5XJHjh/OOLr3IVKTrNhhTFUjS
	66dV2PgamK7fuDJXmIGgz4epmecdyqnzbKfq0MAPrRvfmauYT0r0eEnHCXcnAu9DqFRG2yL/tpB
	xMPr0vVIjgbu3H/iHz/gXTlZ8kwkxTCOP6GAz15d+YRzZVN1cvrj+F7zjd5+MniFasn9+A6rzxq
	N3u9KpHFPS249yCeY/EQMdlAbAnwD3upSJtT73+mgkGh6PSPnyWw/2OVAbw/UDVvNbWtaxldo60
	ZYJ13p/rjc5cjJDdilJzGzNSUdta/zJbG3nX9Yz9ijL9JQp7mK2Ft/W5ONkV2JdjGUe4qA5Z442
	1JQggtNwH18nUfwdUaeSO8cgdZN0fB4WAmH5HQE+YUz9wTQ/B1SN+7gQihbBcowofCRK5FMIRWe
	bJ5ff/PHNExdh1wVMHIpXRPFIMd24DSQvBdc6ouMXUDFpqX1AUWH3LKjAEqTS1+Jpfxt5euzEQg
	aUutvPsyKRc45hCNXnQOZmHAdNZn12M2yh0VECEO3cQd0kZAHr2T+OKDdqtW4/HMU8CR/0kweVO
	UGOFUtizzIjHmAp0zyAWmELMOqtfu1yQoyt95XQM0O4GsEXgpb8Pp1IEjMflMC8
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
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
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
