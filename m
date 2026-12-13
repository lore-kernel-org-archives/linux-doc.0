Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186836;
	b=gZjfq4W4Q4GEePVGHWJfsKB98Jex4ivsh3+D6P2NGzO1Y4Y0Cx2Yq5STOiAjf6qv6Joz
	 KyTXF5qVp5XZf8bFlYhOqYKMe4+QMkglZ4OYNsKm7k6JK3usJQSi5oy1TzldPiGipylIB
	 aRI1hW7Xn2DuJgSWlOKOgRkbmUOXbYlDQLNaHSL2mqHcXHAgu4mFXAdIEaxIsKf6f/lqx
	 SUBL1oVU8h1Td/QX3vnozOkhrerpco81jITkOaCBIGfEzPr1RwQebfiMAaV7UP3D40Adj
	 TlY0/q9iXRqhQJTKtVvpVE5hNjCn7hJTHYiZzIyrygefKcdad5nqYVoQsPsCjjsollg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186836;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=FnBQ8iMrkpbwEdiPOOLbeb81EzociNNAjsewaLK0Zos=;
	b=AfwF2a5ErcnHw59mrX6AFVA1ICsy0nJUj6973LV8k4dqz15Ed4lZBITfRyVTQXzBPQzs
	 t9toxAjQJNfHb3fNSOgjN2vY093jYuEBpv8qAwbkpR8U1xLsSAVlTZNvU1OkxBevtpgGW
	 JajMJaeuaYm9UfwDZkIbFCXDeznUSAtu/GFcf5fCYJT3kFZjBK9qM3BAavW5lvp55rMX+
	 uK0Vwca26dDlKPE0MUgz2qT33wHXQ+9Q9+y7qCPZEJxGBDEFuA/LCy9Ld7slbSwkEpgh6
	 TUIloO7mANYdiBcw5f1OlJYFU9RsfSSp6nnbvp95ymEn1AgP+tnGi+Gj5iBop1FDU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tutamail.com;
	spf=pass smtp.mailfrom=tutamail.com;
	dkim=pass header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=EEzPbvbP;
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A325606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A325606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tutamail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tutamail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=EEzPbvbP
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id C8DF11B88FEB0
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 19:33:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797186833;
	s=s1; d=tutamail.com;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=FnBQ8iMrkpbwEdiPOOLbeb81EzociNNAjsewaLK0Zos=;
	b=EEzPbvbPDHmaZj+Kv2ikEM3h1fVUntKvO13oDV3EmtkZuLmKZbW+WP4LUai48qz/
	KlpZdhXTwEtLDoaZSrBXcuSeEkdD1QxappD7INI55EjbE0Q/Yvl+P51+KiaUo6RBt/z
	llaK2hVL6SI/6W15m051EepBzlVQbE2BYkmGqBkELnlZ4mTTjDxGrgPt/3wWnNywd1u
	f2fsZMJc9wnCM0NgeyFgeFMZj4qfzw3f/wyfUJuGZOEANGLXMMsYpynEDfHbUKKyScN
	4C55o/P/tbiw7JQo+Wsq9nwUhHFewx+mwivjTIsiBHAyDAaKgCnLLGjFMGHmvq+bi+W
	5hVZ+7sB1A==
Date: Sun, 13 Dec 2026 19:33:53 +0100 (CET)
From: diaa.hanna@tutamail.com
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, Linux Doc <linux-doc@vger.kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Message-ID: <P8kfd-9--F-9@tutamail.com>
In-Reply-To: <20261213163629.3947803-1-fuad.tabba@linux.dev>
References: <P8Hr5S5--F-9@tutamail.com> <87ik1322sh.fsf@trenco.lwn.net> <P8MJBJV--F-9@tutamail.com> <20261213163629.3947803-1-fuad.tabba@linux.dev>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel
 Documentation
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
Content-Transfer-Encoding: 7bit
Feedback-ID: 01cbfbe827ca15556467cfcd75a0ea11f8136bc24c270341993a336c35ba370df0453137136799997e8094fea70d7bf96a2349278b578bbf6f9b0ee8551dde550f:013720079d519a989e805fd4a68fa667fb38541cbedf83969bdb502c32739dedfdc676d739d3af4731031ec2346372c4a2:tutamail

Hello!

Yes, please CC me. I would be happy to review it. Also, could you
please CC Taim Kellizy (taimkellizy@gmail.com)? He is an excellent
translator and the same friend I mentioned in my original email,
whom I am currently working with.

Are you open to collaboration on the Arabic translation? I have been
working on translating the eBPF documentation, as it is the area
I am most familiar with, and therefore more comfortable with its
terminology and translations.

Also, could you point me towards some resources where I can learn
more about the kernel development cycle? I understand that there are
specific times during the cycle when it is best to submit changes and
patches, but since I am new to the community, my knowledge is still
limited. I would love to learn more about it.

Thanks.

