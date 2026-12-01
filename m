Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145429;
	b=cp+f5yBcEO1V9/s+Q9Qig/7L9yPy5W+V7CbZJyBXsqdEQAQ+Op80GzCBVUZix+3dd8t/
	 aEYXUoPCHaj+xPiVEFXEHGnPCiALR0WSHFgbBV8Jts19yRcGyGv8uLDXckk1/lsXQiqq7
	 7eU5Uq13JJzXQfIyv9MJZLxUphBa8vjI7/HuDgRX33KR3vk88XOOvixT6Fc07l0pp0F6W
	 La7BOJdPrxWufCd3S4Qtt5QG8SV1oOcaV3cjFmZB+iEGHDy+jpDMT4VQ+/qasXwzdSPOY
	 cLuFX+XlCxheEX1R7fkE1PHreU7zmAdsAd6/IOC+oYrXgPT2946Uo0whedmM8EHpXyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
	b=JvR7SFwz/xjdcqPIamsHvcfpEKs0tHyj7QnDq4T4LZBkMScDcQO3MDrpJFXb1NZlXSY2
	 1lVD4dnrJ7RgvxXHf6fWFX/aP1Bj9xFcRoBQChKvnIDyY8dat/Lv/lh5TgXoJKIDK84y3
	 r50jpdgjJRcuRLiYd8Yd2zkBD+RmhLUbMV6lU12Cn7xPMxI6h2dv/OF7QiJrRZF5rTqI+
	 5UIe193g/yHvtjKSQUUrqRjUlNZxYdnZk705r5c4PamHjaTYP5Lgp0BOrXDmha7C5NzE3
	 KWZCl+TSIg0MMmaSlFXky5+FNSGwenQ7AlgE1iP84bR8GP2819l0qllmkY4vpM8CAog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPIjXFwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56AD606A325
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPIjXFwS
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55be673e029so2825711cf.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 09:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145428; cv=none;
        d=google.com; s=arc-20260327;
        b=Znna4yK/m6/E7XxbUbOPbKVepImNXQDSPAvo6zjQUtVi3OT5pAd2nV+C0M1tq3QiDi
         2FBCUzTri3Q8cwJts5a5PK/ICQ5ieWQ9D9qPGYD6WNTenqIY2jC6qFxCBfJk5540tCHs
         JeL3tpuVDR2583yh68dhmHiDhvY+BXEcxSJ0ak22qsk+BhiJMEm/Ag1bhR8g7jWX4wvk
         WXo/y9LU+HXt/FLVSfaYLP47QOnzfVo1YhZ9j1wlt7j6FE08OrYjhZzChr0rsL6/beUI
         rJi7MkmznqL281cn88MUup7FWrGowd5fgUWnDIXZJJzrCAzMXMyKs1cON3t6Ee+YY4nc
         EcDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        fh=/0uhbzuUOdk0c4SaNhfNFb6+dG8TduXCTOZwXrejNCM=;
        b=MLJIGt/87CKNQ0PmOCYW/uNGz/48UKBOw/phA59YbnHL5T+RUjgmo9sdJ1kEEKfKDz
         X8WxjTDR0bPcRLjlzLqEXMy0h4jD8mNnDBX5lx4pYLY1Fv3JrDC6WWrsDauTAV+TZxiz
         FG2PiEEoiZy2lXGy7XwuDuugw3wYDMGEVvQZXG5A1IojN5AH/l1GlWIqxOfHqvIOZKJa
         xBD2/Zck1CEMAZ9XRfS+9c+bRMX1kdMaMao9iDbbSF/ODZW31d3H2SP6xYsg56lr3MEd
         C/JZwZ4QTaHddRzYPiCBdK0xa8dFwffpDnSws0xxyhNycFgTKqHFVATPlUrt4XHUCiJ5
         zU7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145428; x=1796750228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=OPIjXFwSJCRVF6J5oypftuBhZR7TDEcUg2ehG53B9zvz/aRg4MTJSpYjZZ9OJID6MW
         pDmauqQmhy9Eo4J50YVlTHb2y2LCzQr9cf9kh2bEf7HF/D5YAaml4TTQixzBSRxfGNPF
         RqlXEBuE+D3tCI7iCdmmrpUZqFgSVcn6VQK9JzlJk1NqaEpxKGYarJ19yUW7/Ahf+bbF
         RRt+/aZiBpXioj1G7S58fl0EofAd1vHhEj4Xau/jSM77fHfxl4EIQEnkE6mhnJVkANEW
         o5ABWnnfMOo6iozqjyGCjzyWqhe0yfjKd5OIeVf27LrYlf7t/vxawtDSWJlUCTLPYDFX
         IDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145428; x=1796750228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d25of67WiqfBoysIVfLhhMfDlhfLxFSHPIbTo1ijQ4Y=;
        b=Apokqv5XJLbt6Hz19aziZN+ArJXUKHuvnr0qRpNERsBTkH1SfzfB3xIxe1qcoA7J7v
         5yZB6ANQhdjO22+Un6RHZGO0KOjRViJBPnHWhE0bBQfL8UfFnDsg+Ei6JW9nq4xIWrM+
         OdUpw/r4BWzJHk7bEeCohISYvu3ZovCkk5H1Qns/7gyx+V9bAmWS55RIf+99uTeuIkhU
         6b9l2I7yxSMW03H7xKOIG5fXmzLju2U6xBVO4PhZBp5rNBHiSCkWYRcjkG68g/5KjhDN
         ZUeorjteaANbypj03mLRFZ0G5gBkzO36zc2gX7+NTb2Xvw5RAQ9aVusQZQLjVhwZF3Fk
         vMOQ==
X-Forwarded-Encrypted: i=1; AL+hErFWUnYD04H0SloH5P134VCXy/2s+gegVKxoVe9OAPDbRCd8DSXODdUPaeBiw+TMNJzlZx4Wb54g8+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a0AUYzYu9jPSDy4y6vtMDgDP/PKJsAFWXfKUwfztgNH/aziKW
	HZAu2TDLlG5G2HUKBMeCrYIoMOzYWq6bxP/I3eq0CTnNA+idB6zEmtn9sCTYfRiIRHJ/psjNrE6
	FOR+nybOtPhY9tSLULy+YNcTnJY4U+mzE9Xh0Yigz
X-Gm-Gg: AZFdTZeAhKBOciz4GPfdVl7APx90+YtKw/TRxbUH0aM0wqEKz/ZmJZV5XVumYDszeG+
	xUv0OI8MxghOd4//ddQLR/QSocW2uZMwFsehczdz6aU3PlESUDPh7IfgN2MWZvGk15bfAXBQThd
	N0f35NNEOVRqqMeJffrAuebtwT8gw3zYJKcZkn8j0W2JS8CIFMlwcvQRV7g4AKz9MCExDtsKU33
	pt0WfhSpx5FrE7HhQ5fk0nFmDz8L0pkBGPNk80lpQej7Q6wqVilHFIdSXOGb+v5gW0vzXfl66P4
	sjUaYRavB2Xxb2bNrAyw/w2fZ0H4V0/QAkQnmAiJXAzDd2RBRPA2s+eP0+TOyoSrfoqlBu1APYk
	X6t0LW5NQeHGJvii1nd6yKOtHRKtRBrRNbywec30dAJ0gJJRmuMRDelX8B4DEhX125RtRyuKuWR
	PfS9D2YV4QILR1CvJmvVwTn5B0wIY=
X-Received: by 2002:a05:622a:5a12:b0:536:6ea4:e6a0 with SMTP id
 d75a77b69052e-55d89047302mr91707591cf.11.1796145426922; Tue, 01 Dec 2026
 09:17:06 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-19-db27fd2f71a8@kernel.org> <aw7zsnRt4sNq3Hqn@gremlin>
In-Reply-To: <aw7zsnRt4sNq3Hqn@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 09:16:55 -0800
X-Gm-Features: Aa3M54q8stYaf1zURRXPIc7b_mjEd3--d91YFfVCQpQZXibta2aCovH9nUGwFmg
Message-ID: <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, 
	Adam Litke <agl@us.ibm.com>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michal Hocko <mhocko@suse.cz>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, 
	"Kirill A. Shutemov" <kirill@shutemov.name>, Sasha Levin <sasha.levin@oracle.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Andrew Morton <akpm@osdl.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:51=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Wed, Nov 25, 2026 at 11:33:17PM +0100, David Hildenbrand (Arm) wrote:
> > huge_pmd_share() currently only shares the page tables of another VMA i=
f
> > it can read-lock the mmap lock of the corresponding mm. That refuses
> > sharing whenever that mm is write-locked or if the mmap lock is
> > contended.
>
> Is this much of a problem really? I'm not sure this change is really wort=
h
> it?
>
> >
> > mprotect() holds the VMA write lock while changing the flags and the
> > page table entries, so let's read-lock only that VMA instead. As we hol=
d
> > i_mmap_rwsem, that VMA remains part of its mm and cannot go away.
>
> Ugh lord :)
>
> >
> > Add vma_trylock_read(), a variant of vma_start_read(), that does not
> > require being called with the RCU read lock held, and will also not dro=
p
> > it itself.
>
> (As discussed off-list)
>
> Hmm you're not adding a variant on vma_start_read(), you're creating a
> completely distinct API for obtaining a VMA read lock, without a fallback=
.
>
> And one that relies upon the caller getting things right re: dependent
> locks.
>
> And given what we've seen in BPF recently, it turns out people already fi=
nd
> ways to open-code things to be broken so I fear what they might do with
> this.
>
> Also note that all VMA read locks are trylocks (yes I know a lot of the A=
PI
> stuff here is a mess :)

Right, it does not block on contention, it is designed to be used in a
fastpath with a fallback that would block.

>
> Right now lock_vma_under_rcu() is the way (TM) to get a VMA lock without =
an
> mmap lock already held. For now I'd like to maintain it as that.

Completely agree.
This patch does not introduce a new trylock functionality. It just
exposes an internal function, namely vma_start_read() to the outside
world.

Sorry but NACK.

>
> So overall can we drop this patch? It doesn't seem critical and hugetlb
> screwing itself over by being built as a series of hacks-on-hacks seems
> like a hugetlb problem :)
>
> This seems like a perf optimisation rather than a bug fix so I think it's
> safe too.
>
> (Also not really all that worried about making PMD page table sharing les=
s
> likely, that is a cursed broken thing in itself :P)
>
> --
> Cheers, Lorenzo
