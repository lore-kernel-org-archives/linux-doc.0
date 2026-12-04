Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381489;
	b=bW9vHFA2m454hsSwZ/tSiRFoEcKknMvOxt/NOKZEif7tw4QMYy3JwfvGzKXCfe0g+Xqx
	 xcpXlWKn52vRRmIRddm4wMaQTNRdkaz0FmeNiVKmHLRr/VeNrWo0Z23msjLi7ATkbhOXw
	 YIg0Vf86xQvHoxuWhS+GvSzuAWoIVApjkJHEFUjmqZ45CCEdmW+9QjT/T4UtMfYPHKDra
	 tQYo8Q/zXiusjf80jGDSlpVeyiYO2wvhaI6KqqB54k0nDzjSmFydrvUTlMFgAy8AGNMqQ
	 s3pufgsUoLYrZlXkzuxhZizXFPnjdwl2FvRS9v1ircXMCIBfVB+nvRmvpC+CvFoRzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cDCFZdvR8IyNqzDuJPcHMc7z4+5W4azgoLKZaqtbexY=;
	b=aZ2C5bWZtMLx+SaLVeXhJpUBe9kYnGalN8TsrSQZfUYttnqvB/9J0jRIDDBWo1AyxFoF
	 uopEvpvGi3K+XJWqYQbVA15oPm7Vtq5FpiPrAiQSVQfE72jPzKf8dXJHe9PvrtcokM3gI
	 /bde9RwJtwkfNSi4Jw9E0SYFywFYlFcBEM0ZNTcsKVpyPCWsHsoIQi2rUTOjr0Yya5mIG
	 6ttmYFpzjhIcGREydy6UwdK9OX80hmW/DWGxiUOxjlMb+xhTJ4w5CrQwgOhnt47rgMFZO
	 Jpg9xDbZFDOdJI2vGwqhY21LAjFN0LTpYpmSHLeNaUtiPTLxJ+0HXaacep+qLMzMK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLy4SNj4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD469606A682
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD469606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLy4SNj4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so309089f8f.3
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381487; x=1796986287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDCFZdvR8IyNqzDuJPcHMc7z4+5W4azgoLKZaqtbexY=;
        b=rLy4SNj4vQsAUeWGIE9WYsZDUcX41m4LskgOiFZyotpzTLaNQeXs6pwCUX/BMaxK7/
         d7swm++HssT5qEIPy9sZIA/Nr+c/V7imqe7JYCk/TmzX8spNlok7JjTYr4MqSADR566Y
         +/lDIEdaGd/9WpsnraOAdBVg1fNVVwT1j2d3h79A5OGYjXyl8SXuNfc0ApgDRBs6TL8e
         bqOolNSI2jg3L4unUmKwq5gtU10uglS44nbJLd8MulvEXQrU5DDNdaUrVoLaWVyq0ua3
         2LHx1hfpf4XXdmmA5MOy670SH1v8qiBu8Ch0nB65WxqKcdnzwOM+5XgH6SoAmLwTSb0b
         Y02A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381487; x=1796986287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDCFZdvR8IyNqzDuJPcHMc7z4+5W4azgoLKZaqtbexY=;
        b=KJ1NxqCDGZr+Aqgz4caMFE7GdqGDnbmRlSxWah/oJehKTbVJUz6A02mREf5hE2yoO7
         Fl6WboNqswjhst1TXzlkPK2GbjZZW61tVRhHeoppNsk4iAQrB8JbqdS38Nqi3kpb11qw
         PXYPok2y4uR0U/911bU1cgfwLHE8ck5HpH4FCtY/0fV8wJIIGi5QY+2Z18g9ZGelYhai
         kt8iCQjtGrqiOerTL7F+uwnM1jS2zR4MxDMPi7AbFmwEEIXoMZ12O95+sM3pr6dRCY2y
         82ionzb5sblFJPNQU07ViqXR9zEAeqGrT0tR5T4cgzm08DbxD6YXyqEV6gwTEsDB3kds
         SRhQ==
X-Forwarded-Encrypted: i=1; AL+hErECQQqcWWUHjYE0bv0WEsl4/evWsvQcl03s4F1kU9BRXhDigZZtIfUC+Y5OtlurxmhgoEVBsvIay0E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+C26VhAEU56tgiqJ9vqqQhIdmlN3w2adXyiQVsNeC6h1eAhuQ6
	oLLV7WIgy6kVM0fTI4diCcZGQKExnmo+1moSVcDjVJGWXgDGcI2NgvgR
X-Gm-Gg: AZFdTZfL4vDYww26h1Ue9NVsU5w0AsBr0OVkSnUIlVnEB69JQ0xUGM/u9mKB/Xwkv+5
	+24N8l70lLLxsNKlihA3HvIHZMN9FyORzUrMV0FhV2AF3pki2K2YJaBOPIIKNfkE9BYvz1akv9F
	vQs6fDvZwodI69UdBh++7U+HCrc4AEqCNBAikMDaBcEZXTRQ/22pO73SZmwy2BmEkwtYVjr6JGL
	+Km7O13x8dwMgB8NNC7nS7wWqKi69VOZvqjlfuISxbdnZu9wUZlDxdcOnwdxI4UKQnCfD6i/zBD
	TpnD/ezFfX06QwX1kNUuLDzfrlejnW/7fnf2xNEUCcC8cj3d++wRgZuo9OLXtLey8mfsFVopL14
	SWV7TfKiNuE0YYUYMuut6FU0SHczHrU3B2Y/VGR35AKrdgEfG3ixEIQ1mk6resnz0UsH2Murr2H
	lgmcOpU1D4itvF6T1mgr9d6QzvbNMNfTqE+Gs9W7vQ2ZwsAWYwaSBYzmsCiYdNrQ4UL58n76gS7
	rYabeeiqjcccKsJul9n0pj1bU9KnuheXogtJwureex0mziaoAsoCfGin96QsJj/O0t/c0z8cSSb
	qKO3zgpVYyWmywjM2kw0FUZDJRkAAMW5WtFGvdIeyj4SqnMY04fuGtg=
X-Received: by 2002:a05:6000:2487:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4d1ebca0904mr3369325f8f.42.1796381484798;
        Fri, 04 Dec 2026 02:51:24 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm4959509f8f.22.2026.12.04.02.51.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:51:24 -0800 (PST)
Message-ID: <140d3731-fe1b-4bad-ad47-90bc426494fe@gmail.com>
Date: Fri, 4 Dec 2026 11:51:21 +0100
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
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
> huge pages. If it ends up not reserving anything, it sets
> hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
> the hugetlb CMA area exists.
> 
> However, if the architecture does not support hugetlb CMA,
> hugetlb_cma_reserve() only warns and returns, but leaves
> hugetlb_cma_size as set by the command line.
> 
> Consequently, we skip the boot-time allocation of gigantic huge pages,
> which matters on architectures where gigantic huge pages are allocated at
> boot, like powerpc with the hash MMU in an LPAR, where the firmware
> provides 16G pages. Further, we disable demotion of small huge pages and
> don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
> at all.
> 
> This only affects architectures with gigantic huge pages but without
> hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
> an LPAR.
> 
> The fix is trivial, so let's just reset hugetlb_cma_size like we do on
> the other paths that don't reserve anything.
> 
> This has low urgency, as it requires passing hugetlb_cma= on one of these
> architectures. No need to CC stable.
> 
> Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
