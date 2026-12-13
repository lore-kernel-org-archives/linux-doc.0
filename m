Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187230;
	b=SxGpZqd9+KTnAflviYJAz+Dh81tM41R1ye5RY012rG3nhSJjfF0lkrMPbQF7wSA4wWSI
	 uwb2x3Q0r/tn3A9kTrndJajmoAI1GpzXGZNlAe2DlLg8N+OcgAgbyxFZfH30OlgPbtWEt
	 FNbxoR6PhjC3Z2bnvyIqwpLtp0O4J6uP0A9sIUUPu2xrJu/Y/pqORrL9l6dZIWfrmzB/i
	 dyTrrNN83eEPxpXVXwImlPeOBBAlIQUjh22ZMTNnSzo/FnDOv+RGrtsQCtEDVBs1XoXXO
	 hPBjzAKFoM/cQvxFCDgrqXySQzpb5Hg8q1Jnpd8ZgDiJMhl+taQ+B+WXH2QYkCej+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187230;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ceRzfER3kLSz/dyKEdkIuimjxJQQbkuyQxMmafUuBSI=;
	b=LW/mv2S9rASuW7A+N2hLmM+clvW6T7bXjZELtDS+4OdeFjlNN0nbeQjfMbzv+3wZgMfT
	 ahsFKdM1pb36suBnQkcRF9bEGduIruuVWUlf/rLs3DsdWxzm1KKpFDJ9BAGgRJErpNrK9
	 ns/DfvEZL+IWlO/caFv77u3+zrjz3T3hkV7ra3e7UOxkbUbPHLKx5fmlaafMbqryTKo7p
	 6UxcursZqxs3eUZ4kkBQUTA547iTnljmeyCmsp6thSC87Z6SzezAWczgK4zTmZT4VHtPb
	 CUqif4LWpfAbCiPW2RGIvGwQmP6liJDPUyQM9JDNb8NRqL4AefsqLiKKXQJ3YlhuPpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=DJI6KuTx;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF6B606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF6B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=DJI6KuTx
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 64D064065D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797187223; bh=ceRzfER3kLSz/dyKEdkIuimjxJQQbkuyQxMmafUuBSI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=DJI6KuTxFNEqlaCDS5SaDQDmgUml74dT35U2A3v/jgwfa6+QtxNLnCe+hTOS6HfsH
	 Fbrn0zGEh4pYKaFh4n8qoUuNC6bnBvkQPHpQD0atgWVsNZqurStObmXdsEG+lJpue5
	 6PewnyRoaj2GZpIJSZTct9g+jUogibdrAk/UzXng/cQnkWZcHMkmNrGZdHKoCdJlHZ
	 z/pjPMSK4QA9LdbdWKny66PdZp6g2J4ayqMbj75brW7hAF/ljXkz6eRytGrH1jx0FW
	 +W+/XLhs74ouOI7QkC2oZLwbPYfXbX/w25Z5OxwAvQ0l4271snRaRyeK7/nuUHbH2Y
	 9vPzAqlYn6fsQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 64D064065D;
	Sun, 13 Dec 2026 18:40:23 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: diaa.hanna@tutamail.com, Fuad Tabba <fuad.tabba@linux.dev>
Cc: Linux Doc <linux-doc@vger.kernel.org>, Mostafa Saleh
 <smostafa@google.com>, Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel
 Documentation
In-Reply-To: <P8kfd-9--F-9@tutamail.com>
References: <P8Hr5S5--F-9@tutamail.com> <87ik1322sh.fsf@trenco.lwn.net>
 <P8MJBJV--F-9@tutamail.com>
 <20261213163629.3947803-1-fuad.tabba@linux.dev>
 <P8kfd-9--F-9@tutamail.com>
Date: Sun, 13 Dec 2026 11:40:22 -0700
Message-ID: <87h5ghxbvt.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

diaa.hanna@tutamail.com writes:

> Also, could you point me towards some resources where I can learn
> more about the kernel development cycle? I understand that there are
> specific times during the cycle when it is best to submit changes and
> patches, but since I am new to the community, my knowledge is still
> limited. I would love to learn more about it.

If you want to translate the kernel documentation, it's not a terrible
idea to start by reading it.  In particular, Documentation/process has
answers to questions like that.

Thanks,

jon
