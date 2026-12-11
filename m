Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=xJAqzDV2QOOsz1cG8z1Ob2Xc/vI/QUSbBcebywh4S1PCVq2XIsWvTa6aKPCroDQDEZyH
	 H6dD0FcfLnJaeAqz9c0Xy0LttM1Ojzk+NasGMogU31PFfySedqByne2ubCRXBWIaYqTEz
	 0ukv4K/xCGkA1wU9K9YQqQf2i1tdBOj8jl051lRYeRV347QvfvgoJUhyRKO6vOYJ9IeT+
	 mvgFgSrn8OyS3Yk8nV9+y3tqb39k27KnUU4xcKFF77+2kfFxwgQotD5a27rl0bhpervc0
	 02fvF9+RqaYglGP3J3Lt3hwE76+DwD9V2i8qC6f7m90uhiGDBxp8ZtQrtYOQTicWR9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=lyk96sbmQ6dLp26LWCz/aTP1xq8OBBe0G3+p+fwSo0DhOKnAroaoCv8NbRUmWouv0tCD
	 frdlN1y7cISy+p9xdmCZs7dj6XA4XCrUtsSNXduWOyvOw7aCHSEzn9pS3MKFtiiypd3cq
	 wN/9iU3+E4tNpnbtVnFmdW3ItUZTq6aiPiJaTuKszevoiKbA7ami76a81Pnv0n90ltnVi
	 U95myFVaMFvUbYaQaQz0xvoL0yeTsG6SYVzK7rr8hGUI4ogVbqE/BMqi5NRYiniqXi03R
	 Z3a9DrPphnP/ysIoeYWlH4e9BF7HRR7LMg1qLxNGLiboq+xjlIOQpFzMbEWkTWWCQvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D387606A68B
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D387606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so9042295e9.2
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=GKf5ihtTSEW95GP0NCs9YLQRfgdx+fzvK+NU/GwwdwdaUA6gpA+Lc8Zi7SGoyxA5OV
         nAcKS2oge/OxrHWjBovVdsjaIwYJHMRUW+/7XDNmVNpnMICK+dJhgtia9DEpKC43roMy
         XiwYCVrCZUdXsoY7izepOVyEvorhlcW3VvIQyBisEN7kGwvzLuQgO153miGRdN+Erp3m
         lggPvexeeIiiyWONrOxhlSt2JqF3AhDzi0qEFJz5CiRQLeQ0f83G4fx+cZ1Z2+M4/8kd
         pi2wPT2++FuhsSaROQMYqUz7DknhTsVT6JvcqGxhTlQmACjPdwBx3Cd1bWj3YyJ05o8L
         4WrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=5rlHq74sIZH1YnQKcpjs4/K4BRYZNQktWkCjWqy4q2U=;
        b=ZxEqFAg4XLJGMQi6p5da1fRhe0LwiAdcPAwWmKVf271A1Xz1Ms9PlXpLHuJLjQO3R0
         bayT4osWquKWPjTAX7FkZUeTvlD3RlCMTQ742dfXzEb/mTof7tziWwAXhbfHkOqRUvmF
         ecVVBUrOHQNbArRaNiBEMg1x7qXPuT4sjdeJEbvy3pvfF1zaImxDf6bfXNR3afIMbZty
         vAU5M1YvGzboWLYa4QAQTrpQ0z3uacfkG85/Mii+nLY/gbWx5wZRpvxq7st8M3+dR3R9
         ggixCinDViX20O+cAyK5dqPqpG6JRYoeK7mV21f4msehppUUoh+7tr7KQi7LmJcDG3Pq
         fTww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=zx1iAbpqd2jSWRpe5Zk54BPIupq9X5w833fqtPKvDgYpL2sPaZc0k4CljPnLhs3ZSe
         exjd1K45sWrqsgMJN7MKiLgAzb+gYxn36nInMHeuC0WymFHGwuphfzFOSLy8rrrf/D5E
         qXeXgK4PGMRrZGaVn4TJM07lP/s4VIcdG/+L8WWoK9UtvTG+74VIG4hrkTT7eDqJr+4f
         9g4hhyK8+7SGOl8sb6UsB9d8/uOavqkm6ImCZjo12olRngEPkOJ8PzZpcXddpCDoRBr0
         MpQ+uPBn8zHChj40JeZ4oj9O9qESpI+BlaIgD4gBicXv2CurgH9OfgEgL6hkeIJtVUwx
         jR4g==
X-Forwarded-Encrypted: i=1; AL+hErF6iBlfiap2v7jw6EkLugGzkYa74/1SCujiTuz9OdJ9AwR99eK7/eYmUO68I8ocNCmlr0aMFrLSqeA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qtiKOpowA0ZM1k2eveLxyENC7sm9W6l9qm+L+t4VByYRTPW26
	thme4wjk5DkL9/wp1Wv6oLWRmxTqkjVf5DY6RdAigDAAdjYjjYyCXXSdseeULMOqvw6AgJ3CqQb
	78OACdFGABCYrEWMUUdZmHJ7/K/4yBY0=
X-Gm-Gg: AZFdTZeUmYRMb42nRji7h618kadoZSQXY7t1weHcF074wH0bKduxSvdChNFtB36if4T
	QHIz2q2nrmbic6z3rhYUcPWSxRZiGE17HXwEvIrm5t/evbMRxP33j0yDKySVEIUU7rdV00R8Nlq
	HbcciE+W6v3RxT3F2zFNWKyOCjcy/T9Q2bu4UI+11pCJdYp+jktZz2vFcxZ8Z3cP7Y88XBHo+kX
	P+ICVvj2ar/zakoGIoqyevlYtCBjwhyWExZWwtUn5qLfDKNUrYH9M7sPW+bobtMmy+WXyC8X89w
	NMY0iExNsi0BHQ4K0kgn9U4VFPucFHQUwZj529BOilwKwpVs5Qe7wpNpkNovjgzFRP1KSl/dGWy
	hXIppa811Y/dtgw5R/dBu5+AWpCE+EkeL7r9K9bilu1IyjuMnIY+RK9zMyCNktiIEycMlObSnHP
	AZ9Jgd6ZJ6B8UcCcHgdeEnkGsMGNJStlPHBdTf/9c=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
