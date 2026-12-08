Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708023;
	b=Vo07Cp0s26ikgVofrWRIpnonVgteeME0NKChsjzw+Gr6UEcNkDM2Ozjgw3rbsdLRcbOl
	 BPUvMKMena7jtr1GT0BDL6rGUmUM1x1iAfeTQFxthL4Fpazn8toSTAh6cCT5CU+eKAXRH
	 fx9oRvlUkROZBfEJDOaRp54IkfLKuPJA54i8noBJLrDNr+3G5T6FV/fiCjlZXwpy6t5sf
	 RiNv+zSChVCqTfv90kHlEZ8HfTV62EcjzXUpqSE2ktA8jZvpuIFqgBone5cj8VsuX0u75
	 dTcn1Tvyci8NQeKIinQoJrX6zr6WrW3JTi0nEOQhs0fkFuw2SjWdYGmvgei0lDgD70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708023;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=NEk+SsO1CchbeENcfntVdzLZuL1ymyGNNsJjIv+TRMM=;
	b=0SRlaHhCszs9InEXuW44yezDKb+H9Wzvn+cDBj1Tsd5c3vPkl34e6xLBejsx3OTLuzAc
	 p/0Q/0npWVekTRC1nFT85+V5f8ul8OgBOtMlRAlXCSKaweP4m42z7f5J5P4WKnK5VI7t6
	 iPFR7KMCAsofRenY13l4grkftT3cZpBwFU99u90JOoahc0F5yvDQKc9TvRxC7oTwtDbPV
	 wa9cZ+Xr7H/HeUZLRmshARwdYmCr+nMN7PUuRV5IfgHtz77Qs5s6vBOSvOsHAHhDswV8L
	 Zwrs4K63qdTmc5Ei2a0XjiGpmj6L0obj/uyXkvgLXfMkPA//+PuKXSMz4dQYHTVCnYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=b6jQCOUe;
	arc=none smtp.remote-ip=95.215.58.95
Received: from mta1.migadu.com (out-95.mta1.migadu.com [95.215.58.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72EE606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 05:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=b6jQCOUe
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=K2nuttsHHsi/O6YjKvGil9gohN1003Z9D4NUgQbyEQM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796708020; v=1; x=1797312820;
 b=b6jQCOUegYZ7Bk5sORqRxRL0FC0GaCqZv5bH2BPZaBrryfIDkntseWgDdJDQo8hIgyIXIl6W
 Zmc6LAauxik3kOcvfJ3yhJU6WyOJ66000fUXEEzg1XJc7EnqOLTGayERm4izbuo6gUg92Lvh6DH
 h3bNrqLWVyPID2XaAqAaEVUTCQ00DBoDs99LwrEDOIVnZM1HRAnUVw2RrFahJ3E/OCRflS9h4Bm
 eiUJpPh/m9CzkNxGSwzU0GLJs6B1XUL+d9OKm2M9QUmN1pL3TBhhrJP2+hgPHMNSvtQqOoKEQoS
 tsixd3DBdsE9TELarglOpN0IBnF1xMPRnU9LfwdHRjK2w==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1616c31968dc4e21;
	Tue, 08 Dec 2026 05:33:40 +0000
X-Mizu-Trace-ID: 1616c31968dc4e21
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 13:33:34 +0800
From: Weijie Yuan <wy@wyuan.org>
To: diaa.hanna@tutamail.com, Randy Dunlap <rdunlap@infradead.org>,
	Daniel Pereira <danielmaraboo@gmail.com>
Cc: Linux Doc <linux-doc@vger.kernel.org>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel
 Documentation
Message-ID: <axeWrhBivsMxdEDM@wyuan.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <P8Hr5S5--F-9@tutamail.com>

+ Daniel Pereira

On Mon, Dec 07, 2026 at 05:00:33PM -0800, Randy Dunlap wrote:
> Some of the current translators can probably help with these
> questions.

Thanks, although I've only been there for ~half a year.

On Tue, Dec 08, 2026 at 12:35:21AM +0100, diaa.hanna@tutamail.com wrote:
> My name is Diaa Hanna, and I am a recent Informatics Engineering
> graduate.
> 
> A friend of mine, who is also an Informatics Engineer, and I are
> interested in contributing to the Linux kernel documentation by
> initiating an Arabic translation project.
> 
> I noticed that Arabic is not currently among the available
> documentation translations. I would therefore like to ask about the
> possibility and process of establishing a new language translation.  
> 
> In particular, we would appreciate your guidance on the following
> questions:
> 
> 1. Is there interest within the Linux kernel documentation community
> in having Arabic translations?

Dunno, but maybe you could take a look at Jon's talk to get to know
what's the current status of our translations first.

https://youtu.be/JXtx_zOHFgo?t=1904

Our current proposal for Traditional Chinese:

https://lore.kernel.org/linux-doc/amcZ5SI3-Hzw4HkJ@wyuan.org/

> 2. Has there been any previous effort to translate the Linux kernel
> documentation into Arabic? I checked the mailing list archives but
> could not find any previous discussions or initiatives.

Perhaps no.

> 3. What would be the recommended approach for starting a new
> translation project?

Not for specific translation aspect, but in general you should know how
the kernel community works, e.g. wrap your text to ~72 columns and so
on.

> 4. Are there specific requirements or conventions regarding
> translation structure, terminology, and review?

Ditto as Randy answered.

> 5. Are there any guidelines regarding the use of AI-assisted tools in
> the translation process?

I don't know other lauguages, but currently on Chinese side, AI-assisted
tools is okay, but have to make sure that you know what's going on. Our
work is mainly based on trust.

> We understand that introducing a new language requires a long-term
> commitment to maintaining and updating the translations, and we would
> like to approach this initiative responsibly and in accordance with
> the project's contribution guidelines.

So this has kind of taken the conversation a little further.

Just as I wrote in my proposal above, I place greater emphasis on
quality and timeliness rather than quantity. In short, our goal is to be
able to synchronize the main reading content within one cycle after each
official release. To be objective, the task is not that easy. And again,
I don't know other languages, just only on Tranditional Chinese side.

Off-topic:

And while I don't know what's Jon's idea, I feel like we could take a
look at how Git manages their l10n work: a coordinator that coordinates
all l10n work and just send a PR to Junio before each release. (But hey,
I know our workflow is not the same with Git.) I think Jon is already
very busy now. I do not want to burden him with tracking down these l10n
things. I haven't had the chance to come up with a better workflow yet,
because there are many related factors to consider. Maybe we can discuss
this matter in another thread. (Daniel, I know you are in Git l10n team,
perhaps you could offer some good suggestions, thanks.)

Thanks.
