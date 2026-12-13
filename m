Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150403;
	b=DvX5lso/IX1SbardXcc3rpBvmcDSAN8pf2haQVlUzeoPkVgi41YB5LVNC7XAI9dvGjIu
	 q3epeejg6U8MXQdbSSBqc3dCo+nENu3icvPx+iqPuTT2viIqohIfXzEX9f9AfAAqEVsfA
	 +/hB0dOGNQiqP23yeS8RZTw7m6Dmdku8hxmQO1NlYfWB3Kzb/vl2SuCQEoPhLM1fShlOQ
	 vUSMVaDOBaDI9kuW+mBxgM6Girkf+drNxeq81RHaOTcOov6pkWg1dVZUs4xtrVWHnbrIT
	 w6SEBGizTyV5D1CxxzUVogyzE7WoZ9v2AvOTTHklVnqJ4Goz6BgVDeg2V8XbHM+QDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150403;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=l7fwHbOmHJp+YA5Kbpe8Zn6K+agYEfhoZPAsiStGp5c=;
	b=VSb5tQEfXpXjfb13t3V7RW81UATZVhuwqMkolANZR7f+beNJeCZvxfVFhn2vWEeFAtcN
	 6hh2LTDywfIMaDIOiO78Tfwy+EjgBwhbeNU5DqTuoBCIZ+oe7D4nnypw5Pg8jqQ3QVBR8
	 pG39UGB1g1d3LhOek0wcKGevikFK/lxUr5d2ptl1De/oovbarGVBY27unJu8ToFkFQ1OU
	 GqLACjAvIKVtGfO+xrcjmsr5rHhcDJ7n1TY73dwRuxUmEeOP3QpJwpHbx9pyZXSruMp/2
	 u2yOVk5DvAO9bQOjmU1kuhQ7gSiBZoFOWjibcuovbLTU1JnB3Qy1Xv0PrOMrJjrxobg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dbnTd4g3;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352CA606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dbnTd4g3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=l7fwHbOmHJp+YA5Kbpe8Zn6K+agYEfhoZPAsiStGp5c=;
	b=dbnTd4g33exlgHMn9JtcxGrhPLrkgYK9C106t2R5WriVtLCzgBWH9JlASt+17w
	bwynbBL2n361lq0NcOFAez/DEjp0dA3Ywvg/ro+R2VKkn6DKa4OZNUdKR2IWqz0x
	Yh8l3+jIU/HyUdvmKbcEFdTBfuyGMt2bWo+zPueXEPfoQ=
Received: from peter-desktop.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgCXtwChVh5rSWL_FA--.45613S2;
	Sun, 13 Dec 2026 16:26:10 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: Alex Shi <alexs@kernel.org>
Cc: Yikun Wei <YikunWei@126.com>,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v5 0/4] docs/zh_CN: Add four process translations
Date: Sun, 13 Dec 2026 16:26:09 +0800
Message-ID: <20261213082609.4-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212073757.4-1-YikunWei@126.com>
References: <20261130103148.3774-1-YikunWei@126.com> <20261212073757.4-1-YikunWei@126.com>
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
X-CM-TRANSID:QCkvCgCXtwChVh5rSWL_FA--.45613S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRpT5lUUUUU
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlAIgImseVqJBEwAA3H

From: Yikun Wei <YikunWei@126.com>

Hi,

You are right: v4 was never posted to the list. I prepared those changes
locally after Alex's first review, but did not send the series. I then folded
them into v5, along with the follow-up fix removing the ":翻译:" header field.

So the "Changes in v4" section in the v5 cover letter is misleading: it
describes locally prepared changes, not a version that reached the list.
Sorry for the confusion. Please treat v5 as the only version to review; it
contains all intended fixes.

Thanks,
Yikun Wei

