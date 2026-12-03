Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275259;
	b=gKDxl7Tqhk8zkePguX40QLzWezE0hLg3BZr/MWJ0xB/GLaV9Y5uxXaUMzxKmNB0KBSTv
	 A+qxNKBQq8TO104qrTFgvPXXO6REx5zI55HdSnnlMlsf3waBxngVL3SGmMXBNMvBRVqIV
	 CCMFNfBKtcvwriZwKYnNFpTXM8caTruQHq1/AQZvlk0aeGn4t1cgdYD4w9TAojSQs2Jhi
	 a/YyuUn7BhMJK6xdmnPnFEWr0204nwmhxZKbSAqw02uYm+HdieLu6dUkcSJ5XPV/QHD6I
	 qNLCgYTxT21gLFJiSLOIyl1O9FWMq4516I72JZ60QISmf4HJff/pq3XG2XXekhjjrCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275259;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mPQhbVG30LkDrQHdmFVp1r9/utidflVf9a9nO0lUmeo=;
	b=SUbQQicp7a6kV4jVbELm9QSpfzypdkf73zu12lad48DXGkHMf8MinXTcFwCJojATM7oL
	 urupqGaoD8lf/Afo1X6KC3OKSbZagxBuEYmkuSSzxVtOYApxtw646Rs00upXtjm3CKvVu
	 Wa8veWBn9tqPw7QMaO6P2Hkwk4cK6bC7pkOYojP9pda6HAX6sRLORAxyA7J0q2cTPtANA
	 4Fe7NV7pjdqB1/NAl5dHXHa2I/0GlPZlb7k29Xf6WYST/S2BzJ+7kFq+S/2QXi851SJNv
	 thLeI718atBpQQ0AfoWUViLD29L/xcpW/e1yvikjV31uKO/3TIZDHlW8BOCDXuOkAEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SU8pVwLy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277AB606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 05:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SU8pVwLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBCA11F000C1
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 05:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275259;
	bh=mPQhbVG30LkDrQHdmFVp1r9/utidflVf9a9nO0lUmeo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SU8pVwLy/fZk717Ay7NkbjobWYnnAXvX8WSTRrsGPEeJRroGv6I9SgMCL/f75v0o8
	 MCzM7wVoBAT5kD77NzgaD3Kxpyvh36klPkpMGWCGVBiG4TkLXhWY77XYcKFO1/kN0r
	 VJB+9HTOix2XTafPRP+mWbrMB5FFlGXS+8CPD9jYl3bbUiRyAf5b37LqAmVUvXxqfK
	 PpTggcA1UmnaeXE2iBn+78uP/b5NgMoav3kZe5/UMMns2/thJ2fUeXE3d/aGzGhsz+
	 4KKdc3Alp3AljC+3d2vWrnqkoyj3pefWhFEsTwbRpLy1NG+RjtZBxvzOYaeaXJELn4
	 I2OVCk5MO+bTQ==
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921cf98f9e4so3992946d6.3
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 21:20:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMXumbpCfJdQrcTt2s85y6D01GjgumkyGvywO9KFW06mWuyBkwI7vuMW//fNKRbMMx+3rJwUmqlSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RZc8ruXU8tUPtQr5WdtR9fVkbzYwUmUj1RAd7NH3BTH2FKz7B
	Ps1jNFFcI6IPwKetIetHU3RBWkBEFYE4mQK81ZfEr2ydaWkMgDXadc9ocbHpxbkZBEQibI9Ng8t
	JpUrJzYSBsWk/1/SyplvWr9PKevbd4HI=
X-Received: by 2002:a05:6214:230e:b0:921:d630:9b7f with SMTP id
 6a1803df08f44-921d6309e39mr12439916d6.2.1796275258351; Wed, 02 Dec 2026
 21:20:58 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203040003.16978-1-hanchuanhua802@gmail.com>
In-Reply-To: <20261203040003.16978-1-hanchuanhua802@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 13:20:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w3rk_xvyESGHcuzLHF0LCZk3A-YDWF_1jGdeYL4hdgLQ@mail.gmail.com>
X-Gm-Features: Aa3M54opBB6dCDqRB9_HG9de3tI8BsoUANOCV6_jmxmsiZVCsOLVnSaoxILPaQo
Message-ID: <CAGsJ_4w3rk_xvyESGHcuzLHF0LCZk3A-YDWF_1jGdeYL4hdgLQ@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Randy Dunlap <rdunlap@infradead.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Shuah Khan <skhan@linuxfoundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:00=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> documented as can_swap, but lru_gen_seq_write() parses it as a
> swappiness value, the same as for the eviction command.
> Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> anonymous memory only") added "max" to this field, but documented it
> only for eviction.
>
> For aging, the value decides which VMAs the page table walk scans: 0
> skips anon and shmem VMAs, "max" skips file VMAs other than shmem, and
> any value in [1, 200] scans both. Document the field as swappiness.
>
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> ---
> v1 -> v2:
>  - Reword the subject to make it clear this is a doc fix (Barry)
>  - Say "VMAs" instead of "pages" and mention shmem VMAs (Barry)
>  - Fix the From/Signed-off-by mismatch (Barry)
>  - Drop the test notes (Barry)
> v1: https://lore.kernel.org/linux-mm/20261202121419.4026587-1-hanchuanhua=
@xiaomi.com/

Thanks,

Reviewed-by: Barry Song <baohua@kernel.org>
