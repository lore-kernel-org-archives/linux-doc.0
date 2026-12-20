Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=ShA69sSfr04tOoTvDHt2ZQ76QuL0SY0QOscMoAkqXuXJCnEWMLbfqD0t49APkrsCj6nr
	 NU+fhfnoRCaN8qUlxJsS5FZ8GvEvZODozpUSi2Ig4ZnZTLvNeQsB6cd1yz51rq8yOe+wh
	 +WZISO4i7jxbpb2dWTer0M9QhpSxIUnOQjzRqUGSi6QU4rHR4c5u6vOhO54FovB9yho9x
	 SbIKnC8UW0GvT/hVt8xfnVnupnSaQYDiZBmw8SavEXcBewJ5dlWeaMaNOCxsAVSPLAaU3
	 Qldn3WRodg+PpQmVSxjoimmUVkIOfCGwg+OCipgKsL77NoIXrGCDaUuH6YecQO4UR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=JgaPm77T462Bb81/ePgInXl00AEGMxRKYr/fvgklqaxAKxAIOpr3c5CUZUzN2/5BHsg3
	 ujI9DhfDlWgCuH5ET39j8mPZaMA7NyaMZ8ArUkjPfKRs9/hoO2DvV4nyifiUU/xcU/Zj+
	 lr1HoB7MgXKAEOJEjeg/GQqDZeOGW58O2WMD6jRifDpqaHeHu7Zq0w4Xhbnvro/Jq+9cO
	 odXDAfRUo1mGsKyLpj+S6ZtoRZcpHwcCVE9FWzSqfVwAfHTkNAUIYwqRo4IfaJ1wQzaAO
	 aLDZ7ipmz2hjmieB6TP2zCdyHqqu+dDnwm6KfFvhYpcRkwa8nAoLVZlH1r4mNtAnU1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692D1606A33A
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692D1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so25540975e9.1
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=DRDIvciqKcFi1n2QYWo36Neaek9rndrJoby77pkKLIg+XsoLiqwgKM9wzUDJn4dudu
         7aWTq2WzLRPbd77/ivQ96GzyzvpyE/vXl/1oFoXjS44rIJURRHCUKjYqQTVhSkq6tYFi
         KtvvpNzstlZYOkdAB2IDUJjgjDw8eDg60ScQzAIfBNrLAP5yqrCRwqsvvZUHK7evIDAk
         fflGhyqxzKlOFgjjjJpPkYaoUBMhKpRqYfM7+gHfdwYCxWkZaveB3lm2B5R06vEN+t9/
         Q1jC41vLbJIrQhTrH+Iw46xzB+PQhywoGLRWRtZ/JkipOSu8/I6L8dD3xZTdU2FdpDLM
         bLCg==
X-Forwarded-Encrypted: i=1; AL+hErGlZYcPCsq+8n+JJ05M9lOo+fi6jRP/4FeK0HbLi68Vw/WBk/XZ9poBi/npuN/ASf9yx0Tx6jGw/Is=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP5X/beCzhjLI8TSg2mV/dU+uDCnJgqAsrZrbgKupsNabmLVNB
	0gnzweN96wi2Qz8z4ZJ2IUMk2VTVx3MdoCWIJ6xh04aKUlIswnUba0HdCuBvfx61jK4=
X-Gm-Gg: AZFdTZfy9lJOw3r8UQek+lsf8VNEnt/zluHdQ3AGMAFhq9Bx1Tr6m9TfXoZ34qVnOJH
	1QNHDoeQENVEHMwWSq7fz1u1yzcjcJhJhefq9yeLFfwQc3gG8sv0yP9fbHEdnI+l9hrDbrdwrhx
	xaUok/AyDNMG092rgm63El8M9CP7zCEM3f4UayPz4a7A52Swzk4Vd3swU4lCCZhOb8xyZxfkcWX
	W+FACVTsXM2iZDQt2mQaA06mIr5rhayqmavoxFE92SIQWaGgJUPdf7NVZ3qiMsu3LXK/J5G29Nx
	TWhdyTO7zAYffTWOmOcClbnL0+YHnmesCERH4MhSQD5dUdqK6RnzR3XCxqCX2Zg64/l6yu9XqWz
	IGsmB5bF8OwaoZ4dRDBc0adDHOc8pJpRgg9RSWX52GMjpDv+7Ud8n2XT5fQjo5aiF0zSRAstx+p
	IT2O+ORPrypNvxPelvbtESXK0yLTunZJdPiWEwGS98XZTEwg6QNZrv5MDkuOVPypPJoOrsWjFWH
	qT/jDgad2dOEEKkhQHk8/ypD23z2Q1O7dGMp/AehejIIeImv/94ispWbZQ/muLomw5H8OtQf8Uu
	zmfc10Yx0Nhq/8bhbWDMCzfauGv07DoJS0l5I7VOP5uM4r9gdB2ELCmQiKSKyVOTRAX8EPrugo6
	+OkI5eoaCNxhIdRYHSAw9Kuh1lL8f733+yJaztmWfckO4Ebulxc5k/wMDMgYfoPpsKXNKVENG3n
	9CLpwkdsUbauBZyCjmtgeQXON5U1/hlW3tk3oc5KqwQDxxWVeSs7bnFh1TYxVb9uEGlTFZVl1Ss
	9S5/QoJQsDOhuyDLC9dtGtzFZWanl8m5bcEpLlGE2Q=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	Peter Zijlstra <peterz@infradead.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
