Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898593;
	b=R3tIH/zKo3sQKDz2m4cJRGkJCuqzInxXaw51el7bQ0RjXYadq6NoIhZUb/w0UeQ5uoxQ
	 VKR4lTjb5K3BGMqpNBGWVUqUFnQ5Iy32VoAv70OqZgEwIHgJ7+zqfC8z56XJ4MLd3/VaT
	 +EfwIjyPhxqY2wBH+mwMOi6/4TIt4jS2VbEf8c+eXa+j9jZRn0AbeYGqboorR+T0BKW5l
	 MIMTeAnnUhMnYt1X+N8sC6DlGwmBMVCcBh/IG2r/1bEfOJMtyiDV7ZkaCbx+rEJeBR/1A
	 bDKq8ZUxvZZkWR96wa/pwS3ZkdmWb68Tvmbp9W2iMFxIVbUYZ3z0FqZ0hCfXzRM5c8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
	b=vDkbD2HK0sGevQ/c1rztJo2EDu9qjKuENAXaz1VzZJQuXi8nFt/+99vdrlSwjtBsVf7q
	 Lv5Um2cpok3IDdkNqTN5tEuj2819K2I0sRjLxp7et1VMZlVQdeOoVqqjiZOzPQaxXVZ8B
	 VJA2w5FvgDmeJUWqn+vg77fQbinAJWIeNzqk72st0gjzJsiMH6uyxT0jSDjRI3Ipfp0sx
	 vthirfaWkz4ak24dIdAXfy/eetJ2p2FCqhiBdAL8pBf5RRr/u/87MQMNV1YL6d1hahWn8
	 ZR1R3SF+QN3wsj6VDgutdhg0mCBGqZLrbM8mLFMQunyqOv10njTw+lAH1sBNs/kAg3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=x3pP77o4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B267B606A327
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B267B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=x3pP77o4
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d65662077cso292570137.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898591; cv=none;
        d=google.com; s=arc-20260327;
        b=hqg+Ke1b1o7hEh0vqr7ItSVRezy6m+fnzXwXGgmXdfFDBywgZbVHuXkoJtxpxqrP3w
         HSgmE7cxv9C71Wd0X27Wsd59a/Sm4WWQqk68AF+dLwVQM2ZuygDaDjDLfTU/fuaER0P/
         YjyWIOjS0RuNSQIFGSAVTwW4WkRJOP5wRJCIrcTB3gT+ga7Bar8zLekqPDLtfnC6NrPt
         VCo8KtVw+xxOaSCJVoXaAZaknNXt5/VCz7cwJojK4Xf9KZ0XfvaL9xfGiPnmwgPWprYA
         EqF4eCx0iu0OjDpDMl1W22w/26RM2FVOm5wMY1Ntr692YAExP2jwbE78x+Zx0w4NkAz3
         REog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        fh=FqhCkqhjFxUEHM7+aBmVwAJSgYEeZlCy8BHv+Uo/IyQ=;
        b=GgkZnu9YqsZhOQCAtfjl29xcU6oGVpz/csPdpHiCU0Ri7ZFG1utMosn4mnznI4TuKu
         NEA7kp0miVnTwosvr0aoF5mwz6NmEfwADmbm7oSXd3hSthSzfjnsGgbud8mxzlpwC6NW
         k6hwxtr3vhDnw6zBFQWsohINSWJtTeZpwJfRHvPbYGC7XP4yx5Ceup7JvoJWq1F0aF4t
         DxQ67UjR8ugfsMhvs5N8zekXqJvA3op9N32NpoOlhXg++g5UjGWseAzsr/hHsVlWRUfa
         ceSDvObjJmsDKG4EbGWgyTOQ5uxRupQgDiEHV3MfbvS3XHfSe2MBreqxEOicbYEHVDtU
         7ZcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796898591; x=1797503391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=x3pP77o4rp6nATuPJQdrj9Z70r2F/ViYu9sKzGYTelPcV5zS5+mwVpN++oDeFo83Ir
         lWYn0f1J+68UeUX10aPLBfOcPjzhnovtBpgAFH85bfMql0lEzef4QmvRn5b5Is4VW/JK
         LmIjZhm5Hjb3T6fwN187utEPgZTamMysidfVA5hsZBMrcjsLncxj3mHgdHTNFIS4FmpL
         zw5LzQTN7zx96+SRVLNnx7XiRvLcLn9hqqo6Hu3uFwWcf+GoHhc9I08N52sm2OrTD5hQ
         xR146W2xYI6uq+kDT5AaiVumOynVXnxyNoyhoP+SXN0Bv+fzz+C49Yasku4K4nUv3AJX
         I7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898591; x=1797503391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=qOl5SgBETG/+Oqv4zLnSTGg+zlH+m6UhSlRQrqyLxm7O2hU71kU45hWeZMXwdnv90t
         4UpVed6RZVv6hW+YruM9fjfhVw4AcwRg8UsIKuJGDTWHEXzVmCyeMQ1kHkl6p9XnBDJQ
         b/PCH3ezdZpo+BJa6hT7Oc/4b/jBQbyZWxuyfJfX7//FZo31P1OyeAPZeY9+DXghnnTC
         54PTF2tZZNUB/PWQRJN4MVyd90TpViT3GzH40mryGQtmHnxvGv4mu4DrHHb3qV2ewiu5
         A29wrr39YT0mKst7PAQRBHkT6u4uzWRNkXabX8lXDsqpNzE7wc/GKtR4ZUM0J4w8BTnn
         lC3w==
X-Forwarded-Encrypted: i=1; AL+hErHr0PRlUB2tlrHCJd2T+mJs+aMkDi6oiesB0WN3bXytIZHKyebAeofKyL/44w/gXAp+ywU6u6COlj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsmKQQAWfSpUNJdQ8amP9DrbYj7YMA4Bkmoe+ygX4+JgzQQ0s2
	CrVsa7YnFiZUMT0ds9qb4Pb+bw8hgKDA7YMH1jFobm1jKDttf5NHMTolQLSeRX9wsCU96nPZHWJ
	Z7Ff2qvKliFB1m9lQMA1TlU6OtOdXejAIFgA6ak0ZOA==
X-Gm-Gg: AZFdTZfN73bWBH79hDXXPGXvXy5p9dUTrPojrCBxcswVErhuV+PahnGdfc+KujOeqkp
	0qmurB2RpoAokBW+vco5S7OL+MIG284d1A8ab7Kte16q0OhezN4NoXb0hZE8Tf7ZyE+MOkikKGj
	t0XvsBIVzIPC7HkJPv8YUbFPDJN8zqir/utLzv0BU/NzOQKfNrF5OXuE4aRP4473fBVXmqxBnAD
	V/Wxrd+uMzKRoCH347iZ+jNHSGkCyljfhJ1sBznA7csAyDLyd5xm9EwuIRNsG86KCBWLUrwIvnk
	vHtLyJRvdXoyhwVjNhk1cp3Bg/YCa0LeqJtotobaOUgTDWZ2OqXNS6VkKZHWX4xlrxiaDmG+RZV
	EsdHJ3ytoTjDCEhpOH2vaD3C3RowJVucPGRWsIGyNyodSYOaW6XcK7eKmRfeE8PeDmPGbAzTPa7
	OcU2DhYfwFDA==
X-Received: by 2002:a05:6102:604c:b0:79e:373e:8216 with SMTP id
 ada2fe7eead31-7db488720cdmr2713409137.0.1796898591662; Thu, 10 Dec 2026
 02:29:51 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com> <axoQRC56lORtFIO3@chrisdown.name>
In-Reply-To: <axoQRC56lORtFIO3@chrisdown.name>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 12:29:40 +0200
X-Gm-Features: Aa3M54qN3Tstp3qRunNy1hl6Ou61XqeUkKQNvxdJGbYF_NbjylcLgylRjAhf9Zc
Message-ID: <CAF950WKMTpNP7avSL5atBUHw5civm0erp=viMsQCAzRkpXMX0A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
To: Chris Down <chris@chrisdown.name>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:36=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Avi,
>
> This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
> acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
> Could you rebase for v3?
>

Rebased.

> Avi Kivity writes:
> >+      for (i =3D 0; i < cnt; i++) {
> >+              unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> >+              unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].siz=
e);
> >+
> >+              release_cma_pageblocks(start, end);
> >+      }
>
> 13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
> to totalcma_pages, so this needs to take it back out.



>
> >+      if (is_kho_boot()) {
> >+              err =3D -EOPNOTSUPP;
> >+              goto out_unlock;
> >+      }
>
> While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
> the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
> any kexec reboot, this always fails.
>
> d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
> already fixes the zone->cma_pages part. It looks like skipping the chunks
> that intersect a CMA area would cover the rest, no?


Will be in v3.

>
> Thanks,
>
> Chris
