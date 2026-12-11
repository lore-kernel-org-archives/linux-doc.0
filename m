Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000324;
	b=EN/3hD6k0ivHZN+BHS8e5ILkpvNzqBxxz8FOjmItKGTNKaEdmHMFxGmTWb5aNUqpvpq2
	 Pr+0KyVg9QC0Y0jnbtSJxfU8+9jVGnJ98w3GsA64yz7N3vAbwVSWr7ek5AuNZuEYDLYLh
	 O5u+5SiGOU2frumyUxzSVuFVYF2yzuvsbR3tk9rH3Lb9iT4arNAfZo/to1nTEUnitF2ec
	 M4/80ggQRHcLBPTVG38pMXUwwXfSVZRCmSGfvbmy2LK3mjLj42H83qH+Z/ZZ4V6kuIvtX
	 yj8I7LJ1vM4dyGjQFJT6iqEVO7w+TApUD7T2RiUzG0SXVsPddF508nbTDgzER1NcYaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
	b=joTC3cvhT1gOBG1T5RhNGtPTMASMRjiLkdHPSSiznV8kJTqEtAUzizE9s7j2W6u3nJCM
	 Cmq2vPcHkoGbF3Mtd0z8Gx/7JdhZo4EUYIp3R0I4HpAI6nYTMXyzPJrR3SyFzbP/XXV6L
	 DykVml0mp4SNVnDU09ne0nUhC1gaeDht/DbmyPT8Eg02THuRa9p0O1YOSIJC5ytr9EHk9
	 OsACI9Fmdw+EJ+4HAS7RESXEE1wvkq56vr+4Iy5N65ymYJfCJvlUc1g3bHBtIqQ3pEeDu
	 mm9e6HjxXl/fsiwp2GlFbYiuAjz9hj1o8zlwTCb+gF5rxZcuOS4omtpIJDfS5Rkt2rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VHIOyF4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111F5606A329
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VHIOyF4h
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so478531c88.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000323; cv=none;
        d=google.com; s=arc-20260327;
        b=Iq8HYBGnad/NoXvohRUs0UF2VeY+Rp+nb5DtY+oiVR2/YXLCds6U3WPsvnpFYE7pSl
         D8KsOWUFb2vnBvu4n4bC+ZoPQRnJf96xKGdtpEF/gAOTm81EvLbOiEi94+zNOUwR7zbP
         SZ5sswUHYnnaeciaDQoaONrsBZuVexi0m604ehOteFapT5lXIiqLOjN5rVb6NQ1kCEhP
         KmOJlUDm4be7koCBq9Q59lNjDGJ0cVFyGUJ5ZVvUOd8QVh5s3f8q4Ca7Yly8rTH3qo9g
         MsQTIMy+Ov74AXchWuYOHULoI3aATonWS0OaBiheUYCP0NvJc5OEFwS/etxHMOvoHUGw
         IEYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        fh=blMvU3hXz38JUb4qQG+iklDtrb5qNS2Ep1QoJ0RfFWQ=;
        b=ha7bqWpuBsRkNctTrIYNDFDLSQMflE6NcXBRUebFGZb3oogXVsZvPuBGu0cq0jVah6
         6yWI0CeEqZ6wlE+rtsME70Ss+l+mTxvwT4/seYAbZ4iSf7wgKW/hUj41OUhCDMx0J764
         uvj2LepcPEvDvzsNKA+Zmtd7+gnE4H3QFPKrqrWuUrqcLBE1LC8uqh3ROHBKVE+hrHxE
         RG8CTN1eTlZJNnI15jQrvQTrwRU8DIQD2+DgS8bdztu12Ybh6BF4VWOCGkRg7prRKMXu
         1A1Y7+ni37PV6qNdaYQZgU1CgxBJN3S/4UTPU9+y05+UzbPVWVM19KgAt4Uuy399M49v
         qCBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797000323; x=1797605123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=VHIOyF4hgmCo34XUZ7skzGvLrpCMOyEUJKDgnCyBtvT22Bd6RzDxlFy+zZ9+e0UF55
         PtcthLoXyx5lL77UbvPwVxVkHm/jmZhCAc8Znwyv77axSvpS46fguY+QtrrshxEBvp9l
         tGeEWjSp8YVgjPYyaPNoj7tEbGb1VqMoHJSJb74IqSgMbo/Yd8KC6wFHgcKLzQpu49vv
         mSD+30GY8wGBMiCxBCrVwaXOPqHLf8j3V07DCLe6UqZh4991C0vwCwR6lkY6snpBpDiA
         U7OIzp+nq/AgLmyQamuorxsarrHErYSlVMOzfX9FBErKiXZParK1ZeizdHxTu+qz40iv
         kKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000323; x=1797605123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=kWDUWtrDZY6Wt5T/1L9YB9KME0mZvGPlOPJ5AKt0AcL0QoN6MXwy424Gk4A4DbJyR0
         Ksw48A41PlwexwZeQpqDVpRtXzMSvlQdialGV7/QVmOntBXj+5Lyz3sg4ALwA2zqRR0N
         PFS9MhgJRGrPfx4A6bxZu2QuyoGeEG0Wx0jLcfN24sSAslKxR3FUKoATg56x922vDM4R
         STAhr4TEUQ9RUo5iNYG80TbUOnHm6JpXAe37WWNYLa3lfVzxLqGGMmx0epmYTVgt7Tev
         tO24FDTFwDmXomXiJ7wmPxFqZsEFYMFuxmCR+icKNv576pf34nxYevgQgK6R1jVRkbmC
         36lw==
X-Forwarded-Encrypted: i=1; AL+hErFDrsyb8Vf46VUKRdtIch0ixvGi1aDAWVXjGip0r/FtYb8mVJTXAF7ORnipXQvTQoKAV8PmAvMwd34=@vger.kernel.org
X-Gm-Message-State: APuU4Z951vBpMyxohz/D2rTAjVA9IpsW39ZFHAgW/8VgotvW14aqwY8u
	VTwsIPt+GRgNu/q6hwOfMbfKwZjPEJRKg9vaBCFKic4rOXf+jDBhhrV/Wx2OPhPQLr9PRKfdLti
	ktnp1JN/ConJq0IbpGTZhCdlrA7/BP2OVF53zFNAb
X-Gm-Gg: AZFdTZfqpX7flWEOYhDGosZYrzw15iSRQsi1jAzTaQc8rjsDuMNgwE7lX1kBmqmx36/
	OtR+f3nlXSIE0pacbq/aW/dPDeF24phreOjLsXMW0qdxQ3ZSTQQJcJhj80/tDL2GSmgjIV5Dibg
	919QHNWMIKo+DXsrfVDg31+aa3mpu/KiIMNGftcTi0TKRZlXBXd09DR9usI/AoN42NRjWC+8JSw
	cRWw+WRh/46BEJ3SmkJU2K3t+wBv5AYCbY8xpvnx5gddtIoEVbi6ZLtACHv5CJK2r+ve3yOA/Iu
	FaJ5+yXNVAAlnhBGiLwYmYCzU5yitSQKyPbSepCua51TFIX9en2lQu6HJXpgbRM8AiCibh7i1gK
	lvbCzkMLPTKGuVOsldFhETOyIRBWIS196IeId6tY/iucDjg/qaoBz+ZVVYffQdre8I1i+DqCNZm
	D8AOCrMICr4Hcf
X-Received: by 2002:a05:7023:a56:20b0:1b6:1016:b3ed with SMTP id
 a92af1059eb24-1b618ea6e99mr1293967c88.14.1797000322106; Fri, 11 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-7-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-7-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 15:44:44 +0100
X-Gm-Features: Aa3M54r5DUi902uqgSx-IQUn7pQVpJzg-7JPqxIj8xN2p4cU0yn7Qxxtn4_pKns
Message-ID: <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
Subject: Re: [PATCH v3 6/7] mm/page_ext: inline unchecked page extension lookup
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

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> The KMSAN runtime needs an unchecked page extension lookup that can be
> inlined into its uninstrumented compilation unit while page_ext.c remains
> instrumented.
>
> Provide an inline lookup for this use case while keeping the existing RCU
> checks for other callers.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>

> +static __always_inline struct page_ext *__page_ext_lookup(unsigned long =
pfn)

Can we document the preconditions for __page_ext_lookup() above?
(pfn must be valid, we must hold an RCU read-side lock or disable
preemption on !PREEMPT_RT)

Also, since this helper is only used by mm/page_ext.c and
mm/kmsan/shadow.c, would it make sense to keep it in mm/internal.h?
I have no strong preference.

> +{
> +       struct mem_section *section =3D __pfn_to_section(pfn);
> +       struct page_ext *page_ext =3D READ_ONCE(section->page_ext);
> +
> +       /*
> +        * The sanity checks the page allocator does upon freeing a page =
can
> +        * reach here before the page_ext arrays are allocated when feedi=
ng a
> +        * range of pages to the allocator for the first time during boot=
up or
> +        * memory hotplug.

Is the "before the page_ext arrays are allocated" part still valid?
