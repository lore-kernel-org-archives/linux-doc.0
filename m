Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863979;
	b=xC/QdpCLIAHT5k04Y6OymjldJ5Knh+QHi0ZgT53yZyUMK6dCaqqai8pDvw+1RrbLaBVZ
	 hK7nrhKU3S79ZkyDNPIZQMBsio26UgIQGEzAHBnblBhSthkCzT++e1x3OVHon/bvz+xok
	 DX53W63t2W7Be/9IHRsxLdXDNOSDju2sHMTRTX4trPCG1OhCOKv9pAhuoe+BT50H5PD+W
	 wNnO8vLRkvPZlFkRqAtJqbGq/1Hg+zmz1b1u8LQqf4NbVGlw6WbOKSK8H7n1eNaj+kCTY
	 kQfgcNbX8L3JDy22aBu0dCC4XfasaoDraFskadKiBWGx1Iy6YgMg1PLSwTXijAUUwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863979;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JU0k/sZPTfzT5bx3Fpai9FQ2geftBNgB56RowdPhsCA=;
	b=xRg+Ib1+GN0uuHeU1t48k0F3RMXZf+sC0jTwCFp+2RiMh0BHIuENLlSmKeQvT2zct63y
	 AwAbtJFzxi+DGWpDv7/wZ35V6jiwRecZzAPrN8ePbg/y6YrWC+zPq++wdVo2GNyhC4BmL
	 xDXva8lAw22Q1j+ptkr8uA6hMJG7405m3j/CVcQKrr5kIwL9vvMIjdYHfw/sYFKCLOMr/
	 B79pDNYh18E9WSIO2Ay21XRHB3neRpmliVFrAUhnTYF0YqYB3Ri/ZjRzaSNBRSz3fxpvi
	 yCK06F0601YevWrW/qqyAc3SG0nW/65NEq4XuSEY9wi2FVgUW+Gc+gKOPFxIE/JCqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sPBOpXXy;
	arc=none smtp.remote-ip=95.215.58.135
Received: from mta1.migadu.com (out-135.mta1.migadu.com [95.215.58.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC140606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 14:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC140606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sPBOpXXy
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BVbrfxKU5N4VH7BfYeipJB6y8/19XSDMnldAXSvsDLk=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797863976; v=1; x=1798468776;
 b=sPBOpXXyaHVqZMimcUDn6iWKrQqyhL1oU6CGY5x8esCF188PCi/8Wpk+2UquVD60mq32LAul
 zo84mtWwqo16Q8BGg8h+Jm491x4ubptp9ibVpRXtBEhezU22jtdXO7yRrgKRqVA8VTduBZe0Ap8
 54KA0TnAjxGyKC92bS74BXPf8r2nHVygsE2G7no4RLdRCtQXQHwQL7BLvvspAsd+Q0lUwINBGzj
 1oR8OhqEj37K1k4Q4dhyVnCMGqQtm5+aBuMXAzz0rbqHunFI95yNHrmmDE6Han35FsdvDzULquK
 JHkeVtLIMZqxIB4lEY4fOwjr/IBtcXfV3A0KZnOvOdZUQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd717f5fff49ef39;
	Mon, 21 Dec 2026 14:39:36 +0000
X-Mizu-Trace-ID: bd717f5fff49ef39
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 22:39:32 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: linux-doc@vger.kernel.org, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, chao.liu@processmission.com
Subject: Re: [PATCH 0/4] docs/zh_CN: translate key management documentation
Message-ID: <ayk6JMxbSZ0D58Ke@wyuan.org>
References: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
 <tencent_2706883B82F40D5C91BB3F261A8E6C339606@qq.com>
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
In-Reply-To: <tencent_2706883B82F40D5C91BB3F261A8E6C339606@qq.com>

On Mon, Dec 21, 2026 at 03:42:03PM +0800, Yi Dongquan wrote:
> Hi all,
> 
> My email provider rewrote the outgoing Message-ID headers without
> updating the In-Reply-To references. As a result, the four patches
> were archived separately from the cover letter.

Thanks for pointing that. Very glad to hear the author point out this
problem himself. If you can not avoid using qq.com, you may want to take
a look at my workaround.

https://lore.kernel.org/all/ayN0FSBDQwk99ZFP@wyuan.org/

> Here are the archived patches, in order:
> 
> 1. eCryptfs encrypted keys translation
> https://lore.kernel.org/all/tencent_03380ECD711A49EED3D2DC705BEE41986008@qq.com/
> 
> 2. Keys core documentation
> https://lore.kernel.org/all/tencent_4A26E904384D77214C641CBB666A0D41F707@qq.com/
> 
> 3. Key request documentation
> https://lore.kernel.org/all/tencent_172CEE05D237708CEEA098193831CDE31A08@qq.com/
> 
> 4. Trusted and encrypted keys documentation
> https://lore.kernel.org/all/tencent_173EF724E96BB83DF74C4C099C80E6738D07@qq.com/
> 
> Sorry for the threading issue, and thank you for your review.

However, "b4" is not happy with current situation. I tried two or three
ways, seems that there's no way to make "b4 am/shazam" work ideally.
Now I'm going to do this manually ;-).

Thanks.
