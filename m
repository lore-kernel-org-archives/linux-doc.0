Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768704;
	b=hUTG1taFPXZDNdc952e4eeT38GrbS5RwtTxDYDVkIYnDoDPFEvVv0RpKWyVjvVkr5n96
	 jTPsgL3aIauvEdQrEPbkYuR9nGiWU0PDLJ7qsEtlQIvkGQSTt+njABPYVyaVcrdCJL/Hq
	 o2dm+BFA6Npe8Y09Wxk0p1Kw8vp6/E0gBYA8NUrBw6VHwGggJTYv++zez/khftXUQLYBV
	 PcO3AEwWyh6vxVJsel7WqcEzZTGY9P+HXrLb3Vzr+005CR44V2z4Y/a9fjv7GZgsf496X
	 of+c3/wMdohFUEEbJe/3R4R5Jb8QR/WY7NnPz5iFMNpLikpTIdktlYTXBfnhTAXVGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768704;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=h/jvoo2iQM9eb8OWk+vn88slRFm3N0EH2CPxHyRv8oo=;
	b=GbyQ6obT3rBeGor7bzOrLFJ94OLpREPuesmcN0zEuNogJyKLum9UbGMxhb70STOd0AMR
	 IFOpB6rxTnGGXu1BEwXrnvnTOhbNotXFRkoLjELuLpQjbTJbW+R1FEjmLjWX/sfL+3yb7
	 ytNymdGDnqA/38IiDaXUA1TKojviiwUGiCn6PW2VlDngKA9LrxHU8Mc18/QKNnZOFgpFn
	 fLWmJLpx86gzrAAcf48MWiK4ngCV7++US6dfuAst9qN3Yo3y4R49yJbC/8kKBQVr++p4P
	 41ASb7BN3UVhcpsTOohqFPtEpNhEnIxtFsIbSIooEb8Hq3APpK+xp5Rifd9PGveysZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WawGZ359;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9ABE606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 22:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9ABE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WawGZ359
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=h/jvoo2iQM9eb8OWk+vn88slRFm3N0EH2CPxHyRv8oo=; b=WawGZ359TGFRZ39d0JvuHo3Ve6
	ua3iQbHpJaDa9YQhOLiBafKdzj3wB7ybM5iWFgv4XSn5T5dykcXzG6LBKvFkWrgIbah1mcz+VBA/R
	TfXcAORKIDlHa1cSB7bjs97CSAsER3ZVUsfYLRO8ST8duclVMrJd1ZWpIrui1u+acbXxxFMDSynL3
	AHkHpYvTbjIBr/RwRGUb20wuiP8oJQ+HivkBGG4sASfYh31r1YEhSmKJ+ndPx4KaaUNLm6BL1Uf9C
	AgdjoXmbhvvwIYSkuHhOOex4+ei475a9UEBu8HLEywXCQUg1TORQ+75jMD4g7nhrniITrOJ9qoosN
	gb8sOd6A==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3cG-0000000AUwr-45fS;
	Tue, 08 Dec 2026 22:24:57 +0000
Message-ID: <3c8dd376-10e3-4d21-a129-d58c3abb09e9@infradead.org>
Date: Tue, 8 Dec 2026 14:24:55 -0800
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
To: diaa.hanna@tutamail.com
Cc: Weijie Yuan <wy@wyuan.org>, Daniel Pereira <danielmaraboo@gmail.com>,
 Linux Doc <linux-doc@vger.kernel.org>
References: <P8Hr5S5--F-9@tutamail.com> <axeWrhBivsMxdEDM@wyuan.org>
 <67c481fa-5e3a-439c-b85b-8f5d6a3e3553@infradead.org>
 <P8MCuak--F-9@tutamail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <P8MCuak--F-9@tutamail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/8/26 11:53 AM, diaa.hanna@tutamail.com wrote:
> Hello Randy,
> 
> Thank you for the reference. I apologize if my previous email did
> not follow the usual mailing-list conventions.
> 
> As you can probably tell, I am new to the Linux kernel mailing-list
> culture and still learning its etiquette.
> 
> Was there anything else in my original email that I should correct
> or be aware of, apart from line wrapping?  (80 char rule)

No, I just thought that you might as well a full list of netiquette.

-- 
~Randy

