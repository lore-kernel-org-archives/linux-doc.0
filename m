Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382649;
	b=yBmm9TR2ApJZtpBYIInAtePGd0dui+McGwd30KRXXgnH0mRHRTpOgFdGwBtEw1X3fnXj
	 Tim+KOxq0g7SqZGMEllHMs8CaaIWDpJYh5i7UTSNETpLcdgbCuFRIc78Hwgx6wmr2efI9
	 GyzlZr9h6BZBatx/9uYganG2eQHHlsgXFs0s4hy1SuqS60+xRhb5ltE7AiVDk2t/hMybJ
	 o7e1rfFvUuL9pTMNLLcIhb27VKV3/UdvKRzDqCeGSk8Ue9I6EfVFjxDYuT2eDxP+xgfLn
	 Nl2IgQ0pg56PD0+Z+mUUdAlpggF14lRG7i1mYc8AWW7CZrIpJvBIXBGLy/JVVlaaTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
	b=jhHAz7bX8RTib5gYPXe/+94bfFaR0RDuNaO9cEv4pLO5QqDCyPDFZ3GS0e35I2zDtpF2
	 LMWBBJ16VBqoekM1c/jSbS3rwIh9LSGx/cJrW2xcgGXWHWyXxZvvKx+Fv+HCsWqfXYBzP
	 rul1/8V13NwAfgz4AZbQxs1E/E5rXeFjeeCyYVicZRjML/hVSVP8jIwoktkUxiqO+oMRw
	 mSd757JiGLDgFLxNVQx6YgOT3qvoLtr3kDTjNLdfWYalGmgH5EC/d9J2ydzHLeczFqzwB
	 Fg+4Bs/VNU93pdB/zgr31kebv5pJtEEVNAaS5fpSPm+saNUFATWAthk9zFEoJrhV7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AonxsZKk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6D7606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AonxsZKk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so3697385e9.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382647; x=1796987447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
        b=AonxsZKkG25vJVq/EaD/PbxaCkaNqfIpxuvX3luDcCf1S7O55PmnA/CrdQ6ZwSUwWE
         Beg9etRtE2BofNtLMJForjb4XWUG507puSocuJTOqD2KXre22Yx3tmKuGVrMQSnuL+Rg
         rildyApkXiq5AgzcMPZRcWyS0l5dJmVyt0lfwlD3eacm67+yEPhcVoD38EQjNsGf6zcw
         48LqT6hkpTxrpmndTZjYBLFtIdW6p8x3WnM63GuNNtjFdxG44uLdI266jCqEGLCObw06
         tZAOqVhH6/rnBvnNKI6cv3THHETX5LpJd3hE0JXPLJO1EciwXtkOIfxAmXdUMe7Ojp13
         EoyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382647; x=1796987447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
        b=SqDsssYvuikRPnPJhC1+/aV5fLahGNhUwkZH9AoHXWNkv6ls6SlScVqxIW+G9MfOD4
         MLmjRuDFIFPliOEzx2qMHfLHC4ul5bUl/5f4IWohEEtKVQZ9AfGBBpCKhjGUgXJd/crY
         PihIJHK/7IvSLnGbGVopfPgjtNDWYvsQDuQiK7Gk4ZLGONUWphw/vcHoCa20/8n6qGRA
         VZqJNlUWVP7X7I3Shw6uWvjqAPYBx0Lc1IeFJV9SaiCEupHjI7RxI3+TOKqNLM1Z2SmN
         EubW+uEGwxA/jM59mE2DwzJEqa0oPXjaO22bDFS8HgC3AzzTNGpUpvPf9CrZq02FaeSU
         U5CQ==
X-Forwarded-Encrypted: i=1; AL+hErF5hDRoNrDItWybQ5sPagaYxkh3WfmiYyCnSL7e65eiVtV6ZjdjRQC8oMJNuIwzF34q65vmeoAKzd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KmV3dRLMaN4bIjaF4gyxECKr3Htl1mbbS0w3Zu4OEBl+BKKHt
	ShNVg9cW5Nyt+XtHOumspR5TTw/AQ9SPC5UqJZz8nTEdtrFI7ekl/nLr
X-Gm-Gg: AZFdTZfb6kr1a+lobNHebcdD/zDiw+xygQsxHOI+H00KWxjtWUTnuiU5OZE1r/ERhSW
	RceUMnvC7h4jwBCyfDWHVfCjWMnUXhEn251+zurdPCvJbqNPKpUWd7rkBhDfA25VZdm0tmMENdm
	Hcsm4QCwAtGo/t0X+k/aW9rpO7ay+V46IFBx28bm0XxlxTtDDtAmLdClzAe7qDRTEXLs9ur+gem
	wfpyoCLbkd6X1bglHwGR6f0H8/vY7C8qvp1gB4wL+mCxieBRNnTFZS6lJTp0zUiB2rBKgjAzh96
	Lgy+beJonnea8EwvJ16hdjSo/UNGRqbXxBVMcc9ef3RiSnA7IPKxfJyVLZiBPMSDUZObO4atq6w
	dlIs6ygT6XgZHiOe5upFdoD+eZNJGc42SNEdu3pa2C/NgHFx7dSiiJ9o9HnVKku2Zh7A+XwUvCO
	34y16nR+HufY3ZuuLgKESJp9Lcw2jUddT9MTkUjzgxqYfZL97OQYL+G3tc6mayTkUkYVqU5nfUF
	/93daKTqnyxBeB1FFQHXhDvXPZvStH/+76VzHrhhhaVE9DuQxayCcIke82kN3PqzQKvMtCv934B
	RSmKBZHmZmtIj454f2KUzcd3nhYp8j51gKtly1+kyenac4hWFRT8Ygo=
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr30904045e9.5.1796382646855;
        Fri, 04 Dec 2026 03:10:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890bcsm140246705e9.7.2026.12.04.03.10.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:10:46 -0800 (PST)
Message-ID: <e4096b26-b8f5-4ebc-a55b-826426cca1ac@gmail.com>
Date: Fri, 4 Dec 2026 12:10:43 +0100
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
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
> 
> However, the end of the range can lie far beyond the end of the VMA, and
> on 32-bit, calculating the address can overflow before we limit it.
> 
> Consequently, we might unmap only part of the VMA, or nothing at all. For
> example, when punching a hole covering the first 4.5 GiB of a file that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
> 
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
> 
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC stable.
> 
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
