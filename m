Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796989433;
	b=yoYVxG2X2YQHvX98ui9t+fboLPlat3IOMBfjZdq8IGEDDV0bRNTCqjwervUqrCLmHWWT
	 2bmTOwW1Tt4piJOPGCWoX6e5oXGTZ7DJnwv9W+rtBj9o+6207ABmNa7BDqgeMLvdgri8w
	 6Cv+cjr9UQI1c4QU/MoPvYGn5a9ZJadWNYNksIBhRZqiZ+ibG+ipWkZIdJfUV1QoZLxmF
	 RmiD6SZfO8N6llg0ojFFNSK8eQkkqCAd8sFH3yJevgM00GlWQnoNq0I4eVyoav6sQ0NEI
	 +uO4t9bv/bovvmcWVyZPEcE5qyzDnNt2IybXwZliLZ0mX06U57xXKtT3BWy5oyTIQpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
	b=x1I8v2r4M8gpHKjCXY6j7vyDxZr89xCABfmOYerPLH+/VgLm6dhNThub+RliOx/7R0kD
	 KiE7RXecnPyPVaCVoYF1VO5r6LdTqImg/gzVqVk6TRt+EyhxzalZkkUmz0/yiwNFl3+Lh
	 5LSB0Vaxw+nnU1gJkjubewx83Ww3yAg4rVdbQ32mCEyPHx517pZ3VfbOGUCUpLIUmPeKt
	 E8EAcpvRcrzB978V1vQ4NgLo/x85tomTLEEqugZq8bmjZuK26dDGM8W5GFDEcus/Elntf
	 ZgM6x940vhiKEft48Vp8Y9Cmi4Z3S/5OrhRM69jhjVBvL91AS6fXDW5WMS3xkPqZgwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ap6HSJNt;
	arc=fail smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4180606A329
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4180606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ap6HSJNt
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so1128966c88.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 03:43:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989432; cv=none;
        d=google.com; s=arc-20260327;
        b=nEemEmJkZnUPJhXnY1VoQR3s0PZjPCIxNaOZPaVZEebSA0qen1+7HNEbx9llou2cmn
         iz36gOipEmcoWej4j4qWxW0F0tA9JkapLXnThDeaqnLVm88Fkm5oNKFUyAl+tHku7Fr/
         U/el0dexcgPYRMZcEALy7J/cve6AaNphX4fw0/P2pzZotrGObw3W6729DouiVjBnp2V+
         VTjzXp0cbRCGqjH6iy5BZ9unZhK24NMTJZeXmaymWE1uvcRgMMcu6xW6R+UUYVnspnsy
         Nx8qamFmGYdggB1Lx4Sth0kiUZg/RVjcTTQOm/ZP1A25iKz02rpDS5JwQIB/kLcU+sxv
         rzcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        fh=LzHg9vXlHP9p2Yc3VP3bN/PFb+8C6KmQWttwWArtmjs=;
        b=Dgn2eZB6htVWqPx4yynMm8v6UOxJqcZRD/mNhi9+qEdfmS6l6M5gHACVmE1r+toOAj
         epb3w5JYCvaLT5NozUDsh4KBhi8iwApttZz6P6DGsRrQIjKsK5CJb0Ov9NwEL+Cvn94e
         EAE/29pBdtkukR8l03TJ7+CDc0IOplkBslDsrH+iD5u/UWInpBfIb4bAKC7gTvj7Zu3Z
         O8e3i4VIbsDyIOQo40W6u5m15jirSNP4zaNx/sL0xM+/GDkOaO5kruY/S36TID7XDupz
         8dXdbI5PeVoJUQNExqygQsfzHfs5xqIbvflwc0AG59XtyagHSA+2XQJAw9WejvPn8pwT
         lAeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796989432; x=1797594232; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=Ap6HSJNtlxzytiZYBshkfClN8Vi+yahEcjU7lCprc90uDOHAyxua5TDxqJ4O4n9iDs
         HifWyrLRFhBAn9nATKldNqoGmwux8JU5jsqt2P6vWHZqG0T769Crdso1nc3OK5kEXSn1
         txR9+/71BJ+ed6z6cMnIit9K4UkXZfY3hktbI3y7YswXo/9eIHhxN1DCSwlo4BsAPdfP
         jMHM8ehmDhcH4vfRUryUTqay/TOgrU5T38Jai1cbnkPDYPXLQWaAiMYvxN/MiGDFpsRa
         IoAt3cPBj6QCwxOajXgL1fc78ab+9EZftCNsho21+YnxkQH/ePJaMqgQzIDXF8c5xOzr
         nv7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989432; x=1797594232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NPTyTWDrCjBPluE6buFPRhf8yBG4D0WTouDQIDu2lx4=;
        b=m+eiXS6Kb+0JaVAf9y2XeJLdwEpuYouuL0lddG8eSQdS11mbuP7VKbjlL/2Ggiq9W1
         8XhkkUZrRS9HMcjfqBFz2IMWMAKHwI6l2iwq2WM8N/YPhaXBQiqJJSSnsFYCjeOe9nVC
         VuYvJLyohH5ldXlOPfXx2MrYSIjTt2IX+hxRW12ywBVmyfaXZI/QEGs64n66DGyP3I1L
         Y1EdsZ6MoKo20N5MCeYio6c/OuYoOXYbSxRbe8LdxZzaMpcahrL+mNQXevNS+ADD0V4t
         j8JMiyX2yinNvW9T0TYfXIeVjMEJZgKBhmOPyW1TDfQC+NTJH2fb8B78EtoyXYZAsHBb
         fxIA==
X-Forwarded-Encrypted: i=1; AL+hErHclzo3FnVXJ7fNfvV/YdVELBb1o4kWBdVxeur6hsB3RMsUCMK890N386aFs3LbmWlPuYQ/7fb0U+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IldJ89zqZJUgCdiza+qQbGkZFoBGZnTLDjyRXnnPi4mcO4wyG
	KgD/7Hys0zuliMMxFUOqGTw/wanomuutKVf1qQ36fYeTqAS9gU/E7/kgmSzPIroLHWby/u0F/kv
	sKKcvL3b89azVDueTkK/9VM86eLhw0kbIsFCBEqC2
X-Gm-Gg: AZFdTZebMMyk8wRGjl9v3lkhmTAYBUviA0sShKgME8oEFCRMaSPsM6mMiKM7PsTscBz
	0t/DcvvxpTZhqDV5zAcMwQ+OKEasyHn0CKmms7yv4uxgOYPyd6sLm7ZDmb3eRM/u8yH0bSEPWbF
	UpOQ5NZBTDYyKGczNG9Liv3EEhQb5mlpUH5CZRBHQcYeJmH1lc7aKsXP4AVVVP45xNRHf6/pFOp
	SYLoTAZXvgnGe96xFxcOX6UFzxVxMvv2ZlGVeni1PBsnFYH9RlclQ9w7YZjRPeCnI8WfJnuA7dj
	yNqDUJgI7z+jLtcnJUvRJtleK3JGYriUJADZnJgIv/+rMIemnvGJ6BZ3ufpK1NsHZl0BP1TDm7N
	tR52WdYtZOWhyAzEAjzbR8P4sxN2lpx+iuPobJelUHpKm43A+4Pa+/wZrDNvVb4AqiUTI0Uiwnh
	671v9ei1ExD3Ih2XxV/H8eGh9cCwTRvaAP6w==
X-Received: by 2002:a05:701b:2903:b0:144:eaa7:2763 with SMTP id
 a92af1059eb24-1b614db9501mr2063564c88.16.1796989430967; Fri, 11 Dec 2026
 03:43:50 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-2-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-2-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 12:43:14 +0100
X-Gm-Features: Aa3M54pdyqWe3u9mW3OADFyMfS2-mHoUSRciKgBR3HdZhkvAoKZVYVA3rQC-t0o
Message-ID: <CAG_fn=Wu1Z9OzzNQM8EkvkZvkLSrmGt6HSaGjiFgy5G_z5kkVA@mail.gmail.com>
Subject: Re: [PATCH v3 1/7] kmsan: encapsulate per-page metadata access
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

> No functional change is intended.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>
(feel free to only fix the nits if you respin a v4)

>
> +static __always_inline
> +struct shadow_origin_ptr __kmsan_get_metadata(void *address, unsigned int mask)

Nit: Can this be named kmsan_internal_get_metadata() instead?

> +{
> +       struct shadow_origin_ptr ret = {};
> +       struct page_metadata meta;
> +       struct page *page;
> +       u64 addr = (u64)address;
> +       u64 origin_addr = ALIGN_DOWN(addr, KMSAN_ORIGIN_SIZE);
> +
> +       if (kmsan_internal_is_vmalloc_addr(address) ||
> +           kmsan_internal_is_module_addr(address)) {
> +               if (mask & KMSAN_META_MASK_SHADOW)
> +                       ret.shadow = (void *)vmalloc_meta(address, KMSAN_META_SHADOW);
> +               if (mask & KMSAN_META_MASK_ORIGIN)
> +                       ret.origin = (void *)vmalloc_meta((void *)origin_addr,
> +                                                         KMSAN_META_ORIGIN);
> +               return ret;
> +       }
> +
> +       if (mask & KMSAN_META_MASK_SHADOW) {
> +               ret.shadow = arch_kmsan_get_meta_or_null(address, KMSAN_META_SHADOW);
> +               if (!ret.shadow)
> +                       goto lookup_page;

Nit: Can you please add a comment here that we assume
arch_kmsan_get_meta_or_null() always returns either both shadow and
origin or neither?

Alex
