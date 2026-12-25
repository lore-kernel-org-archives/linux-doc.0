Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198508;
	b=IhevxFfHq7B/EXaRjIXuxLSRVbIsSpEAtddGoP4pTbgXb4DVlKJUF/pe7uT2YLSKhpRE
	 o4aApzPuOXZRrLHQBO78HdFULDJgFg0PdS9V3d6WAJLzSAAZg+fZ0fWGoD+U8Lmw0mDlG
	 atdVkGyS6fp9LIqUDaooeD4QEuNkvvMDUMKYEsIWn8D4WmBFYQQlxmmnDLGBZTL4rYRc7
	 apH86edGBwXu1hm/FRTpgMRlft6Kl588hn7DA+IPkrpCiRPZsXPBL1L2IX5fvN019mQ5q
	 3zEh5PmMiPkchX8fKAczGS3PrLlVDo7CQ7sfvqmKBIzD6lBMp+InlLA3BzZ+wAbTXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198508;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=fidIPycp7MIomzMSzHGXlnFVz5ytYBezqSb4zzOSPQs=;
	b=1eDWrZRE0ZVohQVqy1C/dEC8mIF4m5Btum676/rMisyRPuAUY8TRhosT7n/2RxTWMsRP
	 Pcvr6GVS0+7d/syzau3R3BLerPaP0VQoHXOnpQhjyCUl+Fzzt7/MpcjE9+jui0G1MmJ+4
	 S2hy5hNwYHQvF0v/qC5BbG1tULM68qL13bi8tF+oMIcQ85Iv0KSi97ul4kMfBj2cPUtM9
	 o7PjxmfrWy8vBa50qDfyK/o7x9yx4W4JSL+f2gSi+UiYBJuPfTcv6eymnaHo9vTQHTam/
	 OAKvKC4Xd45SFmIgFiCb/ZQZiCTWVgXTzwBghz9AnuEL+4/E56VPsmKnHCtgmGKeR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=NLljMnAB;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C2C606A31F
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 11:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=NLljMnAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=fidIPycp7MIomzMSzHGXlnFVz5ytYBezqSb4zzOSPQs=;
	b=NLljMnABT7dDErrcVO1vE1sKm5u7beMJjIelb04cLnY7YtENi5wIOQwYdD/wzq
	PdUlZscWd949QemLLrjt/w+fCBDRmaYYDBzSj4L5KwZY20kq6zKSQRg29Ur40tsC
	LTciF9YqVce5hSaZhO45c0Hu8KxBBAYWaQG1NKKGmfjG8=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD33+HSVC5rR9rqGg--.26668S2;
	Fri, 25 Dec 2026 19:34:43 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: Weijie Yuan <wy@wyuan.org>
Cc: Yikun Wei <YikunWei@126.com>,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 0/4] docs/zh_CN: Add four process translations
Date: Fri, 25 Dec 2026 19:34:42 +0800
Message-ID: <20261225113442.5-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayi6wOjUxbyNKByl@wyuan.org>
References: <20261212073757.4-1-YikunWei@126.com> <20261219053319.6-1-YikunWei@126.com> <ayi6wOjUxbyNKByl@wyuan.org>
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
X-CM-TRANSID:_____wD33+HSVC5rR9rqGg--.26668S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRLtxDDUUUU
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlBOvsWsuVNNZDAAA3O

From: Yikun Wei <YikunWei@126.com>

Hi Weijie,

Sorry for the delay; I went through all the v6 comments. v7 is out now with
these fixes:

- Added "Update the translation through commit <hash>" to the commit
  messages of 2/4, 3/4 and 4/4; 1/4 already had it.
- Moved the series description above the "Changes in vx" sections in the
  cover letter.
- Fixed the In-Reply-To message IDs of my replies so they point to the
  review emails themselves.

I also fixed the "conclusions" wording in 1/4 and the internal link in 2/4.

Thanks,
Yikun Wei

