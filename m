Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198506;
	b=wPNxIc/LZexCZanVYWcA9vuugkMdM6Vcumk2nYoLHZotRSwV2/cx4ThLWzkStOakw2uw
	 8SNXsrtkThhc+m9GJe0PgNLfj21qQ2UxRHFA94M5cOJ4Vg7Njbh0tkN5d1/q4dSJD05Zw
	 1IPyEm3Vbiki6NMDNVTo8gLHk8E++Jf7EJJapZpryxi1tvJaLE+ytv333emN/AISeiSLa
	 gxPr3eGkHD7ZFlgLdkmXUZ0ESw+L827McRox8Nut7P2ekOuz2ov7+Ujthuse/qD/9ZD0X
	 TP0QC+/N2a3jf8b7kr97O8c/pKykt/WqEQ5xEqSa5QEAFRfY3VAXShOk0266uUT2TDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198506;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=xBsRcSvGaey18V7b8swzSRQFy97TUNvuHS32mjTapbw=;
	b=Ijfi7UgfS6o9vCoLoUYpA5V55yq9oV6c2Tq1aWPYlotuyKXuKjRIIq/TA19kEk2J+DLC
	 Jb2iFkUC6RojCh2jQ9SxS5eGMCIp9BuWzAYG8iEDKCNBN4gDaZ6ETK/pDhp/FfLmiZuGa
	 G947bNwA0OSoKB2wDfNuguX+z5HLJwKLChh2/T2Ow26wnLHQJOauRfJp06zwb2Bksspqm
	 mR4eQFVwh+FHgnWdvcDfQ4a+9Ew8a++8y6a3g6SG19Po7bwBcQdoDOKXkAlHSn9j1MffY
	 SLV2K4zJzBgfHEvgyn+86gc/UArqEQbNiVtGPGIeAf0pNsvBPN3Ny5ijQza06z9kw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=DuT5Mb2r;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A09A606A321
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A09A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=DuT5Mb2r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=xBsRcSvGaey18V7b8swzSRQFy97TUNvuHS32mjTapbw=;
	b=DuT5Mb2r+9bGA0QBmtYKgtCZ5Mx0y6UX5Ttrak6ClQg1i8sx9EgX9Vq4k1d9vI
	Rfe6oUazliP1rZeXppkFnRr5UQPnav+fr8jXy9AM5/rFMAMybVP9/MEZ7VpSZOhP
	jROUmrcQN8OnTx0woOQ/BJEK/SrFH9R+JHrzoY2hFDX8Y=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3N8DWVC5rAmT2Fg--.59038S2;
	Fri, 25 Dec 2026 19:34:47 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: Dongliang Mu <dzm91@hust.edu.cn>,
	Alex Shi <alexs@kernel.org>
Cc: Yikun Wei <YikunWei@126.com>,
	si.yanteng@linux.dev,
	wy@wyuan.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 4/4] docs/zh_CN: Add botching-up-ioctls translation
Date: Fri, 25 Dec 2026 19:34:46 +0800
Message-ID: <20261225113446.47-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <bfb3e784-2068-48fb-9e84-b5f2b4047dd6@hust.edu.cn>
References: <20261219053319.6-5-YikunWei@126.com> <bfb3e784-2068-48fb-9e84-b5f2b4047dd6@hust.edu.cn>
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
X-CM-TRANSID:_____wD3N8DWVC5rAmT2Fg--.59038S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUj5r2DUUUU
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlBewsmsuVNdZJwAA35

From: Yikun Wei <YikunWei@126.com>

Hi Dongliang,

Added in v7: the commit message of 4/4 now ends with the
"Update the translation through commit d56b699d76d1" line, and the same
line was added to 2/4 and 3/4 as you asked.

Thanks for the reviews,
Yikun Wei

