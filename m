Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797962604;
	b=AxChvbNnDXulIoALpXquBuY6von+6nO1+1AvrKfvjrZGW2cDMQHTb1MiyBLPnnQ3Xq7F
	 IQE3ilHA8PBs3BOfoxeSDRgY7ss1khgtsNiH8otV3WQFoyv/KxtYcS/f4+JCUUrRpf1na
	 ZlfvaHkrqR7bCudg/oVjPcjHFiUbiJllGvnyQNlsI6PogV2m6e7SVrLHZmEownawY6XsM
	 pwfmvbm/G702ZwX4VgoKlLTE2V9YTS6AR7wn6wtjwUsPlMlBYh1C5ZXGHwj7FRI26iAW8
	 tvUotrav3sRoa4Zc95VfpVazN+VzextamIUL2+Mt13cnHqLUvbLKSteOseh4sA86ddA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
	b=WeUsvv0J8HTeU8fwF1MBtGrKABfkVy6I8RrspGqcC+lj9325cXcuaEt0DwZ4gYRwAVnf
	 8g0fddmolp4MQhovC0KY2DOQRfPQ5ENYp7VaK7tL3jEBk4581bl5n+BDqEPwbG5aAUsZb
	 fphQuL0AhZo5F+lyiNdDcBs/69X+kAo16lUAJszvhC6etnW7AzhmzHdGqESJYnRIXcizy
	 tyBhfyP6AmOXsxZC7TK9YzqdGotjSZPFfa+Viq/H9gQzPiaLKIUbPCNSl/4zXEwZZ08t5
	 SBTVXNLFtzL+tWRY3tafDrksxrJCbY97/v7dpyVuy4HFdx59eH9Majvh811krUVajbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B90W7K4L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04989606A682
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 18:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04989606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B90W7K4L
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56076953dc9so439981cf.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 10:03:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797962603; cv=none;
        d=google.com; s=arc-20260327;
        b=AjH9OQcczsWaBWviUOI3F3Kabv9syZ8YWgj5d40DXj/rDrrm7vOPqZOk02w0dDdeJ4
         gr1F4BRHo/4JrJdSiJkZ5Ui7IJCbeH3/3EeeW2DdIXzQYnxy8temuOEvFYJqEDvvriKH
         qSI5coo9Ti8vlDz+OwtDiEh6Df0jdKjlqf14rlKH3EvyTi/0O2hy0YFi21YVx1LyarH/
         tjHVNrvGfACGPgt4EabfpLDq3PQHofwnc9eKDn7b+lI9XJ93gV1QDBDMu0brDXnsoCVp
         oIilqTWnkAuUOU+fKPfC4wD9zYSn0CrSm+rAHhnp6wcZSdtXZNAy7HJdtsewH2WHF/1m
         wO8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        fh=2ZnzRHSZyGzDUxrS57e/bVHfLZjpcmMkUcQlxaABeuk=;
        b=NmtDYzUzVzOANrEa4D5RF8qQYOiAnrv94/cKTk9as07Ryw3X9GNr8GiLwi4D+zLAHn
         BgctbVF5y/6xV/mqNLiOhHnvgIMkEn0HcEfi+bQCDJUW2Qe+QoBUJ9rk1s/FkJyxsNN5
         rVgpc2DVXleLwC/fw2cZHungxDsiGuoyAMJn7OUjvhurWC7Vhp7Q3fs7vCgv8vin1hpe
         HHFoFGopf0RBiD+wwqBbZf4sEwsBmJGlpavOklE4aO+yvJMgeFrZD4XBDk5+RsIYMX7m
         gF70Me6RXFEGCgcRjHI/oUACs1TjGnSGH/Q4yA+uBtIodvtJxgeNsWMDkz3UKLJGIrqN
         2L7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797962603; x=1798567403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        b=B90W7K4LVWNlDwlyM0kkS0fUJH2wY0yVJE2KObp7OIhTa0y590BzL44RS9bQcdi6no
         n3gmcITYY9iXW1npGQXXwKjLgwcGcVmcsIWZRLEsM2YFrY+jjhPiZL7yEys1+ONq9nGi
         sBhvy8AE0MygQyecJbdoCnTegR7xMgnous81oB69lol3LBZUtjNp1OKiYYTXjr1VR/uM
         OjBrUmMCMNTpdwEwxLGtNLhC68g5uKh8rpx1tRxYw5zOgOyu+9Zc0XlbtiK95f89Z4Dk
         P7mrdHCxVpxnKwEl/BoQp4PT0Pcd1un/ze+Rv4Bs2N2UoulaPCRA49pP0W3+N46V/GDH
         SNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962603; x=1798567403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        b=Y7HSFdUm6DFwI1x4Y+wgm2cX8TefTM2xZ/w2XHoliRPynGlfzF0KHOTgiOCw6AE/UX
         za/ood+qeWKDrW4fvbI2dEPwaThytgggJLwMumFKGBYDkXpS699jB1guh2YAxDj2wrUX
         CAudmZ3Qyr7p/f5lXomSe9vjDpD1ZdB5Im+p9fpLDuFTWLUPLGbRmkqj1KIzm9OYaz3U
         FkXgtzL+ZykYkn32F+GQfifHMuRrByPabhEfg/Ey/cpEyyHTxxpIYTT3+HLOHbi27poP
         862Y0eF0MwjVJZP6FolR31wLwnFzyONGdD0hv2B4gkP2GvCWh8CnkcdEkDD4/NvTZjeY
         9lhg==
X-Forwarded-Encrypted: i=1; AL+hErHM9xE/j7FjCjR2gsE7OVRH4fjPhekjaQyW6C9dOCt2Qg1YdaWw0pqKgT+lvTatrbCYsZoUwBhkgIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXYwAU/vf+BhX0ODO+P6OKz1z1p2LIAMvTf0ffwzLYVri3kCxM
	LKFUoFEweNt6EQ7XEq3GFdPs9CPgL5r+NajkAIU5RDJdbMrEl3c75kwe3L3uF09f2VJC9DHSRyP
	t27QysjOV+0YHhqN5+n+UWpA9NswWK9qO5tN2u580
X-Gm-Gg: AZFdTZcArVn7dtQdM+jGw6bou6BxxSWOhEG2qx9Vh1FKI0QzSmpHJSa2GjzNzgxBeFz
	i4wPMgGTmSRTMByqVMmETuk5i704181fyCduEOolhbVCqEG2Xi0AZqqJt1uCFbZBAHVwdn10XSp
	5zj35g4TrrtkHBhp9jHRMXenvXWbeCl2AWJG3Xr/KSNbuW4QOvDOwKFONzLKvoOQqQ9xfFVw3IS
	azHJIM5cI5NIQkLfbBJ4HOt6Nj306P/GPoOERcfwgNJ7hPgD79P+coiovfLKpIo2FkEwdi64gJl
	A2wFlYXC/NTJddUZOr4hR4kXn33qqdeD4NcmnN5Tlae0pnZDm5NRdA6Mt26SQSYFuAzAyyROOVY
	mXfGowwKwwber4LuJqlk9ixUHuArWlgD06o/OTEr4J9UAWTlC3yWYrYkwYCTtEe9pP4xUAK+Soa
	wPvEf4Aepg5B9sCHJIBL3uqnOL4lcmmQfOBdYxiJitV040KwFv1Td6po2+PuRU4s9mM4IPSQ==
X-Received: by 2002:a05:622a:401a:b0:560:6ea9:5ea3 with SMTP id
 d75a77b69052e-5608e523a15mr9584631cf.23.1797962602334; Tue, 22 Dec 2026
 10:03:22 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 10:03:11 -0800
X-Gm-Features: Aa3M54qaCPlQUpVGMurPSBd2CrmGb7dE9PcpswVvEcve9mC2K_GGF7e0xED7B9Y
Message-ID: <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Chuanhua Han <hanchuanhua802@gmail.com>, 
	Barry Song <baohua@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > Series layout> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > >       VMA and the walk, so that the new walk can call it directly.
> > >
> > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > >
> > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > >       dropping and retaking it for each VMA in the table.
> > >
> >
> > There is a lot of hand-crafted VMA lookup+walking code in there that ma=
kes me a
> > bit uneasy.
> >
> > Does it really make sense that vmscan.c implements all that itself?
> >
> > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> >
> > From a quick glimpse this is open-coding too much in vmscan.c
> >
> > VMA (lock) maintainers, please have a look if/how it should be done cle=
anly.
> >
> >
> > Last but not least, it was raised in the past that we don't want to mak=
e MGLRU
> > ever more special. What's the plan here?
>
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locall=
y
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.
>
> Once mentioned this somewhere but not every one reads every lore
> discussion...
>
> https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52Zbf=
Z-ffEQ@mail.gmail.com/
>
> But I think it better be done after the recent cross memcg promotion
> from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> with them, and the implementation may have to change a bit after that
> two series.
>
> Also add Barry, Baoquan here, how do you think?

Sorry for the delay. I went over the patchset and I'm also not happy
with the amount of custom code used to walk the VMAs under VMA locks.
We do such walks in other places with the difference that they fall
back to mmap_lock while in here we just trylock. Have you tried making
the fallback versus trylock behavior an attribute of the walk and
reusing the same mechanism?

Another detail that seems very fragile in this series is walking the
VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
this way anywhere else and I think that conceptually doing this is
wrong. You explain why it is safe today with regards to exit_mmap()
path but this sounds like a side-effect of the current implementation
and could easily break.

While looking at the series I also realized that trylock_next_vma()
should have an end parameter so that we don't lock a VMA past our
search range and then realize that we overshot only after the fact.
I'll incorporate that in the next version.
Thanks,
Suren.
