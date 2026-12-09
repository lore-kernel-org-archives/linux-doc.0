Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810519;
	b=lu5pRE7gAmdHM6rd+OkwkXahQ+cuBAk1X+4igiGS4Qb/T1Cl/f/oXWD8NhVz+NFWOZQ9
	 lSuiHAeec8kdaaiOPKeJypurhOvdPHeCER8K/e/2TJMHIxrilLCuEZ8ufQ6kexGp0Lps2
	 dW/9HNX2PqbEKtZiB2zwV2mtreWAS/+mq7JT8s09mT2SM7bAuiUYvIcvIHa9FOXL9k9WB
	 cxN2OA3sA65MkHGsMqIfYmXO2HiLFxPLbcmMl81fdt1OEmlLno+qMTdZfshsnLveGQtKB
	 uKeFD1ct8/YR+nolpHVVVijy5LkGvPEF46vyGaXnYFqkWKP8xLN6rDoqfMKz+mLR7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810519;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vHHgVo46Mpl6yFMpYiAv/MHOz1ElvhTo+poiDK6LaeU=;
	b=U3QlLgenM1Wa/812Wmi/cJsOf1qpKZqMLu+PaM5KJw18jv2tbHleqyXFVudFVfe9U4kI
	 wzQu1ffBLdC9LYZVgxiN/LYU+ut9Kl4tKmpFXywvqfUyobkDGB0urPtanem+uQohemAUN
	 h3djveDmLVlSTRqq6IVaktk/dC4sMiZVmJyCX0fRl1LN1tQtSHpLIY5KpHMQlvbBxX2SU
	 DbX24eTO1OxGJVG7+FIBhMPc1hKh1wwCE7RuAxbz0lBuNZ9PuolJ+OVXNEJD5JbhqKKlG
	 8YgrYUzaSOgSLiIn3nSIBLj7bsY463MYHP9wG+l2/cyR4eyLhrAjIcPc9gp976l+dig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtV69Ka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB25E606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 10:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtV69Ka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D3C1F00A1C
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 10:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810519;
	bh=vHHgVo46Mpl6yFMpYiAv/MHOz1ElvhTo+poiDK6LaeU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BXtV69Ka5mBhMe6h0BaNpIb3vmWZTUjRGZQa8WYiHjxnEaNO+XBtqONX7cayNUJ9k
	 yOP8UM6+FeFjAG0UDbMmvZrZEcNtHJViuQfs756Ai9nO2GnYuN1MgxMbsNiH4uZwrJ
	 7fYdlFa1uREijdtybeHhQTRaXpi/wt3A/TfpcXKnEDJdIcFPOYdLvRQeTfplhjGk6y
	 0xODTGNyPjIYkP2JXCHjtrH1bIPWM+4rDE4RjR5KzFYkcmHKJQANvLlCGwxjbsMONr
	 UOPiC0hC5ICDle89lcCJurg7jyNFO5WJDm1VvTZvPqn3pOisKf1EvH1TNKMtL7qSp5
	 VZ/aE+J8dVJFQ==
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921cf98f9e4so4123246d6.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 02:01:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdOhOA5HOUM0r2JbFea7uEYVrFmBy6DbFy4e8JXGWL2vfIQbpGQ0uLTRatsWdUXas2csDh+nXVZac=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9XofbcpFcI9vSPJBCnHYwnBDIZvLGI3z7rkhNiY+1PkehtaHj
	tjWQGXoORxgWJcipwRY9xrIL0efEAAoKXj5SfQpPGEDI3ge5l5VQCWnHi33BW4si219nBIEGkOr
	CvfmUGY3ONRZzHRcfJjRkoiDrkvHakcY=
X-Received: by 2002:a05:6214:1c0c:b0:91e:8a0b:c2ca with SMTP id
 6a1803df08f44-923c3726d86mr26419016d6.58.1796810518752; Wed, 09 Dec 2026
 02:01:58 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
In-Reply-To: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 18:01:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
X-Gm-Features: Aa3M54rYNPUiNSRqQjKci4ZrfwJkgoI6pvOJdtdygoar9xqN4ujxI3boMIt4XDA
Message-ID: <CAGsJ_4zUR6aeaECfZ0uUfcU5Df=7Z+S6ttE=7B5yPsxeWQ8Umw@mail.gmail.com>
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:43=E2=80=AFPM Baolin Wang
<baolin.wang@linux.alibaba.com> wrote:
>
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line. Instead, they can only be configured through
> the top-level 'shmem_enabled' interface now.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation to make this clear.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linu=
x.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.

Yes, I vividly recall your original patch:

https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.178970=
1677.git.baolin.wang@linux.alibaba.com/

Glad to see it come back to life after nearly three months. :-)

Reviewed-by: Barry Song <baohua@kernel.org>

>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.al=
ibaba.com/
