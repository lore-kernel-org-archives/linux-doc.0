Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002739;
	b=GHhAuplUHU11dBjh07KGmMrpaUZSRo3ayeu9bwYrouR44xbem+KGML5zf7EDWeRBFCdk
	 ESdDK1hjAVUXdR0JeQ/5qWtEcI14ydLj0BJntWJ/16SeRJdDGsAC5bv1nAfb2I1+TDkc1
	 qyHw05U2CvurIn0wJl0fBjVKXEozPxd2R0sO5LpapQjQA2qOjz5Wx8/qJs+m3LDBdSeXD
	 L/HdK0GBB85KmpsF5ckmyrx1ZEY0ZjB11RDxose3pCKgGNGWnzeHVgoMLRN+YqGyDAwe2
	 l7ZHH4Ys9cz0QtB4IERk2oDVGwkH8P9BtQRgQ+Ow4at726J5Nup73OkN9JUgqrRH57A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
	b=dEj26HMN+JZ4GzyyDrFjwiZ8NL68YsxAxrCJmUkT9Jd6eQRuiBSmwsskZa5K2FI/iIx5
	 zFhvecps7KhUNPvC+hYmPkaniaLzBCVAGn2xkiuCiM+twDfzpkZsGHSYbzzNPBQMqw/Ld
	 EKbkKwtNn3YjKBG7hZuq2M/+mIsdTQrs5+VD7IigNdwNYSvgjZQIitiGaBXzZxry/ZyYm
	 N6u+qkJWvhHUA7duEuB/6zViYwF9OjVMY1i8gT/Yk69Wv47LRxPWzr4PXt0OSMAMO1ucT
	 s3h+V366GIv5TM2h96gJ8Wf+EWrNMjqFIwIQfEp3LYjfMrgFf0xqVQvzwXe7eqNBz6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+d0qVMM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726F0606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 15:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q+d0qVMM
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so1683289c88.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 07:25:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002739; cv=none;
        d=google.com; s=arc-20260327;
        b=sKy+pXGwHg/qsexNHNFwgQo4YueDUgleTVCbIBlADj9qTUEPd7o3ZeYns7NmAYCzh3
         rgPG3V89jXSEsK8p2Lscy1atzvS1ivtzCFKu/vyALRkLsd0s3SCbCI04tDPI2xMtv2f2
         0Y1/jDoimIqZnVXBZzxJPVRVhKqGSio13GBZpoDikDfg8sur5PGrnZ+/EKTzCABrRSym
         ohSo5LKudPSlHYiJIdWzTfTjlUp5k6VQoIiQZPh9iYEQiS+W7wLXNJr32DYhB4xxzmck
         uMU0yVhna/OQhHdK6t3Se4Nk1Erump7R/u6oU0VzhxMO1D7HL2949zScqjbZb74pd4kG
         twxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        fh=EVj4vBjtahGhlhcLljcviIoFtFfK2Bcaj9FWFD+v9yE=;
        b=oCr2jdzHBb/VvzDSvk7/S7bgkkSbHU8flB5b1RBDL/N6qvONoGTpbK71LRPIyR9fjS
         vYZEN31VRxe86yvIUh7o3cTavrBoco+n9VDR7JZ1XC8nK60ULixrS+Xqu6JsP9nsClqX
         Cd/pWp8wMdTBrmHBPewlq3SHMt8UKG6HptPtRU6I5ykfSkHrKI9Mvi/dcngVJCNa36c4
         zLqG8BHOk3PN3IGtcFvr5/iUPWlKBtaj3ksDC3FcCmICut579pTQABzxzJCvQov5U2hB
         8fewkiUXQLJy3aGTOcMr15KEXhGGUGc71PUKuyLAdCCe8D+xjn1WTVTykFixF5Owkbo5
         u5IA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797002739; x=1797607539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=Q+d0qVMMHoYdBYecGePPymb0FurY9go1DGLQWCDWnYLVuCblxDjMDAtHYVnpCjPCLg
         0xYia8upsKumNYj992tQnEmXamEJOKJcSROGmaDmWJv97DdsdLDWh83HhlJvt6OkJGJP
         FZyX+u68Xi98VUqdtDmUKgZXzxU2BQTATCtd9fah0ySr7S1Tgw2EhNlNLvF0H8xJyoCy
         94d5jk/qUZllsG9MvBd/gLcLnvhojaO/3jdsYobEgFrLIt/AzT7NhlWIdEN+rTgOAP8V
         aAuDW1Rhn6t46TFjdR8yUfALoyESA/3glVtRx4IA0D0NNDpO8dd075M+WbF0+b13UZ09
         OkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002739; x=1797607539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSgSqdJS8qOQuau6po5xYSc/y+sAYl+je3bi7q8QdaA=;
        b=FZNZ5CyqIkIQnwzN+qU+H4svdgL7O5u1mdGwbpiQu0+Nm85AUYTB0IBX1YnpLxCJ0X
         G2w2feFAoGD0jHzZTB0LlRIUkkSmNizmT84BvK2ikoHHGpTgRT4U56yRq7B8+cM4qdKr
         6a4wzYCRj8UZK3at27/+37twAq0AOhCCywncGD1lCqPWvYAEBtfSmxg5MUhS7BtPg/OS
         e0Ks4yfmhBiybET/G3S8WP7BAxktXQRM/RndYSa8qjCUAdDdg9uGgBVpjRRvamRkOGL8
         ko8i13O63466yDJTeaGaFok5ERmT+SokzETGsRkM/nGlUCbyglc3ES2E3DTtnWucjG/C
         qjog==
X-Forwarded-Encrypted: i=1; AL+hErHens4kO4hFR/Sq1HY1XzLWbvRGf/KnGu52HOhhMGrGx+ig/KfwJqGRqrd19KSPkpNNfdNM1LDx6lg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p9DNao9+UJwHlzf1/fli7kn4IpJSnQZdlSJDSTptFzs3mHcsf
	4RBksktsJll6hKSn+L3K7ZlHz9Uvbz/Npe3kFnM43NhNf5TXooyOuWgUMxvWdLcAR3hAzuHsGQj
	IThgPtvpJtAVs4/FXQc/YSGk3aLhP3wvTSzeL6hcB
X-Gm-Gg: AZFdTZdNpWy3/LBsLv5fM8Ul0Uk2NPljHpWfIPQCn5IE3gKi6RxhwQpKU9pEWpyqBTO
	T9wGiASy/iR7XKXZy7BFrnCiXkEepXW/e+TpANaRu7lYk2S7cwOn9Bs+m8bf5B8NJEXlSGj5SAL
	0a3WTdJ+ZUPkZoSyvlaZQiuUoOabDQfLZkhPXe945CJmwn9WhfFNfXpCT6HS2hlZGnfaThOGgau
	tstpdJbLdccTo3o4IauQoZFE9r5XJBpNI0bulMD76MNyXJ51y2Ibwws8lxnak9DzeQYcuUIDSxd
	LDE7FQsVBNGaxikKWPkfnKbT11A5lg9EWUVZhvzDQxMTkQXiT/XGz1h7qWJ0ZtyE2t1dm7JFHJd
	OOBAyexTfMPYkL2iT9dfbtNU0SM8Z5WjC4iDafU+Mry9sIy/0QqkHuQFCSjoOYy9/dNI8OUirGO
	WX8Jj3ZRrqr2IT
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id
 a92af1059eb24-1b614e7e302mr2212167c88.6.1797002737816; Fri, 11 Dec 2026
 07:25:37 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 16:25:00 +0100
X-Gm-Features: Aa3M54oXBOBV4WP_8gbKD2eM8GeO7D2k5DVxcSNaJpFjNmjP9qVGtdNKGM1Uosc
Message-ID: <CAG_fn=V94+4RdrwOp5TzsLyd__0XVdwXHvaHkeVLq0QQLZ2t8g@mail.gmail.com>
Subject: Re: [PATCH v3 0/7] KMSAN: Move per-page metadata out of struct page
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 7:59=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> This series fixes a KMSAN metadata-loss bug triggered when boot-time
> gigantic HugeTLB pages reinitialize their page descriptors after
> kmsan_init_shadow(). KMSAN currently stores each page's shadow and
> origin pointers in struct page, so the later initialization drops the
> metadata mappings and leaves their backing pages unreachable.
>
> Preserving the pointers around the HugeTLB initialization would add
> KMSAN-specific state handling to the memmap path. Moving
> kmsan_init_shadow() later is not viable either, because it allocates
> metadata from memblock while gigantic page descriptors are initialized
> after memblock teardown.
>
> Move the metadata pointers to page_ext instead. page_ext storage is
> independent of struct page contents and is made available before
> kmsan_init_shadow(), so later page-descriptor initialization cannot
> erase the mappings.
>
> The series first decouples KMSAN metadata access from its storage, then
> makes page_ext safe and available during early boot, and finally moves
> the metadata pointers. The move also shrinks struct page from 80 to 64
> bytes on x86-64 KMSAN builds, allowing HugeTLB Vmemmap Optimization to
> be used with KMSAN.

FWIW, I asked my friendly LLM to run a quick set of in-kernel and
userspace microbenchmarks under QEMU/KVM (4 vCPUs, 8 GiB RAM, KMSAN
enabled, median of 5 runs, lower is faster) to check whether moving
metadata to page_ext slows KMSAN down:

Workload          base      after 1/7   after 7/7   7/7 vs 1/7   7/7 vs bas=
e
direct_seq        664.5 ms   579.6 ms    616.8 ms      +6.4%        -7.2%
direct_rand      1021.5 ms   935.5 ms    893.7 ms      -4.5%       -12.5%
kmalloc           435.9 ms   346.3 ms    375.2 ms      +8.4%       -13.9%
alloc_free       6738.8 ms  5511.6 ms   5710.0 ms      +3.6%       -15.3%
mmap_fault       1133.2 ms   952.1 ms    985.4 ms      +3.5%       -13.0%
pipe              178.6 ms   159.0 ms    163.6 ms      +2.9%        -8.4%
stat             8679.6 ms  7094.5 ms   7363.7 ms      +3.8%       -15.2%
fork              967.6 ms   836.5 ms    899.2 ms      +7.5%        -7.1%

(direct_seq: 16 MiB sequential x100; direct_rand: 64 MiB random, 2M ops;
kmalloc: 4096x256 B x250; alloc_free: 100k order-0 alloc/free;
mmap_fault: 64 MiB anon mmap+fault+munmap; pipe: 8192x4 KiB write+read;
stat: 50k stat("/proc/self/stat"); fork: 200x fork+waitpid.)

Moving to page_ext adds 3-8% on most workloads (and is 4.5% faster on
scattered 64 MiB random accesses, likely due to better cacheline density of
16-byte page_ext entries vs 80-byte struct page), while patch 1/7's single
lookup speeds things up by 8-21%, so the full series is a net 7-15% win.

Overall the series looks good; once the kmemleak and HVO issues in
patches 5/7 and 7/7 are addressed I am happy to ack it.
