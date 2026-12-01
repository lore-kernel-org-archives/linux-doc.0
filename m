Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796166200;
	b=5Njp9y+uP9mAeQBrswf58zpMYCimoV77SPi1QlmEWtdaxgEOqBpDfYq3MduorRMy2x2H
	 Ntg6v0WH5f+H2jrWxMGTarGL/TKTB8gCNu6LN9Wz7WEMUTZ4IHkOYLHISChJcANj0kADJ
	 uOoqExNx05/iJlZCJXGPj9IrWg709UduP0NqlFCgonu4kUyWkTGLPVbVO/RiCsd8L7gmv
	 J+FDw0HsXIS4nhOfMHqbT/5CGxSUlRXzieBeU49+uiuibAiVNoeyhYhM1Webr5so/NUHO
	 beC6pWYUHC7Ebp5iXrDBK6KkKQVRWiaJeBlcDec70ktshWGTMEeOFFMYYf0LDk2jQ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
	b=EGqNLYAQnK7D7DfxBRj/z5Lmmfyui8iLEKf6lSX3j48U4hRfDxft0oqogqckKJw20edj
	 ojOVEh6UP6ZFxAb1sLUQcSJ/HX5kubB7HS/csVm4cqPoJM5gq86FOQqk+bF0wqwm+07Vq
	 LkoTgLCXNO+31UNimRfNAEPag+mCw81zzGr4Vve6ijDH7f+EDRMvVFfkeF1H9WG5BXxMh
	 iKpjcs5DwmaC+43nvjmFmfT/Nvc2fVabdVH9jvNO55OouYpzAsrG5eeaTaCqvkMh1ljVe
	 0qz3lAbsp73dZ3XwyWmIpl/BRJ/2NguCL7wwPMgYLD7+YykgyAiGxTk61VyuCT3CMMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsUKdn5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB76606A32A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 23:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB76606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsUKdn5c
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-54492d8a988so49021cf.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 15:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796166199; cv=none;
        d=google.com; s=arc-20260327;
        b=aLS5ZSHOVcllKJb8wuOEc/0NIs48yQT2xGPsaTQ+goMvlxUFHSzpFkpz4x93rIFTaF
         owzUs+DlK20rwY2hWrrTYNSLkFTXPyr2UAmZycntfFf3xfxEHouOAeXXkR0rm7mtArBc
         NJQs9QUyjXbMvz1pN0DJiFn5lkaHDm/C9T11kXAN/lLwt+WHkbT7E72nlDZ1ULuTmAC8
         Z9VsMueXUvuq/HPKrkcGTB26d8S9+bOWrTKJuHoaIkOdmJu1pkjzSWOXYj1MJGVLvMhH
         qNXJSWUtoOCHwChqXECZpr3bzqOrvkN76ES/ScCykncuZAWnW0eZ2GFe1jvperivI2dl
         e7Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        fh=QBp1uXxxnibBJFnR3OeB+NVsOfKcmncEO3O73Cb6A1Y=;
        b=ZmPrANRYIb11ChTmZvZjGiqhwMZwqnTStuN5g98XJ8asaDO3LRAzAvPYEZE+m8Y4rv
         OMfHmIq/oHZewzqxLc4xF8QIZ7bqtyT58U5D4T/cASDqiW/iy6TuNbhUMvGmTU1J+0bX
         Y1hbP0H86zSmFn7zxHDJ7vxD/EpQ2p6/IyM3IOs9qwrweqOCKNn0mTSWXQ7yuLUhuBE2
         HMK7eXv7YD7/wNpMgmaczJT1Jgt7LniocY4xSnKCFd5JnsjAQVnFWDGkF/iRg2dTkWgZ
         JcB8qUb/2N1u79LW4S9IpUhbdaN2QsuuJJ2LORmsQHBh/cNJcfxbAoU1ejGoYtj4kjEM
         q5bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796166199; x=1796770999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=MsUKdn5c9hFsso9BafBw0NNpt+yfofuqEnha2Cz4aui5rS8pouaTCIIlc4vFIakXe+
         g+ouCp0/R1Lk+JGg9PGy1jQ+FEeDpXp62IUcNTawhCIbWt6qBjm4m8Ym8Nu//pROC8uw
         jr+453048eMtKCJQzawNy+ltG090WL3yMUFBx0plSPwqEqjLwVlVyffBGyyAQeBRmhAY
         GNDu/PnoZKfyCdi1/pcG9u+bIXtvw1g8e4V4Qj8SOaJxKNgQ19qhch9Zq2mbYps/8sP6
         QZJkut1dJAQB+RWONuWGPEr2ZwjO9YTSzk7zgkI3zj0dOSaaqZJpFXeCiWJe3gEdS77C
         muPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166199; x=1796770999;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZd+CKwmLAziJu8+jsc8u4JQxno/K9aPdJOD6QwZz5M=;
        b=NE5xjmY3GQLhP/ix7Us92KG3uieDS5u4TJdhqzBvmWMY1+vhCKzjh+29DF5hboNx9t
         9u4URdabvZ3kJCrNG8A0tX+C0nQ5deR8yypnWcXSIES73tExX0ffz1mPoSgi0NvHCjF0
         jY5Nt3GM1K1tLEZzYo57ykJ0uN04OtP2vDHx1/+LvhjN8gDFgc4kWeZV7+0JClB1qo01
         kwbTijXt3i/ydhS7qKBX1ib9Qv81OZlhp3GX0h2Rb0pylFLc+u+zjKkwKFuUN3y8wInU
         IV2mz9KO+UWj95mrXjAYEqRcy9xDSwzkr5P51h+sHXb9a4q+9D/ojeVVUeqhQZSg9Bu8
         +yYw==
X-Forwarded-Encrypted: i=1; AL+hErFuf2cvZ7CbbVuF012yDjmwCIOukjH5pLt86PK3ACa4uJHRxryxnAVqPU/htN+klpYWJVSACBJLlG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C6K0Yfde7nAD7LpZLBqFz/KAGObFfrRbF3fmwgTafOoulyu6D
	81XHXtRicNGVv3WMsEkgjYvJFIxggdvLlnxIsxUju/R1k89ZGhApb6TOKMT2kfDClfYY9SMe3oJ
	Q0dmSqLzoKreZ4E9pFacMjKMzHisqo3YJ2ewq294I
X-Gm-Gg: AZFdTZe1Ofv8pVSRz5zW15gK0dnIq8mmQO96SKbUVq+6P6xQHnMUsT8QtLsz0EggjEW
	M2NMtOZkfVu191z6GVjV0cRs8YFfiK7LoSNl3xMMvplbLHFyY6odnAg+Lo4QL4d75ioxpcB1CN5
	tGk3NraUeabQXirXWRLz0HD5AJil/G5k/XR4jg/t0WdoNgON5zmkNLuE6h5qjU1w0WmqlyGxWFG
	Bdt+ttQ12VXM2l9yACc3oQoYCQenZZ12mL4AdQOKUFyzAjKljMgFrGdMxvBeS4pq0g8YjMvXwuW
	BPuKHOz/1I7FToi9ukOAEOxCOihbVXU/+cXB6MZNz2om1N/6cT7JIgwfVNHToHQPmcEv56ODAEL
	nz6l9q7yQ1vwraRJ6jRd8zltXTEStefsFfJoEPNc0/ZaSvMD0rubgqK1G4tMYm7LZF4xp5/Ke
X-Received: by 2002:a05:622a:4089:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e1af10c29mr107601cf.12.1796166197939; Tue, 01 Dec 2026
 15:03:17 -0800 (PST)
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
 <CAJuCfpFr5_9XSwjbNdovgpPqBgE9C1tcvE38ayZv7iQQHywnYQ@mail.gmail.com>
 <b1ccbb99-b796-45fd-8d42-af4a3e0d4788@kernel.org> <CAJuCfpGiQ3ujrcVRRSkHm9rcbWzSWj7bLXrjZ60a0srFJRu5=g@mail.gmail.com>
 <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
In-Reply-To: <46cdc685-9176-45d7-ab83-ac33cf35b5d5@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 15:03:06 -0800
X-Gm-Features: Aa3M54paDkMx8rEq-F90lYfvb4BZkhsdjhTf1H67zqb3CF6D5ftnkNNbYgPh8JQ
Message-ID: <CAJuCfpFz9MjKQc_Ogf3gZF6NUYGvbvJBQiG_3oqZVDMztoNnMw@mail.gmail.com>
Subject: Re: [PATCH 19/21] mm/hugetlb: use the VMA lock to stabilize flags for
 PMD sharing
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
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

On Tue, Dec 1, 2026 at 1:03=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 12/1/26 22:01, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 12:24=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >>
> >> Hi,
> >>
> >> thanks for the review!
> >>
> >>>
> >>> Right, it does not block on contention, it is designed to be used in =
a
> >>> fastpath with a fallback that would block.
> >>
> >> Right ... which is similar to what the hugetlb scenario wants. trylock=
, if it
> >> fails give up.
> >>
> >> Just like giving up when trylocking the mmap lock fails.
> >>
> >>>
> >>>
> >>> Completely agree.
> >>> This patch does not introduce a new trylock functionality. It just
> >>> exposes an internal function, namely vma_start_read() to the outside
> >>> world.
> >>
> >> I disagree. It exposes a reasonable function for a reasonable use case=
: try
> >> grabbing the VMA lock while it is guaranteed to not go away (munmap et=
c
> >> impossible). Just like trylocking the mmap lock.
> >
> > Ok, you have a point. However, the way it's implemented here isn't
> > what I would call robust.
> >
> >>
> >> BUT I agree that making this available to other users that might just =
abuse it
> >> is not good, and the use case is likely not important enough to optimi=
ze for
> >> this at this point.
> >>
> >> I'm sure we'll hear about this again if it affects real workloads and =
I'll let
> >> all of you figure out a better solution then :P
> >
> > Perhaps knowing how the VMA is guaranteed to remain alive in a
> > specific case would reveal a better API.
>
> It's hard here: we hold the i_mmap lock, which guarantees for hugetlb PMD
> sharing that the VMA can't go away.
>
> That's very very special :(

Indeed, that's quite an unusual way of stabilizing a VMA...

Sounds like this is an outlier and not really a performance-critical
case (I might be wrong, so feel free to correct me). If we get more
compelling cases, a dedicated API sounds reasonable. Ideally it would
include assertions for the proper locks that stabilize the VMA.

>
> --
> Cheers,
>
> David
