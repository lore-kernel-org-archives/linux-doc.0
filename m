Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658426;
	b=jQK/i+/Z+Polt51MJqQbYmlozFTAyoACriQe9zjfObsomHkaK7x7l5yRUeE1Wk/6Indb
	 +3FFMc0f2a2jaxrh9GfYR4y3KTtA/WemVLWMet66X9OWe9j/k/hhRv/mtjPV7spmPjkUv
	 v2vrMKYmcf+SbgKgf4EmhktkJu0as21D+ObGi78CoX3TafF983SuFUCRWlGgPWg6O+GC8
	 sbz504PDLEI930LIwo0fz7k5ttYm0wGQGng1fz7xJGif8bDH5W9KQ6ppf6vzTm0zSKj1e
	 leF9QCj1Q+cEosl//152Wt3/QIOARGxpVd8N9UF65vxbBIHup2uKSdNvr00df+nUBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658426;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=hfoyk1c8OxP1SuPGhkbBl3WsNVRBcWBzl2PxiqC+c/A=;
	b=LK5ObXX/wU1Fq5RCSeld2TgbLd8oDbfBvkKZQ6jG5QibleBSZeE2UnSfQlc2cvlKVU9h
	 zeiGPKK9bIj8pfh8sYkLxPMdVHVJYVVG5KB/vUQ5nzx6u2182mxJk56IsiLAPQMkGOUy0
	 1MKHJIkeJQXJ4d3K6+fCoQFAVl1s4dfu1LF2tPhCR4+jgYgcuWwPX20Np6MLtxzoYswLp
	 ZBxjzFRJBFy1Q2I0HfjwXoMdbuT+hAgMzPfBgOpqsuvYmzPQRZ+6uI3WilSYJwz8bgPqu
	 MD6/ahBIg6CVxxlBw+soa7/BpKTT7v/RIwEzdg77DVQ1/pQAAjXfymWZh80TONSbfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fbyQ+DeY;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943D4606A32D
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 05:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fbyQ+DeY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=hfoyk1c8OxP1SuPGhkbBl3WsNVRBcWBzl2PxiqC+c/A=;
	b=fbyQ+DeYayi8tvhkObfFMZWK30CTvVW41ulHiTwQEziaSfsTGfLc/6QHsuzuD7
	TO/Zq961Evb2iOcnL7tHQdvzi1PnxPrplNn4hXsbbL6vVqg51RVNQ6r/oSW2HQKa
	IoaUIwaWMlY2kVrqb+VI+T0Wi55mgFP11nzcMS4XMMK0Q=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v4IbFyZrlJ1QEw--.63785S2;
	Sat, 19 Dec 2026 13:33:15 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: Weijie Yuan <wy@wyuan.org>
Cc: Yikun Wei <YikunWei@126.com>,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v5 3/4] docs/zh_CN: Add backporting translation
Date: Sat, 19 Dec 2026 13:33:14 +0800
Message-ID: <20261219053314.6-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212073757.4-4-YikunWei@126.com>
References: <20261130103148.3774-1-YikunWei@126.com> <20261212073757.4-1-YikunWei@126.com> <20261212073757.4-4-YikunWei@126.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v4IbFyZrlJ1QEw--.63785S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF13Wry5Jw4fXFy8Ww4rKrg_yoWfuwb_Z3
	4kZF4kCw4DJF1xtFs3Cr48Jr47Zw4v9FyDArykJr9xWryjqFsxGr1kXrn2vr4jgFZ2yF15
	Ar95XFy2y3y7WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiWE_tUUUUU==
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlRwxM2smFxxt4AAA3A

From: Yikun Wei <YikunWei@126.com>

Hi Weijie,

Thanks for the review. I am glad the wording is acceptable to you now that
your earlier comments are fixed.

You are right about the rebase: Alex's docs-next has reworked
Documentation/translations/zh_CN/process/index.rst, so the series no longer
applies cleanly. I have rebased the four patches onto 28ea7058275e
(docs-next) and resolved the index conflict by adding each translated
document to the rewritten toctree, following the order of the English
Documentation/process/index.rst:

  - backporting and botching-up-ioctls under "Tools and technical guides
    for kernel developers"
  - contribution-maturity-model under "Policy guides and developer
    statements"
  - deprecated under "Other material"

Each of them is removed from the corresponding Todolist. The translation
text itself is unchanged from v5.

I will send v6 with the rebased patches.

Thanks,
Yikun Wei

