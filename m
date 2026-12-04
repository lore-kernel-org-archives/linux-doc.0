Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382765;
	b=19B1IAQh+g+ZBBn28fptOE+Y3l2m8PG8bVGRcmaqr5qUVlGMUI+7I+Wy34dYMKAkwHBe
	 H/rl9wJ83u0SzgW3EUOP7Y8YRWdpDimGuVp/vide34vKGyT7U5ZHpW/nb1Iqu5gPFAlpl
	 QMDdyU0gJ43XIlzXlRVagb/r0fUdQpWanFJ5J8guR6MfSNdAjim3dfw7dPAt2pmazK2TW
	 kDOX+zN54lih9fAiaDnwt3eX+wLCXlV/6wnpm6ZRmqo+7DVNpMXvbrmnAY+5lIQrWCZpt
	 IOBSnTIJCnVZUIkLBNhijN3LqccTWA3JwVcQjU+oX3MTOZgiQRS9K8s/X2zlCYekmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
	b=DrK6LvQbMyZ9hGZVPjvbgJ/ntk7ankat/uqtffPoUK7VIEwysJOrcYluycjxNkvNhiJB
	 L/vRBUdz57WUS0QUJdS8TB4mPlOywkaLX/GI5Q9JV9sCQBchwtIdk/5eSH1kD+gqIgeFC
	 XZNTceeluaMHCtgOHZZl3iSfT8c4eFXfLlJT4uPij7JP2Q9QA6KOYVEaEb2M8VTHT8NG3
	 RkQAwRmethQk/A0yQqO/7vGWJeH96ZPJRvTt1HIFA81bPrfgejaTiUcQ2iMQFY6EuAhHX
	 CTrhCEZnqQ0mz1f6p1zD/UDCsADt6YFvfQt8yVsOO68ZJjRxafKvETAagL53BkPJ5CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMqxcEl5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7043606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7043606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMqxcEl5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so742678f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382763; x=1796987563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
        b=iMqxcEl5DKTkv9zpT2ZKu+9vvpUu1iLHTqC+KJXv8zh3khV992EeyMiyMWEoaGXDgy
         +1Bhwl8UXuHUmajwbDDcbLdoJP/irdMmIb7zqCQRosZsjsg0U8D6RhG5T04KnTZPKjaz
         tTbC6IRHnZi101EYnNkMteflmV6KetJmLr7QcX9koJpiOVeevFd1kKX4UBdPdKyk8tpa
         9wybLIm8Iwc5BqCU+lZ96jupk1XaeRykvwR/K9ZmIWqKLpHE33ij2owLUf71rPyEyRqx
         DNQjt5utWa2+fqnPtkSJynLEKBqfSfEZkGPNWOIKiksCOoXNsatWWDOAqPvzqvhoe1Ol
         EDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382763; x=1796987563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqlC2N9dm1LycpIvzACICLBqGur0RarwP6EZ5tx6mW8=;
        b=QjPFL1fla+HxCUJvmNLJv2f1+CF5VA0Nojp8oou90wKn8ZU4+yap4OFhw0ss3G+wJv
         Ep/yLvH7YQPojwoRQTXBp5D76TXnZfhlsR1f93EdVZT5Zzdyo6zJpzHXcdtNlqcaWHIb
         iDE4U5HCpkBTdHHwtR/Y4UXHxM7WqmuLoyA4eauVbsMinisujekBLaPiRbJY/DBVyXxj
         o5C6VJAXCWwg6cbI21BxP+1nC2bo29f3u+uoO5fBfT6xhFJ2B0xie5mVfUIPWOZpIhhF
         ZWyiVeNaQ0WEzyFWgpz/gm9ktV1iFNKwkL8j4E5YNBc+KjvodiX8OYrx42+7rOUb3eV8
         EYlg==
X-Forwarded-Encrypted: i=1; AL+hErEP0I6mDwibEp0sASKPJ6q4l49aKJ9GTlI0sKbTSwAj+oMPcRoM8jM2aqc5y2YqYE3vQdtkl7CIXfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O1n1tY6Wm4/ouwx7Ct/Ywo0SmLJu3eTf4BZr6bjse5V0TqSX+
	cunWLna/XgEnKnDRBqKuZdJ6nfgE6M1fg0sfp5dL98zulz0DiRJpvEbz
X-Gm-Gg: AZFdTZen9Qr1t0eNTjXujiVm8R9JOawzKlypbKWqndEr+xuRKUqGA9irJNlpHrNmU+O
	GVQx6jIej10CGSTCD51aZm+tTHG3Gjch+IGQf6maR2586lMX+iTR+iYGqOqAsQgMb8oYDpJ8RFp
	wN8iAjZJWUCmBhbEfIX5xVFgdutPrMtZESxVMsI1/w4Eq+CLLywMye4KpmkhjByyFPK6nt8sLd6
	GF/nmZMazceIhFkzZGf8Y5hD+wF7MPvD6+8blyLHfZ/k9GxUXc0MQW/oUi5JrZjTOWOvUDxc1QY
	P2KTS9LruCeGi28grOCmVvuIBJb6yoD/3P8nDT2+wfB32V7i9PAqLGjCPYvaLp21FCINbEaQrbn
	7cgWNv8qAaJBTcb2S6YPbp+kC/Mf6Di1B+4mDYJXHS/+mJfychZnUNEYKTiShsGIvXKg4Xn0zT+
	9U6NjyLz0d7Z2B+XKD11cYK7t+bqKUaXIm0TmMIh0KQ7Y5luPLTW2Jyp61YFJz79I5e355ngp2b
	2C5jDx1eEVrgzuu7J1VeFDnpe3gXx4L3/S79EcOW8sIqbpnhE5JFaFXwCaGepTHOfV0j2JZVi77
	mM7IJ7FBIOv1iJUsiAwVcv6T3dQJwlvjn+FIHFMgWUIoZYvq11bU3Vk=
X-Received: by 2002:a5d:5d10:0:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4d1e8db7b53mr3779180f8f.20.1796382763108;
        Fri, 04 Dec 2026 03:12:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm4669703f8f.23.2026.12.04.03.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:12:42 -0800 (PST)
Message-ID: <d9c2a49e-e489-4fc9-8f8a-4b0f90dff98e@gmail.com>
Date: Fri, 4 Dec 2026 12:12:39 +0100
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
Subject: Re: [PATCH v2 19/35] hugetlbfs: recheck the vma range after the lock
 wait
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
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A hole punch or a truncation of a hugetlb file that races with a split
> of a shared vma can lead to a use-after-free read of a page table, and
> to an MMU notifier range with end <= start, which trips a WARN_ON_ONCE()
> in KVM.
> 
> hugetlb_unmap_file_folio() computes the address of the folio in a vma
> and walks the page tables to unmap the folio. As free_pgtables() unlinks
> a vma from the rmap tree before it frees its page tables, i_mmap_rwsem
> does not protect page tables outside of the vma, so walking them can
> result in a use-after-free read.
> 
> The rmap tree walk guarantees that a found vma spans our folio. However,
> when we have to fall back to locking the vma lock first and drop the
> i_mmap_rwsem, we don't check whether that is still the case after we
> acquired the vma lock and the i_mmap_rwsem. The following is then
> possible:
> 
>     hugetlb_unmap_file_folio()          __split_vma(), new_below == 0
>     ==========================          =============================
>     hugetlb_vma_trylock_write() fails
>     i_mmap_unlock_write()
>     down_write(&vma_lock->rw_sema)
>                                         vma_prepare()
>                                           i_mmap_lock_write()
>                                         vma->vm_end = addr
>                                         vma_complete()
>                                           i_mmap_unlock_write()
>     i_mmap_lock_write()
>     vma_lock->vma is not NULL
>     vma_offset_start() >= vma->vm_end
>     vma_offset_end() == vma->vm_end
>     hugetlb_vma_maps_pfn(vma, v_start)
>     unmap_hugepage_range(vma, v_start, v_end)
> 
> Similarly, a split with new_below == 1, where the vma keeps the upper
> part and vm_start and vm_pgoff move up, or shrinking the vma with
> mremap() can leave the vma not covering our folio.
> 
> Let's fix it by checking whether the possibly split vma still spans our
> folio. Add a VM_WARN_ON_ONCE() to highlight the problem that was
> previously missed.
> 
> This has medium urgency, as this is triggerable by unprivileged users.
> 
> Fixes: 40549ba8f8e0 ("hugetlb: use new vma_lock for pmd sharing synchronization")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
