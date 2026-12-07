Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657804;
	b=xz9iaRiJwEcxwjbLoAg9jFVWouQ9+qSG7mmAXsmy4J6Q2HoiCMepkX9rvpA3H76xoYqE
	 cIIYQwZV0Xp6M9nltzZdeHNN5dDEE+oWfj22Qx+LMjSnaRuH8xFu1ahiqzDMJiSI6gH+I
	 eLxEX5iYJ65awlzoZGuCqfLSIVBKhQIspqxIiupi/fIIwG2JYH6Fc0UK4PNfoCWpcr3wA
	 TB4TZSACJrrAlTS/M/ABUhpTer/HrqyOyl1UJ4r/S0CGGMifmDK7kry5WoaAihYeWjtgs
	 I7L3p+xaFNnY+/81lhHh7jw/h2WHfdQ0O/lxMq3PGTSXO7K5DkBJ0hA2eR2ZDXbPYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References:
	 MIME-Version:Content-Type;
	bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
	b=dDCofqvPcDXdowX2Ghq30R2NZCOfISuol5Jmtv7QDnh5BoQnAaSEtk6ebgZmzQYVM5yc
	 4xq7oWs0xCEeMCI+PGGXxNEodrp8t+YUWOFlqmv7qkNBJCGuXsuXsBWicCLI0iLFyoAEm
	 8BgFHDlM3iIazKXADaJhjW2O7KPh8FAJgogjcIlCrlinf+Oh2W3t3i4GjtGwKGnsKTmzQ
	 KmQxEe8BsdbhNbVob9Y4t1VyChmVW/skcByL65DeSXceCO/t/KyOla5BcznapFrqyuShV
	 CW9XSni19D1CYIzplE0sxMRma01pnYYToHY7obRuFQIcEYo2GstkxyKntHZgfGd71mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGZ9C6OS;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2B4606A321
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 15:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGZ9C6OS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso6047247eec.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 07:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657802; x=1797262602; darn=vger.kernel.org;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=UGZ9C6OSCw7texUg8QiU66B4jN9699Pd/2kWI85zOa29qvsvca+ZrzDPO+GHs793UL
         j2c19SRNEhaeR7j/jAENBK3rBuHGS5Q8O2+5QOhTDJuIz0YDd9fEahGQ6z5AAPgBhekG
         JCQ6pouWOJSACER/fOWCxT6wcphoMIGUuU5h1ZOACHZ5CMYZZEpwOjBqPsoPnmGNLZ0U
         F0r+tc8TjfERsdy1pgi0Eao7bdxJoCd3glP2y8tCdo7+LGeq9fxG+2DR+GufSbHQ7My8
         m2Si5SCCRu9WK533LD8MbHxRREzdK+BVgEVRgPD1jsa0l3VwNNk8gOvRFqye2cUJ/005
         K3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657802; x=1797262602;
        h=content-type:mime-version:references:message-id:date:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPr7T0qpz59lGSckzsoJuGtkdvOnNeNzbvC2YQ2l2ys=;
        b=H5olHCnf1oLXto/MGeeJWLIM7U22mtUb2hEBo6aI49x7CuhFMiVTTAxUp09LL1lFkT
         ITPgVxU44hdVK4FxMXXyuSgsSMUGVB4LArQbpyofCj9iWnVvp+VsbW7Eu3V1Fv6a0sxu
         oPzOwRvGF/CtTuvD3A7DCm9etAndkagk5R82loRYrDXbmuvfur1uY0bbEtcacUQLjDb1
         OEjo0iIryzfGJOjzHBkWWAYybs42XRTF73+1/07grEbVC3i4foPv+iDvomA/kkV6nroA
         bt3nt/B4E2xSVZM/+12Lssecc9G1IZsHlhnEx8LhvIxA0pQxNdZDV52NDTFf5gjmc8TF
         VnZg==
X-Forwarded-Encrypted: i=1; AL+hErFLLV/USqvBLSha62rQ/Jdg3mctlTcBBu5iT7BeQx/hQCzGu9G5Hu8tjgsO9xXD6HILWLNBuX81qTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpNZb6CU1A5oC1TWUbZSkXeSbcbnFyplcQz0RxUsKTMY8nmPDq
	csRRdNwI+sXArD/ZwFMOi9mH8V4uC5p1EauXTwC7WlJmKBSEM73FDLhe
X-Gm-Gg: AZFdTZfpH3gpYox3VLhIlbi1IRuBPF9AcWxsHfcSxKsD0rTyiV/nIBKjm9jHtx2o3L9
	DNO3lB0lNdhKZPqXC1csgxnchBUzeigb+PUHXdrTm8Rwwb6UhFHqiX1513HvPseYTg2RQV8S/Su
	Io18ytIxhNiIcmKeyOb/XOYh7Bx9KjY+JOC+RBH+V38BYbPnsnv0cu/wXQqWkjkVYvUVf+VXh66
	JFVpuRqZS43SQF//ZH4yPUL7CPFT+Qph0K1J4rrwtEXvHdLnZLBZzZxI2n4QixmvfBdzioE/C4A
	c3wkeuyZQ88qtqJHgpLh/PBJwoRijAKqeOZpLNOnYGprzE+71jsXKa/qRWv5HlkKWbXVk1yagXq
	0/xCXiE1lsbY6LDNCufBN4Y6SfoHtnK9smYBD3syugPWuOUjNDRITVaoaK3xWYs/34GsHxZVi4V
	PrsUyRF0S+pxwo3KbQw3ZtHULgDQ7S25p8jV6CSC5zVHbyxZ7+9JceXJIiJjoQPSKiLNtIX8gNe
	karAIjHTd8IlSKRTK4zxyeBp5C0gdOhtCoCuj/vtnjNKGw6lSNcyF5qtJZ2nrP3R2qSXQleyaRY
	ff/mowaEpkobSqKHqCQrWi+qL28=
X-Received: by 2002:a05:693c:62cf:b0:387:465a:8e77 with SMTP id 5a478bee46e88-3875218dc24mr10834863eec.16.1796657802232;
        Mon, 07 Dec 2026 07:36:42 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm71205748eec.18.2026.12.07.07.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:41 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hongfu Li <lihongfu@kylinos.cn>, Jinmeng Zhou <jinmengzhou22@gmail.com>, 
	Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Mel Gorman <mgorman@suse.de>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
	Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Guillaume Morin <guillaume@morinfr.org>, Yang Shi <shy828301@gmail.com>, 
	James Houghton <jthoughton@google.com>, Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Peter Xu <peterx@redhat.com>, Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
	Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, Sashiko <sashiko-bot@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2 11/35] mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Date: Mon, 07 Dec 2026 20:53:27 +0530
Message-ID: <se09unbk.ritesh.list@gmail.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org> <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


++linuxppc-dev
  ...will help if affected arch mailing lists are also put in cc please.

"David Hildenbrand (Arm)" <david@kernel.org> writes:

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

Thanks! That explaination make sense.
For Hash on LPAR the gigantic hugepages comes from firmware & DT.
So, if someone passes hugetlb_cma= there, then we should ensure that if
arch doesn't support it, we reset hugetlb_cma=0, otherwise the boot-time
allocations of gigantic hugepages on that platform gets skipped.

Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


