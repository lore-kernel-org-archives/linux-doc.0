Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226545;
	b=k6xWSIY9FZy+KneKf5dC1gnevomcxjfueYnWHb8Kq60Mx9aDnexBiHtqKm6cIBRE8gZu
	 rbxkZNa9tJnt+PoAsexNROPoBvZTbwnyekkPaqsKYPW4zo+LjOOSiGAgh0BAUm1d4HuhB
	 xDCzB9PWBfzUyv5X94PR8S1bSuoam9NUImyt/XI30VuHLYpWjZvznV5UbxTdGkfEere8W
	 ruV+52czZ2q16rmKWVcqLKqOU5mbYRFdhXLeTZ2vUWiAaO6aIsTVvT+AOotwTXq27F1KC
	 Hys5pJRRpfB+Jt1WfY7fVprfnGacPHV3IEzQcrbBHb/VLXRBXnaGIpLm3lqyl6uIGPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
	b=qs3xdvMVH7cxQDdnR+4jJ01nOr4BaXBlXRvgW5CPHKEqOHzH6RiyySfFoioc4j9aUptK
	 aL9cM5u2ETKQ/dxwCg9+Nt1btPDG6X4Vt2Yo77BDySg6D7J21MhCqV6gsEWFuoshF42yc
	 pn5sQ+PVRZY8WdvjW+gU/QG+rcu5EBPrHmPG2IwZhd8gdB4EhID4i0AdN6AbRLCmOGmdq
	 o8lLdi1uLcTq3vU8UyZX7UwCCTinuz5mYKoJttPZsWJLml2AXHZVa/qqo4pbVYP8LusJV
	 METQ8o1YVzWGA5eZVCISvCMJ03xJnyFOggF1G7RTlGJth/uablsTlL2tTo01OYyJGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAPBnxnc;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB23606A327
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 15:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB23606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAPBnxnc
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11611455f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 07:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796226544; x=1796831344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
        b=mAPBnxncYOEr2GBUN7RI5hjLA5wOOqHwfWKdKEA86dplDpyuLpeAm/iplfDX6e9xaP
         FrIR83flug8kNZiFHu+7HX90Mcdvo1ACcvsHJEHRjAixmg1hEFYby61EynRNko1sSDws
         /3JmWcmedw+FSf4hiSGOgMRzEAcgaJxl+mxfHe/Nbiyq8Y7UcS+aQDYEifSIfLQh5aau
         2AALzf0EAUECvAs1BoXl7sITtxtoozKfUHocwBxG+gX/TVbA7KXswsfP0xX9JEzTrnzV
         DJc8am+Wt0j6ZSyH5+rMBNdOrolhqrUYScaE1ap4teJgs/pBdKE4H1lS3K0gAQE+HOHt
         /8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226544; x=1796831344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWsu4t1Z6rR8vk07XEWna5nqyMHBxZlP0kNSwzNj69I=;
        b=KmbpgmSBIZ8sOGrOxSYhrLNpNBk5hsGMCAia4wGY4YFHKeRBzA0geO/jGw3yJnOWYG
         70wfdcAH/zkwykHcEQ77kxQBcXyLmxMuY7ZXQIsIApF6+urGNw8qQ3IXTa2VA/lDoYuw
         2mv5x8oi02YuE21tkfKqyIhtTE2Gm2ce1fAKP1gHQQKmmL3MFeUbcIvcY4nY1mhVQzK3
         JvLQ0tEn8PSObXTPtQ/U3WrfHaTBBysAWE4KSBXe46Lmz1GYPFO+gVMuKzE7vNIuZmvo
         dfoMc5x6A2oZGkg7xc12KhxhCF2+Idx1Cty7P466L507Ua80To5xq2QTZ/84a2mt/wIf
         B/mA==
X-Forwarded-Encrypted: i=1; AL+hErE8qjQx9jcBnLcqLg/7Pwr1bTuxvnte3m6/Gm2nGdBGbk/NPy77mvnhd4vdMd6Vwn3jr1rVgfixARY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pzRk5CMyrtzqlYKI4Wtjx6RaN0+pGDvXgzxwLW/9OhJZ7MsO2
	r+aFWBKHmy72AKQQQQhOgf0UyZXEz/mjNImIJlGJRYDFh2JlgBh2Q/EC
X-Gm-Gg: AZFdTZcJkfR3bL4g1QPt/59nLWWgIOhYxoJbYCn0OmLPklaaO6038wRCZohFDfxmqQp
	QnOCU46NEZCdFCdHM7QBJRyxpPxcfpovEKS7rfK0aQkDVcbq0kpeJgL0ShhhCgJ//fmxvlJwD+S
	9sIOE8aY9cyocR5GGcAXE0qR/e5QzhkheQcYc3PcXXX4dqmEOhnZjH+gCzVjLwQM5UyYkgQO7Ck
	c7w+j1dKGz9+WeAfMJn8F5Q68l4q2+NWz0DBbTKOlH0fvlH/BwAnc/FK7VjpDPabv7+DfNlinXJ
	6kXTZIqiUDb+qhA2Iz+hOWjwV+LVX3jmHYTtsCUDyPGmNUbFCz+zDAihPlJy23G0SDNkNlyVm5S
	bzHeuv9GJ1rH58TqWSypWmq5l05L66rWHU742yP+6TXps6r4ZLpYI4+Mm9Y0C6Nh/neriAcO1YJ
	76s2M+z9+dj0obHDCZRLBd3cW9J56pGicFhg+excIq3fYzOZc2ub/xT+dfJSz7tO4hqE4lJ5x7O
	0S2tGz1IgCKGtDw8KkSkWqFkrb9fLuaUNFJ4gtCbrSo1SrYOSxMMgy0C/Wp88fJIZS0/P/SOv3b
	reQQ/x68l+XqIosKo0YAovtkMjer3YFKFHAOUUTjcRZtMi8NVOcafo9Y1T+gB71S+DVG7I0336M
	FDQ==
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4abb3678d71mr74118403f8f.33.1796226542437;
        Wed, 02 Dec 2026 07:49:02 -0800 (PST)
Received: from localhost.localdomain ([102.105.99.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm65369373f8f.19.2026.12.02.07.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:49:02 -0800 (PST)
From: mohamedalibouhaouala@gmail.com
To: willy@infradead.org,
	jack@suse.cz,
	corbet@lwn.net
Cc: skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Subject: [PATCH v3 0/1] docs: filesystems: update filesystem type, superblock and inode documentation
Date: Wed,  2 Dec 2026 16:48:39 +0100
Message-ID: <20261202154840.26554-1-mohamedalibouhaouala@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
References: <20261124223841.45091-1-mohamedalibouhaouala@gmail.com>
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

From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>

Address review feedback and correct the initialization
description for ``file_system_type.list``.

Changes in v3:
- Document ``file_system_type.list`` as an unhashed hlist node.
  A zero-initialized node is unhashed; explicit initialization
  can use ``INIT_HLIST_NODE()``.


For context, ``list`` is an embedded ``struct hlist_node``:

```c
struct hlist_node {
    struct hlist_node *next;
    struct hlist_node **pprev;
};
```

The initialization helper is:

```c
static inline void INIT_HLIST_NODE(struct hlist_node *h)
{
    h->next = NULL;
    h->pprev = NULL;
}
```

Mohamed Ali Bouhaouala (1):
  docs: filesystems: update filesystem type, superblock and inode
    documentation

 Documentation/filesystems/vfs.rst | 181 +++++++++++++++++++++---------
 1 file changed, 130 insertions(+), 51 deletions(-)

-- 
2.43.0

