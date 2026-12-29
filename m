Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560322;
	b=FFvyVlTbyTaf+pGNYV3PRPHZb+hENJlaF+l/RAUNAiRWEcQUFkCg3FfHfXwEQtkc9VAd
	 0BMUf76ENEtnEwoM0/va68PxI5as0wFQLzMPnelgRtf/RxWl/aQrrj7ULIoWClFuIGvgH
	 9uwZD/WPM5cWSI8FRJkSUz7n2yPJ577qNmvzbsv7EkiNENI2aYDxus5v4x0Iew0eHXLsv
	 P9hSwnMXdmhIu5rGsCRPr4i5glodTE0wgOVOfwa4l5I8neVS/28S2HP/K2Y8qdCZsKBfN
	 qF44W8iXFYbroOeBY9gE1ZkB/Hei2dVGOzHgnlDZQ8EKV8eQiNcHiU64ejS7Mvwcg8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560322;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=jMmbf83OvA0RehyLGLvunE71NExIcMQt2HDdrJlokgY=;
	b=cjL4xCbttq13FDYqjKspsogMcc55Nve6CifAvRpARy/BBiGOzRTXnLmbNIEPRYUeirlx
	 gzpbAIHhkZ+EARVO9mvCxAgrIrfdNuXr+kQFaQtVAGy6Ka5CG+hC0We0BMjdqfwHkHy7K
	 wOuC0UZ0cxKjpQ+TLsR6jrZMs8j3Rbh++Dn2Cz2mwNDkM7gmvSq+NjVAVJWkXjl9eVKFF
	 uwy0D5I3EgMXCMvmMrmf645AHeLGvQvewLcevQWC647NO+0LYePCBptc0lIVg2ddh3Fxv
	 yo2iIJk6HDXiLwDmx8V0F7TDsMLIZR9C8EVD8Iaknx85Q0t6iUQ7YCNObjaBnSW6EHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=LjLtqZs8;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C108606A335
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 16:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C108606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=LjLtqZs8
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 5AB584091D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1798560320; bh=jMmbf83OvA0RehyLGLvunE71NExIcMQt2HDdrJlokgY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=LjLtqZs8B9ns30AxQKQNetX4dLBwgHbiywawI44GTebdXpPbduYFSl/zTkSLxMtB7
	 0A/hH4mXC3MbFWjc+HaPIaEMf4MiLHPq6Udwk1p0cKOyXG8amPJzJ43LUqL8OBwMLS
	 obEtgBRm5UDb7iwqLLr4jY9L5VY4Y9pmwTVUITnN04JDDVm10RJkUXn1UH5ctADKUK
	 Cadh4abt9bt/XA33GCMs4Zu97Ev+P7vIwg1ZdMzFxMUKgSI/j3BgDYrJacPg7fSIeb
	 Xdh1Rrgb41E/cf+hu3pMe1JkMSUGwPnXGpIzVgTD+gnHQTn/+ejF9uKifzd6Nk/fML
	 p1FTve4iBIX5g==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 5AB584091D;
	Tue, 29 Dec 2026 16:05:20 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Eric Biggers <ebiggers@kernel.org>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Subject: Re: Acceptance criteria for documentation translations
In-Reply-To: <20261228235326.GM2550@sol>
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol>
Date: Tue, 29 Dec 2026 09:05:19 -0700
Message-ID: <87cxqk3we8.fsf@trenco.lwn.net>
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

Eric Biggers <ebiggers@kernel.org> writes:

> I think translations only belong in-tree if:
>
> - They are maintained by real people at a higher quality than machine
>   translations.
>
> - They are kept up-to-date for every kernel release (since documentation
>   changes fast, and out-of-date docs are actively harmful).

That is an awfully high bar, given that the English documentation is not
maintained to such a standard.  We have a *lot* of outdated stuff there.

> - There is a clear and effective policy that regular kernel patches only
>   update the authoritative English copy, leaving
>   Documentation/translations/ strictly to the translation maintainers.
>
>   (Maybe that's already the policy.  However, in practice lots of
>   patches update both the original and translations.  Clearly, people
>   are spending time on it anyway.)

There is certainly no *requirement* that patches update the
translations.  It is not often that people do, but I don't see a reason
to tell them not to if they want to...?

> It's a very high bar, especially considering how good machine
> translations have gotten.  I'm not sure the existing translations meet
> it, let alone new ones being submitted with LLM assistance.

A good translation project, among other things, tries to maintain a
consistent set of technical terms; machine translations can be much more
variable in this regard.  I do think that the best translation projects
bring value.  Having translated process documentation in particular
(which is where these projects normally start) is, I think, a way of
bringing people into our community and letting them know that they are
welcome.

jon
