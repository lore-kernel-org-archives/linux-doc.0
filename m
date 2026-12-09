Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858081;
	b=Ho5LzxHRby5BTLGlywOezmlZWDg0A3cSS0llz0RoHfO3DhpTldxq+tba2koU69nL+sZ1
	 HxYGWwF4jShcbjj/XHeuFolMJNC17+D2knOwRImvFhONT9r4yGFkCf2t2LibvTg7AnAQT
	 cKTE9TpcefE4Q26cNEcFFtRLvOEYhU9MZx9vDgIlmGUO/yCOA+rNRRfyUmaIZpmVSMW9S
	 NfYfya/d9fMZ/zYBaZAX9fhSeUGileD25szcH+yGf2kEMJ0a8QBCZggdqXfK29k6t9KHk
	 oCnXj+GgZhsKVUgGDg+qwtr/w5o5+DI/gkGVYWsYJQ3MTS2/jEOeOPhbKnjKmXm1WXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=FfDlG6wnmVPRF89u3tN2RH1ppN43bOrDGwCjenY26m7wLhoOjlnIp4mHvgN8Q5bRi2Vq
	 HApCzTvEt1QD0g/bkCYcMtwcwQI0F4rE8vClRzQc3nlKiulVo956OxCCFZ/2X0aNfm9R0
	 AGuoIvsBc+ospNH1/RYzP+baV02WaTSsvt8Ynw9v4Wws8Dy0FZRYcUmYGaaodr6NWPcCl
	 IjZAtr0/msatlVrfaMLHa5c39xw+ywTG0RBYUQGwkPtSi3WkCMJoPsI/j+4lFpm1/lw9v
	 F4oM0bHHCIE9d4sNVRhxRCHfye3ml2u9Wdja56YURs3U6c+kWIXHWdQUhcJUaWDI5Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41EB606A32F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so27278f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=sWAfnZpUFR6vAyy9MwMOJPdD8LtYNnTpIGLHyHyDoCOE21FtwnyQHkt9Xwukm05aOC
         wsBJ42QjWE8FJJ5UnJ71FWc6A/XK9BsLfircCLI/+pCAXbvYVNU5lUI69NyPT4j78rLB
         LOeeiFDdZSfh4atFeQq0bGjMps62f8uhkX72Tw25zw8fzA+oAxiRWf7ttb3TzEjvLpXI
         fsvu3UOMDNme9QrqrIMdnsvaixyXYeb6cTDegMYoNoBtGG0IMNNKd+pwXdUdd0Q1ErWK
         sIOp0yAuBNN5nI8iN9jg1ASM5alUSw4eiZzwqeZAokHlEMtbMHj0tohQB/fIlRiEai7C
         3QEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=essb+M7MBX6ewStiuPfKFcq9jY4sJK859mgBJPY6yIA=;
        b=GrlFWnqAAWz909no1QnMJqpRVTjY3f+2sYC6CTlTp2iQSnbRTSTFR89cIJyOi2kmcq
         aUUHxJAuG5aFak2GeakXTVIZQMaUbOzZAyxz13LKcEQy9e9/2mlytcZpsnp/WRWRoPMu
         q4FW+1/v+kq0qAMITi4YzAZkxSE0+5d+YBULgOQ+H7GNOa+1ojSQHbK4cH6+8zFkG6jN
         vHqRaknFnIeFubTTYaZljcf8k1ErYXOqO4/TO6EfqjMQHxaZ5ZFdqCqRhM4dEXG6B0l0
         xj0mmzCeBQfZRfheoCSvUi0IAtIC5KZPo34SL5O578/i9M9PDqUAJA5lYST+ZwaFBMbf
         JsXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=uf+z6EATMl7mWrysww67KMWhLzYHaiYwbZA1MVaR0QIKCaVSoxcTRpbGKGBpRTZVxG
         96t27myzgvo8luwWRLKqdFOTz/htd3vsvpM8o3fkv+pDEeMfZWgIGSWWSDVq/ASviss4
         Me/4dgwiwnUCIeqVTXvxmLb13YXZRYSvrYdDqn1oXYjLw29Jdd0kK5R2V4W6pIxik38D
         QcTsTtLV2wgjUb2s624y18MAtcZKo8i1OJR4Zejju5UccQMhGmLGP7Qlk8Smga5GqeIB
         OObHnpMlrRW6bqhC7FnnpAuVUygrRHSvY6Hgm0Vm2PHGaevSYaSQWaG0BWylcyFuLV04
         NKgw==
X-Forwarded-Encrypted: i=1; AL+hErEj8jdTdR6ohproO6HVx8npC/c0FPSbOoIgHj+Ju6vFVkQz0U8McfcLiD4BbbKOjk+8n0JhP/pXJx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPIN+j/SF+rv1cYnifXZwR7/Eu0fCs40dUHcNPaM7yQpRQNwWn
	c2vKTTcZeoj4XD2+T9z8D5gTvxsK7UOYNVDa09LOVHJrTCeWEpw5cT7jhgrfSYO6g7urA72iZ6V
	fTvTqtSFLZnO4l077pSymGvajK6iAf2A=
X-Gm-Gg: AZFdTZf7DrGAP4NW2+8IkSSPryQC6RAbagiUJqooBopeiwoHjRUgBM5sCtnNvvmXxzq
	/pZA9HVzlfcAB8tYE9ygGyucZuHulI570uIvFn3K5xpq2Q6jEMM6twQQllj3rU18xJtjcjUmraV
	v4T+dYMEO8KZo1dXRl5COCdTA/TI80GTpruiFjznDHxU7U/CGW9XgZ/Sw15uVsRnk/+5HltykVi
	sTBt7HIaMsmqJWo0tBmzvJrk+rkVXTWf9E0kaEz2moyqjN4zykGOsMyqHC/mhqJzO0TOcBIZk4j
	A7PZjrXxyO9o42L6+4u4kAz3kBwbL7NezDMp9vtZPnbQV2RJUGMxO7vLNBHV7WIRwdjHqAuaep7
	/ZXyvX+sv69wvLGwjOrrjJAus+n7YI4DVZJg2yMFZ1fq27sFUNH8rLPG0nxLieguJsCSxTa1BQb
	6jitQRzybyGCSFylk7x8bcK5JGitomKu6sBtHy8fI=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
