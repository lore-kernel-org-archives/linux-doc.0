Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173835;
	b=5kG6iBWtb8DnAvKqszf2jglhxqMI45m4dwl7zu1X0NKlC4yQXI4KQvMxyLxHDE12mAJO
	 C6G+8ltFJb+MTBk42TgpSHfZCE7CCc+VkBO2NzvFcHf8ByPEnf8mt+O78zca0ucdiT1xs
	 cIwpGIPdnmD1tL+NUEBC8beB3DJuWuz8qO3FwY8z3FkH1sqOK7FtAc7jGVIot3EFaQ1aW
	 8kCeBai1jkvITmzdXCF88IYdzvbon3m6UABxxc4n9L29DaIsyfG5gC5gt/NlVH0HVaPHM
	 13ZfW1+K1wj/NbgxLJJbekxayhl3NnmcLIjd2+k2QWL9RxYs50N2rFBnvHF/jb87Z1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173835;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pOBSjp9HoK1//JtwjOSGSHz4//v7oPnhuJlz/MmP3oo=;
	b=peZwkYsiw9Ph9dds36rLiGPml33+pOLrt2fC5xaecsZqfbfyHDoUeArOipcvEhwSDHYf
	 jdZbkptrocWPYfHv9GzV3a+k3TPKQ+YMry//gm8qpzQRRwrJDzbWE3pp7XDALpgIPs2a3
	 gownWQ2O73AGuh6X2I+lKl3W02IWqPTxD8ZcfCHldP3ZD6PMbxUp/16q1zQHd4LUZO3jN
	 XcljSv7r8h7KuK8FaMYl45AAcc15WdazrXNnXrF7MAfffi6AmOaayywjbpDJlZ6VbeMcB
	 GaCDpwweIB9mDOel7p8DZveiG0uS944QSWDHRJmzh4JgVwWTKq/6azWYQTh3fvCeWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7IySPDL;
	arc=none smtp.remote-ip=95.215.58.130
Received: from mta1.migadu.com (out-130.mta1.migadu.com [95.215.58.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C0E606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 14:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C0E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X7IySPDL
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y9hryO2hyxwRRCA37N9Jccf+9biQb1G22QO13c3P4oo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797173832; v=1; x=1797778632;
 b=X7IySPDLGzpEfrla3jEac3R+TwCAFc0rVAXXNzHPTZ0TOvk0zeG6GlcvXnvchaTrWHA+ZYD7
 wmPHorHkINA4GzzYbXIHVthY0fjalELoOJoXYqsKA+rBro2osCcpB5Z3QJXhOBI6AL4mh+IVnbZ
 MvRQxrqFGHZazsH2j6KoNVj8=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fe1a3bbceba5a21;
	Sun, 13 Dec 2026 14:57:12 +0000
X-Mizu-Trace-ID: 4fe1a3bbceba5a21
X-Migadu-Flow: FLOW_OUT
Message-ID: <da140c4a-1071-4f5d-b7e4-b6cbbc08a30e@linux.dev>
Date: Sun, 13 Dec 2026 22:57:06 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] Documentation/arch/powerpc: drop the
 vmemmap_dedup.rst document
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213085404.18807-1-songmuchun@bytedance.com>
 <20261213085404.18807-3-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213085404.18807-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 4:54 PM, Muchun Song wrote:
> PowerPC now uses the generic vmemmap optimization interface, so its
> architecture-specific document is redundant. Remove it.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> v2:
> - Drop the stale powerpc/vmemmap_dedup entry from
>    Documentation/.renames.txt (suggested by Sashiko)
> ---
>   Documentation/.renames.txt                   |  1 -
>   Documentation/arch/powerpc/index.rst         |  1 -
>   Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
>   Documentation/mm/vmemmap_dedup.rst           |  1 -
>   4 files changed, 50 deletions(-)
>   delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
> 

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


