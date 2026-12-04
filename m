Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381027;
	b=Uc/emIm0il9tz7EF5ffa7MFh/PeYab5AAheg1NwW+5HzR4bsYruEccH9TnOQqRTpzTHz
	 mRpoez8j1Tp6uryK/WHcAxDI12z/uXgGW7YfalqZ7ZBpy3kdsJ4bp3UrIfNCcySujIQI0
	 5V7g0ggVQGGzaUsJi3lm0K70krpZXGkPh6p5geW98KOrKoi8Ss2EAGMxR0N1hSXNtf2PY
	 9YVgS0rh6jT5O4uWJhI3NuUV4E0TOeiQZUaYaP4nyWsxBxKeRggCHJ5x5VdjUKN6f7pSX
	 P62fHittQmEH0u29U4RPOSjwDpgyrwfWb3CLV8ORzJ4pBA9bZzYLK09eoltG0m7GC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381027;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JimP1GpWIFykNDj/iFOmJpWdEtl/+kbFpAXjAmNnxpU=;
	b=S+3JBPPqDlYPNz3KHL+lLqteM6P9rVC9tutZABsYETa7qfGNpHwgM6R8JG3Fi6OuBFka
	 JvjhIdVUZFsp8g7RVn0UeHzYuUezPunYVFpm59avcLBNBnogmbXEIYOTtXjKNR67sJb7H
	 4pOiU+hc9CKHI+vRQLBcBEX1NG2YI/Ip7Hzij/7MRlv1s6/IJOL7+OURfhHhcTxIz68tz
	 guTqLY5S7q7O6kKL/F6bjxduhaX+RyBV2aTJSSqIJegHMI456e9pZcLjoVCUZoGBhU11W
	 kf6Sh93yfqDE5jGD8tTUo0PKnLeC0dGtKOeEiBtiWeNGkMPydPxYgpfgAWM/xIdnsoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VdStY/a6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC76C606A334
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdStY/a6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88C61F0093A
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381026;
	bh=JimP1GpWIFykNDj/iFOmJpWdEtl/+kbFpAXjAmNnxpU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VdStY/a6KQCZJfNZqcuk/A5rDgFINTGb4q8fJfxh68iv+ieFt3lfV0LthJJ2KuUj4
	 2GI/59U8SkZHv7Zac4TUILO94cVFxMN5uLsmyVnLyQlRy9TAAq1uPV7pv3zIU+h6uz
	 vOmiGHNUuYJEoEOP611p6BXT7oiaUvVKVN3JGb4PGpjj624c+YWpslWZEltvDWIC8J
	 hdmAAgiBWcOV7DD4lwicvh6hCvJ/finGZe7hYd2AoTkZ3xd6+tggGWK7lNClYpnuyw
	 sOmGz14bJ+xnXiN1Iwpxo4lS4O0OlJXDx/Bwk5RqWZam6SE44SxPjHeZLX55+MNspo
	 i4rWwingko1gg==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7abed56aso83752085a.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:43:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaLHKWlIZC7OgvtazcgTGM9biQblEKFDqx+yGcwKwoeEE6X+VO54ooGAutAKk7bYodNZAHwbo+JEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/36QM/i6ARv7dO70+eiXs81kVafDQJr+RgFAGtADeizldru747
	wGJf/bJqIrV3IukdKircJkYltZzgdrNR59TvSyv6nhcP84h4mbPkPS/quIdSMoIrzFLCBjIB3YM
	/4DURFpyMuErqiO55hQoOknspyvSqULc=
X-Received: by 2002:a05:620a:1a18:b0:93e:869c:43e2 with SMTP id
 af79cd13be357-94a82dee1d4mr220552285a.50.1796381025974; Fri, 04 Dec 2026
 02:43:45 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com> <20261204103856.71027-1-wangzicheng@honor.com>
In-Reply-To: <20261204103856.71027-1-wangzicheng@honor.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 18:43:33 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
X-Gm-Features: Aa3M54rnZWEhDX-5x_s4jVc6RCFsEA4B5roEtOUhP873RJNlSv0g9FtqQG2Z6gI
Message-ID: <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: Zicheng Wang <wangzicheng@honor.com>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@honor.com>=
 wrote:
>
> Hi Suren, Chuanhua, Lorenzo,
>
> We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> SurfaceFlinger and Launcher) and have a measurement that may be
> relevant to the try_lock_next_vma() direction.
>
> In 3 dogfood user traces we picked for this problem, each with janky
> frames over 500ms, a direct reclaim task doing the aging walk holds
> mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> waiting to be scheduled; the aging walk itself runs for less than 1ms.
> Each trace has thousands of direct reclaim events inside the jank window.
>
> A finer lock narrows who waits, but not how long. The walker runs with
> preemption enabled while holding the lock, so a round can be preempted
> mid-way and the lock is then held for the whole scheduling delay.
>
> Since the aging walk itself is already fast (<1ms), could we simply
> disable preemption during the walk's lock-hold window instead of
> changing the lock? We are testing a ~60-line prototype (no new lock or AP=
I)
> and will send the patch and data separately=E2=80=94mainly wondering whet=
her
> you would prefer bounding that non-preemptible window at PUD or PMD
> granularity.

Hi Zicheng,

Disabling preemption for 1 ms is unlikely to fly upstream, as
that's simply too long. Now imagine 200 threads doing direct
reclaim, each in a different memcg. That could result in a
cumulative preemption-disabled time of 200 ms.

Thanks,
Barry
