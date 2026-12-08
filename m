Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691635;
	b=0PfzYnrHAgUP8tvDQGC3ljYyunV9tfFlIbdPBpeje7W5TjfRagd89uFS0PkeMS2YVOYG
	 tsdKaoU9wpntstYaJQtfj47mrnFlRiihk7RozqSrEErpkC0wpzFPDlM9I+swf5buqa7rE
	 mwAXb9VAFzun6SyzSTofs/uIWr83/rNW3MHgI18TKS+00/1OnftBXGdqKXbC4uQW5jpDt
	 +dD8Gtq0/rxKmHQV+L5D8IArrDAZyPp464F0F47vm6WYSZD6B4Zz+tQybXG7keAiD99d+
	 XVWNKSMneKK/pCGvIPhQvLuj4y3ROqDLa4aFVNGUjWdadzgQ1uFn9ehlS5YxOWByXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691635;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MxFsE5MWPW9hYq923Tmtyd8DjDmFs/mjW2G8TMGZSfc=;
	b=lpC4Hpe/sil9euTHszjUxGsYUQJCk/vTNru+NYm6yQKooF4xzG86ETVcQqriFiVZCTFF
	 0LsIGIk+fXp9uMApSftXDF4CMdOg9CECOxtCpqetDhLui7CvpY6t+DLls7ohJiRtZEWvh
	 BALspfFo/1/UUBsDK6HEUaA9nvKHa0clw0+UCd6PjNczFlchNGcLkOjj7R3GSdhgydafc
	 RziaKS+VYNmc143jDr0+/3z5QW4t4KYXSVNg5MDPjTk8Ny865wv15YzFhM9mDbNqcOFvp
	 XxeBvuff4mWIbNhSm/QgJlKNxc0dl3MFcYRiFstMtOwotV+GTUvzh4XmHhLK0RD3cuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+kbwIBq;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0CC606A32F
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 01:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+kbwIBq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Cc:Content-ID:Content-Description;
	bh=MxFsE5MWPW9hYq923Tmtyd8DjDmFs/mjW2G8TMGZSfc=; b=4+kbwIBqTLNXmzs/gum8CyGkqX
	QuAE6iNCN0/zXAQxFZdJuVD7lzIrXkcLLbb0QhoxUhY8/l5X6nT4/LU9+rTJkgFiKqmnBp+ckF25i
	KGO8Y6NX9+DfT68trv+bx3FfYQ2LlGce20OKYnW5QW7rvsTd8CRHrFjGxnvnFtzcKeBHVmMpR63Rl
	aUoomFXBqi+brr4/k07Wst9vkS/3PdzU1h+ry+sWQfhm+Yie4+Bla65CzukTXb3aBD7X6ScAfFayh
	9p/h4KT01DX6U7H1zVG/JQlCiO31j2q3S5qgO/ITkjHMrtPId7V6nyGDNvP8ia0em+Bb+AUgkROLv
	sakWcAuQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajZJ-00000007ss3-479L;
	Tue, 08 Dec 2026 01:00:34 +0000
Message-ID: <4b4f62b1-5036-413e-a142-3088bff8d893@infradead.org>
Date: Mon, 7 Dec 2026 17:00:33 -0800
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
To: diaa.hanna@tutamail.com, Linux Doc <linux-doc@vger.kernel.org>
References: <P8Hr5S5--F-9@tutamail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <P8Hr5S5--F-9@tutamail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 12/7/26 3:35 PM, diaa.hanna@tutamail.com wrote:
> My name is Diaa Hanna, and I am a recent Informatics Engineering graduate.  
> 
> A friend of mine, who is also an Informatics Engineer, and I are interested in contributing to the Linux kernel documentation by initiating an Arabic translation project.  
> 
> I noticed that Arabic is not currently among the available documentation translations. I would therefore like to ask about the possibility and process of establishing a new language translation.  
> 
> In particular, we would appreciate your guidance on the following questions:  
> 
> 1. Is there interest within the Linux kernel documentation community in having Arabic translations?  

I can't answer that, but we certainly do need to know the answer to
that before proceeding.

> 2. Has there been any previous effort to translate the Linux kernel documentation into Arabic? I checked the mailing list archives but could not find any previous discussions or initiatives.  

Not that I recall.

> 3. What would be the recommended approach for starting a new translation project?  
> 
> 4. Are there specific requirements or conventions regarding translation structure, terminology, and review?  

See a file that is currently being prepared for this:

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/plain/Documentation/doc-guide/translations.rst

> 5. Are there any guidelines regarding the use of AI-assisted tools in the translation process?
> 
> We understand that introducing a new language requires a long-term commitment to maintaining and updating the translations, and we would like to approach this initiative responsibly and in accordance with the project's contribution guidelines.  

Absolutely regarding commitment and users of the translated documentation.


> Thank You in advance for your time.  
> 
> Best regards,
Some of the current translators can probably help with these questions.

Thanks.
-- 
~Randy

