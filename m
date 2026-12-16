Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460945;
	b=yIkOPoOPqIfos3hd4ENRvI0oG0FzP8eQpwTIpHbeWql8SmxwMsfzkiIQQQLkln9qS72Q
	 WUmrvVgEhfDjeZ+IBAuJVmlZaEYBoSrD+5JXRPygXzKYYSwciEZXuoxr3o9dDR+HN2NYG
	 9BkNVhnYxGhbFRu7Q0kQxq/uZYGYX1BOsQ8Dt3LCzAFlGrKJXpTSfk5CdEAyaxFShWog3
	 HCOIYJkpbvmlOTAdRVPV4ZlHQN1KFx+tPjeZtPZYS7SQdYhxlJDH7ZQrEHnDaTQE4kyeG
	 R5Gu20pC0JkFdmfx6eLIYGi2SY9O4meVAUXZKo7MGgOAKIJ7CtUV3X/lh7/hrh2ba1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=K5AceZ76mZCehsUxvPhlVHmFKF6NC9si/vmsn5FxK5Q=;
	b=t69ASlwrXT0Ro+KEAMvMqSKCl62J1BPCp/PETs1OovkduB4hLD3aXR2UzpmdQjnrOnli
	 N1JX7I1Jufw2tadOrZK2ZxmhqO0vZxJo4aACR08g0zyB579/HM+NNyaSBr6+GOIYWNoAV
	 MprHgi0vh4aNRQ31EykxFij9jeF/xtINIRh9Bk8ruT4HdtYm9RmlgxA/7cv0S/BQbkfCr
	 ikFdDf4sgkcUr1wblBFNpYQhJd8fz6OoBYWHGxfp+5bmt9A0nPgzn16fl/+VRGFstBb3h
	 c9z3VkTqFRVnVQ0osaKvNNSQqKQj7qSG+ZwMIaY7pv85uOs8MqR5QR3Zi3kCDE5T7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kv5u+kBk;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7D0606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 22:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kv5u+kBk
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94960131b30so17551685a.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797460943; x=1798065743; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K5AceZ76mZCehsUxvPhlVHmFKF6NC9si/vmsn5FxK5Q=;
        b=kv5u+kBkZlL3qbl4HTg+5TXED+QIbGM8/wRO43fwsyfgGpfuZqN7gjbbc6lY5L4p1q
         Bm7IMmHd3KJLRfdMV/eoV8Gw7wjHSqIdFbMnB2XqdJUihJzDH0Z5igLVtV4qvCcKEWg5
         O6YLksO+xLwIX1YypgAJ/pBzQLunFGqR7Jk1eWxVVZD6Qks0K0J3OqVjjqXeACf6EoeU
         giiuyEHdJwdPiMfoLroZKpZ12xsWCpqa5QQmhsBanrS32kOjScr8ckrF0QpYb9aM+BV3
         O0J+hybHtogNiwHd0KaxF4jQxko6lFL0R4AfgS5O5WQDXRusWeVZ44q4ceOAJaJMH0w+
         gkaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460943; x=1798065743;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K5AceZ76mZCehsUxvPhlVHmFKF6NC9si/vmsn5FxK5Q=;
        b=Gn6n7xKDHK/ttBOAJDfUZHy49RMeo6XfgVkijycbkfpTY38DINoF/ttCYi1g5ysxuI
         0jyETmuaE5OfTiuLeOD2u0OyODbrqsJA4AXn9GFsLZP1SZCwXbETySjZM+zfE4esawQ8
         ulWFJoa86QMGZkYUvjTW6smu7GqHulAkyg8RQvA1g8+qtWj1BNEbVwse0uMHOcESYxhQ
         VuYWxzNeGsty+QTy4YOkiip8VLuekaBC7O1cIPLxTN/J4KWbclFS617c2ceCti4oXd/R
         TuuMXe5qbsup4yRxnjIgsT1cchmiN91VecifFbOFGhJzbSDKH5S937BdLJK3d+1CScXS
         UbBQ==
X-Forwarded-Encrypted: i=1; AL+hErGOh07IZElLR+nSOlVcjDRh0RL5BDo/7RhX7gRT3Mp2Lxmg7772CMy+AU43R3rGttnquW0KotL0Akk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Pv+YV883YoPbT39EDAKPUHMqfwP0ew7vyQ933VpBaNzWCpbh
	4tGx8BZAeYN0vFdOZxK/5DnbZ446HHKu/tdZRf+S5T+DCvkUFOXjngLTxb0VrpYH454=
X-Gm-Gg: AZFdTZeBDyuGM5rauWz1v8vDyEYhdEZ11UGtMDQ2sqwj5ZO5VUR2QG7rjTiOCreUPwD
	YhtDFO1sTupZlUm4dmFxyaz9KrOYn99UeYTa5DNECX3HFzLiB/uJbWz15Lsvom6Ie07rbRZcpl1
	W1vC6ZnFTtDy3gHs/5dGBTK5StXNMQHjZQYorZ7YEnayY4QH3bl8Mdm26cUr4vWUoe25wY8uYdt
	a6RwaqHUfIvFSj/uQQACgc3AC1OR+e/h7wm85qPExPD0F7kTRC4QTme1qT1L4Ou8sV/SsCDGlJU
	FXnvwrcMk6fjyzLh9UQJW7fOom7u6id5Ql9wJDfa9XYUoqgXE/W6oPyrwiGRthLvQ37PVWqcaIw
	gwtO10TN2RvkraLIh2BDN8Y60JLnfzNaohQiAKoqXJ9t4T9uWWa/m6Qq1HYeMseaMfHiu6088i1
	zcVyyJkzhJtNbIyNdd2kZA600QQWnlfDnI3dM1lZOwBAylY2n9jdhXDWoYHnoGyjEGTqio5v+In
	NdkoZOZiQSGgbWJ9nyKXHRnuhobQsntyriQrIfc3lblOGMGFtDn63eWDYXyb0+Alma5fSLF6Y8w
	UUZanzv3q+wSQbQu8JGFMSDNnl6tXKOPeLln11wRFJD206gu1DwO5Vs+OM62zaMjwHZodYUVLVV
	w9ijnur5DTbV2uNJSwERPw/Iffts=
X-Received: by 2002:a05:620a:f14:b0:94c:8f72:5c47 with SMTP id af79cd13be357-94d7fe4f396mr742864385a.13.1797460943557;
        Wed, 16 Dec 2026 14:42:23 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm73356685a.0.2026.12.16.14.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:42:23 -0800 (PST)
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
Subject: Re: [PATCH v2 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal
 signal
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
In-Reply-To: <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
Date: Wed, 16 Dec 2026 17:42:22 -0500
Message-Id: <179746094236.2840938.10044034803744584596.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 17:52 +0000, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> madvise_guard_install() walks its whole range in one go, allocating a
> PTE table for every empty PMD entry, and nothing in the walk checks for
> a signal. A killed task therefore populates page tables for the entire
> range before it can exit.
> 
> Bail out of the walk at each PMD entry if a fatal signal is pending.
> 
> Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: trim commit message ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
