Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710285;
	b=Ubq8YkA896eJNrGEHW0eVWGF4Kfx9PUE1V6Y2b2wEzd9pZLhCEWqwY6l9ulZ3cDOAi1k
	 X2ByK8jGIuQdVdiDuzYXlcP4KzQj0YDTzDnccVTOkSkaRUUuZZr6McBuOe0FOGzGOFzTH
	 rRync5P1OBJ1n1t3W6chgLv7F/whsigxGMuH/a8wSI9KK65A8oXJxHg0dSwpL9i7xHj3S
	 p+3wS/JTxwgLKU89pV5EFs/LcRS/6PXDNJq7tNelqSs+gZEzrgSNGWCeCyeH4UYkHkL1O
	 HqMXDep0qJj4JQMeG5r1dx5Xka4luPlsUJDfNHrD88JX3HPomKug0W2oPesxVV3PXqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710285;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NalHLUk6Wxn7NTxh3m0EYydv6evUgyD6IwLKksm8H0U=;
	b=aDzfx3mWN5LVzW0i6Y0CI4BWdQIzzn6xvVTPvZXfIFetqAbO8KlrAgvNUvLo9CNwC52W
	 xF1Y3dsixJOfqt9o53mD6784vEE5Ikzuc2Irv3ZS3IxA4xLT1RKYPbCM/JdUITmh7diR6
	 qSBaVGnYQ3pqNAaaLjw0qpz5c6BCFSJOQ8KOWaB1Q2Weuog1kytgPkNyqqsGEFqv1DNOj
	 VRbXhcdy+ddCnkr1lAgyNY8WNbkWyZtDi+UrQlgTjT2QqLuhYNQMrb9I7s5tSfNJwByOl
	 y8AtqckUs0FxGGyiDG/JH4SQEPwTlpU71ulEAxDYp4mOxP7fTIsDAfiUqEHXlWWa/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GDR9WfOx;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E32606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 06:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GDR9WfOx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=NalHLUk6Wxn7NTxh3m0EYydv6evUgyD6IwLKksm8H0U=; b=GDR9WfOxVCZrnb63Hje37L1i86
	1YuGHuZpQVETbQEu6vSqd4T8aglkibgZL8EFoEuek66LU47jIl6SXBCx6mBNHlfw5p58ujhWQfnN9
	2fqvK6fkLWR028S4Ns0NtS/YK08nW6gdU2q4UVOLQRSK95mM7ojLU02ygGPfit56UTxTG3/kmo4oa
	vflZL5v99z6DGLu71kUj+2l6+aPDzP934TC8ge7ptcSNYzxKDiJquKlE2DUucKrTMUM/yvcuJRAju
	PYJdiVcn33CBLaZCdty4voM6UlbCbVSGuWoTD5RFe5e6/z6Sce2/HCYoNa6nlQULSnbLBVUmR1jFc
	xFh81HGQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoQ7-00000008GSA-28Kk;
	Tue, 08 Dec 2026 06:11:23 +0000
Message-ID: <67c481fa-5e3a-439c-b85b-8f5d6a3e3553@infradead.org>
Date: Mon, 7 Dec 2026 22:11:23 -0800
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
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel
 Documentation
To: Weijie Yuan <wy@wyuan.org>, diaa.hanna@tutamail.com,
 Daniel Pereira <danielmaraboo@gmail.com>
Cc: Linux Doc <linux-doc@vger.kernel.org>
References: <axeWrhBivsMxdEDM@wyuan.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <axeWrhBivsMxdEDM@wyuan.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Diaa-

On 12/7/26 9:33 PM, Weijie Yuan wrote:
> Not for specific translation aspect, but in general you should know how
> the kernel community works, e.g. wrap your text to ~72 columns and so
> on.

See https://people.kernel.org/tglx/notes-about-netiquette
for more info.

-- 
~Randy

