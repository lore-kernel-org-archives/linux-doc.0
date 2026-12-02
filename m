Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247410;
	b=24PB8ERWDhWkl3+V5M9VkyY18G9E63A/RGu/3eCcANH1SBea9Ofu7th7zpiTCy0rR5+K
	 4WRV6qny4HsuhCTtNFiXWzIWLINt3Imnmkg9MVsBxltENQ+gOW1n923hg3Y4Qv44Igkzl
	 SghZTiIeSpStfY27nZStOwbXueCl1swX0hSTHWciDT0vEylHNGlvkxHSYVSlsbPZqlptC
	 RWxUEMNaFyQjMePTKHISaFMN9y6YrjTpCxleoEsd8mhXFLGBwdt6UKRXy4QSpTRaOhw3B
	 hyQIqSFXb67UwYcEee7srKittvjSvC1gJCnF4dqAfzKKrBQvrHT/wfuPlHrzkx6mlug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247410;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+QkhLwkG3TN21ZGWwTaKXVbHecnZ/8Ed++wVVf01FNI=;
	b=PJflQiNGTfpNfS2CzQgNKnf46QXTAE0yqu02moZtfSkEuWpgAXhDqvaYdpIqDWNGpCXy
	 TeKr7QzTSOvboVJr9ZNVLCIdMVH5XAEdLm8M562a+0k2U5yH+VTVMC/1XXjTm+EgJ4SPz
	 vso13fGF7JhldRmmHM6ZoBfYck2donoyMqyn+O8urvVOM1fDOs/O95BO0W6R+tGnx9xMY
	 sLesPH5meibPrbRnFs5n8gwuz3aHoQ0NWKe8DuAtv5T9Oop8Pvf2J5tnQuj47p+LXHDy1
	 qZVrSDvs6yAgVYFn6kMPfTlFdgTz7sRWkJZ1ft75OHdFXNeMRd2VkwujrAzPG6qqnxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzb2WnUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8942606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 21:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzb2WnUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59C071F00897
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 21:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247410;
	bh=+QkhLwkG3TN21ZGWwTaKXVbHecnZ/8Ed++wVVf01FNI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fzb2WnUTzbIxQPiEvZchFjGBmY0fbaLsVNFm2omAcMQJpHDhFUcXLt3doF5Xlt5UR
	 AmfDUvzClezaHWOjUDTFzuFphst8dOEUBs/GL/pP6fOim8ONHVpeubslsMVinPnuXj
	 SrpttesvUe90ZWw0niLCaW8JjPfL4N3nDbi0vik1kGLXG47NmEsFhREFXVsjW8/oW8
	 +4MA9NQj2hCh1OFfdw8LGW0dfsWlTHSy6cAH58t0n44BdDnTKiRMzRFhLtNsvezUTk
	 j6MZBGaUyncTFeb6ZadU0Vvu1SYA73qeI+N+c7T0LiuoakNfX1E2tGlAMMLBLqrmTh
	 EhtdbmKb61r8A==
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92157f2e8c1so129416596d6.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 13:36:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXXrYUWGCvgsNDbPPzPDmIvD2nbpzPTXCg3Cyn/Q2mB3QGh+XJi8Q0iHWb5q2oVHJelYeFR06M8Ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JmIJY7Gyrc8X0Xxukrxxh3javj+y69h6IqZCHYdq+l8YF4Qdj
	DBgJkspq2XkJbJFH33/o/ty+i2n3QIW1wBZyvd2o8ysYUcm4UKsviYO/sPXFGcrxvbp7ku7itZd
	6YpjfDPkPq6QrOqh8aohxk1DtZYJlIqU=
X-Received: by 2002:a05:6214:8616:b0:91f:2374:d001 with SMTP id
 6a1803df08f44-92134aef4e6mr799548816d6.25.1796247409773; Wed, 02 Dec 2026
 13:36:49 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
In-Reply-To: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 05:36:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
X-Gm-Features: Aa3M54pd17rwDyYm56_ef5yWyVCYeOg9si6BKkJ8PRdQPItvUS6t_PJOVarOGhc
Message-ID: <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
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

On Wed, Dec 2, 2026 at 8:14=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.c=
om> wrote:
>
> The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> documented as can_swap, but lru_gen_seq_write() parses it as a
> swappiness value, the same as for the eviction command.
> Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> anonymous memory only") added "max" to this field, but documented it
> only for eviction.
>
> For aging, the value decides which pages the page table walk scans: 0
> skips anon pages, "max" skips file pages, and any value in [1, 200]
> scans both. Document the field as swappiness.

The description is correct, but the subject is misleading. You're
fixing the documentation, not documenting swappiness for the aging
command.

Also, please fix your Git configuration so that the From and
Signed-off-by email addresses match.

>
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> ---
> Tested under QEMU x86_64 without swap. A task in a new memcg touched
> 64 MB of anon memory and 64 MB of a mapped ext2 file, leaving the anon
> pages in generation 2 and the file pages in generation 1. After
> "+ memcg_id 0 3 swappiness", lru_gen showed (seq age_in_ms
> nr_anon_pages nr_file_pages):
>
>   swappiness 0, only file pages scanned:
>             1       1013          0          82
>             2       1013      16394           0
>             3       1013          5       16448
>   file pages moved from gen 1 to gen 3, anon pages stayed in gen 2.
>
>   swappiness 1, both scanned (200 gave the same):
>             1       1017          0          82
>             2       1017          1           0
>             3       1017      16398       16448
>   anon pages moved from gen 2 and file pages from gen 1, both to gen 3.
>
>   swappiness max, only anon pages scanned:
>             1       1028          0       16530
>             2       1028          6           0
>             3       1028      16391           0
>   anon pages moved from gen 2 to gen 3, file pages stayed in gen 1.

These words don't seem relevant at all. Please drop them in v2.

>
>  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentatio=
n/admin-guide/mm/multigen_lru.rst
> index 9cb54b4ff5d9..431013f098de 100644
> --- a/Documentation/admin-guide/mm/multigen_lru.rst
> +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> @@ -122,10 +122,12 @@ the former is the largest and that of the latter is=
 the smallest.
>  Users can write the following command to ``lru_gen`` to create a new
>  generation ``max_gen_nr+1``:
>
> -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
>
> -``can_swap`` defaults to the swap setting and, if it is set to ``1``,
> -it forces the scan of anon pages when swap is off, and vice versa.
> +``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness`=
`
> +and the valid range is [0-200, max]. If it is set to ``0``, the page
> +table walk skips anon pages; if it is set to ``max``, it skips file
> +pages; otherwise, it scans both, even when swap is off.

I'm pretty sure we don't scan anon when swap is off, as
can_reclaim_anon_pages() returns false. So please drop the phrase
"even when swap is off."

static void lruvec_evictable_size(struct lruvec *lruvec, struct
scan_control *sc,
                                  int swappiness, unsigned long nr[],
                                  int max_zone)
{
        ...
        nr[LRU_GEN_ANON] =3D 0;
        nr[LRU_GEN_FILE] =3D 0;

        for_each_evictable_type(type, swappiness) {
                if (type =3D=3D LRU_GEN_ANON &&
!can_reclaim_anon_pages(memcg, nid, sc))
                        continue;
                ...
        }
}


>  ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
>  employs heuristics to reduce the overhead, which is likely to reduce
>  the coverage as well.

Thanks,
Barry
