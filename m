Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291705;
	b=M+7wegnK+iDHxkVQmC3B93pQiESAmJ3Ob2x9yggh/kA1UBQJXJOb+oyJcCiAlE3xkH6t
	 zahvB99xkDSqeG23ZFcVEPSx3K8qnpuhqCpgphtbHFfQDzK6QS+/aeBiuqKt6xbT82/SX
	 FkFlfhEdlR8/oUjKkDSVjbhPfrDqmWYSfsvsK51tImPpKG83hEOkh0roFTf5t1o5CD78i
	 ovKOQYrdz4Kuce0gVCikQkEaNd/USNKMIxYqFNXrVwl94rVs+DP7rZBuP117Oy0Vyg8SX
	 JKni84+r3R5wVC4e0w7ITypZlIWwb9IIIbIa+aFiLzAY98OYqBRrLAsW6JPiJfjOMTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
	b=L9bdP7Ia9z7TFcGemZIbbjutEi0mi5lcvF2a7YbMa5FVNUqgeN4c5E2C6Dy7bOWgpFwI
	 9nkn6zv8j96sxIiwNLoqQ2lU7xtmrYxvkXwKR1VoY4PFOYbBA6Nade8TXasntvgdaH4zk
	 Yko1BIrhqGEDQlxiMxrt1IKUQNGLsBrDra2OKGZ1udyuD/cH3yezS2jsRsHUKZHF3bb6D
	 4ylxthk7ghfAc4hyevfxrst1nDhQC7c9QCc+sFfpYHlp2mYs2BkQwluzkgsjI87bUsvvf
	 5rwszs411tHXGvi7C+0L52DVub4I26lxfhirkL07aY6I+S+7IZlPvh+eitI4tDvf5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Tklw1J;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6049606A333
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 09:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6049606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Tklw1J
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1629028b3a.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 01:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291704; x=1796896504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=x+Tklw1JdYfSuALwkyfpAS1KFioJQ9v1r6ebxCw6JZFoO+v7DgS4NW2UHxwLzLcO77
         yiTpxiL4wJslafouYBg0ah+wQsJApw3yn7ltfitXq0TYsMtFd/Xj71RQjymaMgdFDXcd
         QLrVrSG0jIGMlhPX14mnd0tOpHVF1Mwy343Bglw3dbcVG4wFdGvhDQ5fNKtFHqUHBs9+
         lFpFjDjHQgLg+xhYKMBfT2O0dKac+JyWTUDljf6JudDLg79oEbNXGLGwptLnl+Bs/GtG
         bNG+XTeQCYvNpPGuBSpTo3r7X0JcLMq5XArK4SNWLCWIjH6j3dwcj0OqgSNAh0OUKRsi
         Re+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291704; x=1796896504;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=UrN/9FFJ9djBT6PMLv/hjE8WyU1ak220kAUNXEE6dsDgMTmf/WhwvEvbCtyIMyMxoP
         IQCkT97JahCRVtKH/2GBY24H2FyOEigpkfNdA+BFpycfmIStB+GEV7AB14Q1Uq7a5Bll
         KuiSxw/LehIFw/iD4ODut62tXz5hnPGA8FhNdurOb7L7NEDSYflHV6oENeFtxqMwwbjQ
         3s6XMCuzj/tQzA+SVzlFUwgmWOgiuF+gN3hPfrTJ790COCBo/apEfPsJUYk5M2YX5RIq
         U2ytCEonnVoOcj6a/0Y9nCQLQHvx2G/c2g68JlJf+Ehf7HMQJIAp8djgRbYr7iwcpMXv
         UZSg==
X-Forwarded-Encrypted: i=1; AL+hErEiBiukj+lYhAGjFOZkXDzP41ihn2N6DZNVouEJmLoRQHqI1JKk4QO6TakZJcZNLLtdtMCDAcyJNUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bJXT5uyBYDt1a8+v6+sj13JRn26dHh8r1sFFOeGquJw6Eef1I
	d6sg4V3mgg6h7tauWdrzT48Sw/tIrdqJtIqs5s5TJ9O7BuPYXnv/sjZY
X-Gm-Gg: AZFdTZek1qKXawOBeb4YUmGrRi+rzIExkQWbXcOGSzgvQ0sY0Si8boOpks3A77olYZ1
	Yd3LBF0XJ5t1bmgGMLd2+SZ6M3QSUavM3MQQhEfg6nFl95oRbkLFRnjdeW9pJXlLC0zizVCUMaX
	9AJwK5kgsO2zcd5Jt0NTk2JH3gqSDKV8QP6ri0xoc53TlXHsZfgW2xejanF9cMcsFy8AqjeGETw
	ObDsGwdPGWzZ8MOfBXatahUGmwOlLtzaahO8ocG7UmF1riMo4bGIi7b2tm6s5AI71B8p0q7kjHm
	pEawGdCeS4SSZfcg1IsMSY9k+nQwiMQjkAeLaEd9VI34+Y6ftLL2XtefIowyO0CwkMmiQcoEQfo
	qlQNmJve+SDu1NlPNa/5XEzY1YIuC2CrCLzkkoEggAgsBJD9yN71pYz1YUY5T2by6MDeAX3gugE
	6ZmxA8FxG8cNq/RvlYXAO3Np0P44OrqsXOxMXF6eI64cv2XNo3x/SzUpFwf+TbGl0E6HDyX7I5a
	96Gq9asKBIVcBTuCHobbf8XA2zZe5TvAcSR6fVjPwe65B8juS3Tp3f2lbOFpXh7Ck4AGHJCwaTA
	xerur46TtuBr1M9e7Ep6N7Ynyha1mONA3SCcJK74kM6aS44CdWB0RxFM7OfdRQ==
X-Received: by 2002:a05:6a20:244b:b0:3ed:bbab:9386 with SMTP id adf61e73a8af0-4014d35ab9cmr43413275637.42.1796291703712;
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14888567a12.20.2026.12.03.01.54.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Thu,  3 Dec 2026 17:54:22 +0800
Message-ID: <20261203095442.49295-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kairui,

> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Makes sense. Clearing only PG_referenced can leave a nonzero refs count
under MGLRU. Using folio_clear_lru_refs() resets the full count and keeps
the PG_young clearing. LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian
