Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461017;
	b=xzw3dl23Yp60yKYF8KtumTS5LaitWcMOFhcYK+i5rbpR0J6P98PG612hlVr49UJKrYug
	 x7XVWnO6rjkf40/VWFcNR0/J830gZSEaLMQyUuwQKiLH5NVtVcTdKlJICdF6Cp0Y+X1yr
	 OSoV9E+tnX6Y4X/EBAhxGdrZD2E6o+6iy3BZvlsJUf1XuWrAeK3yVENN5a/Ij9GWQUnTi
	 dSg/4r8G2gp3WqtCUHPk04Q5/dZDxCI+2V45Irv099gnvJUA2g+uSWttGVZ5mtZVkAvlO
	 5jaTJdN7CRIxGq58W3swE83+DSuntDqvpI/a7ZheEYIrjlPF8BrSIX8fTNHNvq70WWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qtJA591n557x1UpSHcuFVDQrMOhRJfuTgJdmndbm4hU=;
	b=gRXFoU0yJ4JZh368fv9MQbe4rVTshtO5X+hjDRIBcKTezk+gaPt5So5u91rireFJgiLa
	 zAv2v28Nn/uGjrKsWcZBXjrwdU6HVI5Iw3ePkIiZKe21W6FZK/prV0K8X0SwRLzTSovdn
	 eNQlrzVLAy3+dB34fXbBg6NYSAi92GjhN7W6PYXjhW6dhVV+2Xcjcaivw3GJJpMUbMWb3
	 ZFKTSdW2HLj29Egkfh6VHPopNa09t3dMr18U3wXOIoLGBTlY6r6x4l9ly90ZR8lp4kf8O
	 snCLd9hyHKmn6VXoCnX0uegigoha+r0+dTuoVNhYT4Ez2GZu3fnpWDLJhRnugmrKDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=awFMvRzA;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AAF606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 22:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=awFMvRzA
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56031b4d70eso1474061cf.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797461016; x=1798065816; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qtJA591n557x1UpSHcuFVDQrMOhRJfuTgJdmndbm4hU=;
        b=awFMvRzAErnjeeb1BCgHFYq/VHRBfF4X2jI6+XZHXowyYrB59OenRyqn0n7SyaqGC7
         XsKNJ/SgNRgdodGSF6CAiHZL/w7cbgH+NiE0alV+AqsVjOSwTqrQY2qkRjrQ3GpHpi8h
         JUeoqPNW/CT6cPg8D0Zd91joMabVyPqop2Fb3l+kiJL8Dam15F6hWEtbpOa9CxIHiqu0
         MgcRPXuIoiCk1UImDg/9oP1tXWACT7sw1XM8bErh+suuwXdUQrAlPEqnCiNVdfb7v7T6
         VO79y4FJWKdqGU/EI3IdHPbHipE6zO0L2Oz0d0ewLG/ZbUysAoxUPw6WEpvAz+OEMYfp
         qnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461016; x=1798065816;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtJA591n557x1UpSHcuFVDQrMOhRJfuTgJdmndbm4hU=;
        b=zsftnwy0AVPH3aRUC106WOFaeKIZzK9/WbZoNcP4jdiEShL/xUtqZn0c7vO6uyaIcP
         ivGYTjiGMVhi7Fl+Dqf+UpmPk+PXb9VgTDQoO+yOJV5gH5ym8nBjM6XhyUcU663l7547
         nzJlAYnU2Qj8QP2ruHISpu2E4nhWLb8tKbu1J473+JUqb4pMdaZlvndnbyI0c+1F6Ci1
         lKPr0AHTRB+NAuRFaQgf06sHVb3Z1pqNIsSgEvlikuCI00k7G1w3r/MsxVQylW5mVRei
         cQ2Wfg/Dtg9r7uyxc6RHsQbHrdKSjTXudp4bX5RtEt8o9ImBQkpneRXNLp0K15jaTKy5
         CHUg==
X-Forwarded-Encrypted: i=1; AL+hErG+klBgPsJg6P8c230EX9lE4QDE/aJoj3ZTopw64FP+qjUnmM22wUtKuc7ukGb/PFExhPtJte/JAgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHipXj8lZjj0gSEXnbGC9D3e5BNDIbCPf9FA8KonvlQkfENDR1g
	Bfh3nmReth7etVyLGTXb0W7rAkDkAvIvczVWRRX0dLwTlkVhbzuhkRL/J5E3bgqSeVk=
X-Gm-Gg: AZFdTZdU2P2DnU9UyLxPHC8HzUMuWu9piJ7Q/b6AGUw+15Z6yvjA+yaMC+6ij818cmE
	+6o2m6pnx5jSCSNdMg6Ek7T5/RK3dnlGb9oxRL7kB28EK6dLLLukKPAuNrUFuPEtWRLNGEXtX8n
	s2bgXspnWU/cIEkVeN2mlqYskiV7DHLlK+qoAXv/5dnFqBylifsAYGQC8Ra+wE0mZqPvH8ap4sg
	gpRuH7hBvNhPT62seYX9N48u6/nS8nAWHaZvwP6tONgL3amZinfKNh2MVKtVIXVLEwDLtkDYfvc
	cHBKxTrOTb22SQ3ByD2ZRDIV4poV01qlOlKrz/CLdlgem4gZVf/kCPTviKlHueWsTuWwaewSb4n
	jxEuo2uyTavKuuToyil29ctYMvpj8LDBfe+UaoRPYsC9bk4mAou2wKO8x+bwQahkicrkFLnmps8
	wwVxuWnkeg14aEjp4gfQrBTnqISLbNAwOjqrleyy+ayCqrksaxXP5dQ1oba/Fwkvbqa9Rom4V9A
	muQq4Ejhb6E5c78LeSOPDBo8DFKDuLkLQd7RB4A8TIH9OAvU8kYLq4iIQPYZv8u3EzHd4nBo40N
	cH0GHNKOaBRsUT5rexj0EzJC12S5jwjYiiqMqPprqBKyBR7sbcmNCTSellpKR/CiG7c4sXGX4Wl
	MUhM7bD7f+Z1CbDRmhdFE1z+8SLPay+mhd/4/H2IHX4y7xVtZ
X-Received: by 2002:a05:622a:2b46:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5603fe45cafmr58935041cf.36.1797461016180;
        Wed, 16 Dec 2026 14:43:36 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ed9sm30434461cf.4.2026.12.16.14.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:43:35 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-2-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-2-547e9a8dd805@kernel.org>
Date: Wed, 16 Dec 2026 17:43:35 -0500
Message-Id: <179746101507.2840938.3195559954730113653.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 17:52 +0000, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> for both mlock() and munlock(), but mlock_vma_folio() only checks
> VMA_LOCKED_BIT.
> 
> So when a folio in an mlocked VMA is migrated to device memory,
> remove_migration_pte() mlocks the device folio via rmap and nothing ever
> munlocks it, leaving NR_MLOCK too high.
> 
> Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> 
> Do the same in munlock_vma_folio(), which otherwise takes a reference on
> a device folio to queue it on the per-CPU mlock batch, so it is not freed
> until that batch is drained.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: drop documentation change, trim commit message, skip munlock too ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Reviewed-by: Alistair Popple <apopple@nvidia.com>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
