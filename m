Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022058;
	b=D4RtmKKj+YOkdfHHI9N9Cm8stB63wNWeU8YtjqwVzoxTJmY/4ZZRoI75CBoUcf0zCXCh
	 MO1QgpJpomNRX0houa+VwN6WrLPn5ZkEesDiJeLv8dSwrBuXCA4AfspuoZTqIZq74RHGR
	 Nj/0hrsAuD7wBUhheQqm0zwjwDhd99EwFkV8gJwgqDmeCzv17Kxw6+0M6329h7gco2y4O
	 +c+DK/QhiYGPBvuhfLcP76153yDIRv8pWzCeKCQWs/QBlASYW89wyH8ejtQxZwGS8xlrz
	 hPzJPzpkHyPQUhsJOy4YgEXTK70NuDuRV5q12wEHCzxgKGH8VeO2oHLQXzYJJr+WyIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uHEvG6PCvMMjp0DO8JbHmmcaLuR+yU8S0E2jE7TqDJk=;
	b=auyhsU5qn7fIGmnzC+HMYHMJDFGf0ZnLdI6RFDvCULEsuMbXXUhkt/lv3dLr8BF2yP+R
	 cHNlUMfO1fUDCkhYBnChWI0jAbDboc6VvcdZPD/vrcRyQdgkO+2RYO0Ih3SfAKgaAdL+0
	 v1FFGQBYkGl/zXwyxPArqRFbeG1ok6V6h0yHBvJiuCvMSL0YeZ89ntRibBftOeIfGmb0c
	 JeS9aL2tVpmtuPOTxBoknyN/jAK8OEid3ZBuAtRJgjA+mtcf0o+5F2qdHjOM/0/sMv3vK
	 zDWdBKcAM3FE64jQmqndug3hGwqTSKVvNA3ZBY7zlTTNd/VV1oLdWrt6OFEZJdT+BKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=d2MwgcwG;
	arc=none smtp.remote-ip=95.215.58.244
Received: from mta1.migadu.com (out-244.mta1.migadu.com [95.215.58.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51876606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 10:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51876606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=d2MwgcwG
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TJNi0xJclABfdl6NJ/mdwopi6J99OxLCZ5mbqPF90K0=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798022055; v=1; x=1798626855;
 b=d2MwgcwG85UlbaUf4SSPXmogHi6+3gEpgeDUjSYdepIOvcJkITd5xUldB0xHrgrfYAbH7Ccy
 goH49RI8/q/tZnolv6AU63Jfmyo2RCebwldOj6bgRlN999v1r121G2bKyDZMHc8RUmkA0hPkrwZ
 SWoKN/EHwVkE9mio3DwP9zS2eQDdHkGNB02Zsieu533NaHsa8H7T+7r7jXRftoYVfZfUNvkWwCP
 7NVWjHbBfRIniPOrhqF3Bg5IcGJIhnAmyRprO0xn8WUcsKK940K6nKTkVkxTc8wn+KqXZvCCnQI
 qA8dSnV4vt8J624XqhNbVVcmgEn5nNS53+Fxg0oS6tnaQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ac5aa2d9f7b3530a;
	Wed, 23 Dec 2026 10:34:14 +0000
X-Mizu-Trace-ID: ac5aa2d9f7b3530a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 18:34:00 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	chao.liu@processmission.com
Subject: Re: [PATCH v3 1/4] docs/zh_CN: add eCryptfs encrypted keys
 translation
Message-ID: <ayujmAYqqqFGT1pb@wyuan.org>
References: <tencent_C81D77666924384E773C4C6F1CBD664C0D07@qq.com>
 <tencent_7F1F61FEE2D0369B6A64B9DF48C3C3EDBB0A@qq.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_7F1F61FEE2D0369B6A64B9DF48C3C3EDBB0A@qq.com>

On Tue, Dec 22, 2026 at 04:48:52PM +0800, Yi Dongquan wrote:
> From: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
> 
> Translate Documentation/security/keys/ecryptfs.rst into Chinese.
> Add it to the security keys index.
> 
> Update the translation through commit ff348763775e
> ("doc: Fix acronym "FEKEK" in ecryptfs").

Why there's no "Update the ..." in 2-4/4?

> OpenAI Codex was used to prepare an initial translation draft.
> The submitter reviewed and revised it and verified the HTML build.

Out of curiosity, are you consciously wrote this paragraph here, or?

I suspect agents will wrote the disclosure because of:

https://docs.kernel.org/process/generated-content.html#guidelines

while in practice we tend to like to see them being under three-dashes
and/or in the cover letter.

The disclosure is appreciated but I guess we don't want to see them in
formal changelogs, so put it in the cover letter is enough here for me.

* Only for the documentation system.

I guess we should update our how-to about this.

> Co-developed-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
> ---

i.e. put it here.

Thanks.

>  .../zh_CN/security/keys/ecryptfs.rst          | 76 +++++++++++++++++++
>  .../zh_CN/security/keys/index.rst             |  2 +-
>  2 files changed, 77 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/security/keys/ecryptfs.rst
