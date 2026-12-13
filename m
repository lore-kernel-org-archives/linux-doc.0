Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187907;
	b=z64DcHFzl4oRoDlGEnoE45S8zikVEpCci5M5ZQc8V3eHHsVp1cJcpLv2ZQnj5NxKFdwY
	 16Yvf5VZYf02x7FyCFF5Bbgxzek3OWFM4sGzsCBO3DwGisAfQ7r3VoUBhQ6cwHPcfo/Ns
	 1It3UK499/ABF35n2LwFQCkqEkSZ7w8s0DR+WS3Sarm5m/iVAtg/aSwkbQSpMDb8BqzhK
	 e5bD5HfEsDFGctPtLBJIIQsxPf/EvwhH/UpmgkHweh5OlRN1vEZusvszzVR/hF6lriwTQ
	 ZvhoKndM+IIrqvIINwRSu8hHKnD9AdJiuspA++UnYK7h3j+sj8S331Gb5RdAAKueItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187907;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=q71Krzgh197E5F2Im0VACxxZkB7+o3Hmfba6qUGNTBg=;
	b=MDRizXZMXpm7EVjTMuxHswpzakbfzwNAk6Q6dHlHrn0G/hYAhGdHgIVPIJqou75wMeQ8
	 +59fvtnH6pSZBubCOTbe1GyARWJqgaGuUg80V8rX20fNHiBkm2t2qZeYXQNqNJjivuqu7
	 /ABYoAvLf5ItFCGjXSSFwfpPFf+Jh3BULr3PcsgNw/9IqZydhGgAMsuyIyPOE8iXhXx1A
	 E3fRIsueGsLxBXKQJKz/x8MT1EzZDN1Gr+It1uTsl2+TwJHgyhtNVHmclZO8j9RwHkUSQ
	 fmJmswMl6tJcPUs+bUp5cV2h6p174LztIRPbSNdBIjh0oPMdxQedYUd7Rf1BOv7s27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tutamail.com;
	spf=pass smtp.mailfrom=tutamail.com;
	dkim=pass header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=bMPidPPV;
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07229606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07229606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tutamail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tutamail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=bMPidPPV
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id 35CFF1B891948
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 19:51:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797187905;
	s=s1; d=tutamail.com;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=q71Krzgh197E5F2Im0VACxxZkB7+o3Hmfba6qUGNTBg=;
	b=bMPidPPV8i7DQr65QgdqgYX7w9prkOrG5giHA3ZMgffFmqVEAOPDS+8UXdm1Ne27
	Jzs1BjrqOwbNBWW6usJtZaTynt6XYz0Px61VSTCDP21YgljnJS+mZVHalD7USWRWJBk
	DLZ2VDHnwoBdk9owFOSr6RFDji72Mbyrg0GQupSOOhl4Ue3JbpgU2TyehGDJIeL76X0
	6umgOtt/z90AfCT4lcqrgwcp8mFREV8ZbXq3jismam9oQHUSAoymTSOc7wfpBdd/EyY
	kPKGR6qjGiWrAGXUaR12MyafJoQAv4jJV4BP9OYGR3VjLD6bHE/iBAL4g9iAALbyJf+
	pykaVyOsIQ==
Date: Sun, 13 Dec 2026 19:51:45 +0100 (CET)
From: diaa.hanna@tutamail.com
To: Jonathan Corbet <corbet@lwn.net>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Linux Doc <linux-doc@vger.kernel.org>,
	Mostafa Saleh <smostafa@google.com>
Message-ID: <P8kjiec--R-9@tutamail.com>
In-Reply-To: <87h5ghxbvt.fsf@trenco.lwn.net>
References: <P8Hr5S5--F-9@tutamail.com> <87ik1322sh.fsf@trenco.lwn.net> <P8MJBJV--F-9@tutamail.com> <20261213163629.3947803-1-fuad.tabba@linux.dev> <P8kfd-9--F-9@tutamail.com> <87h5ghxbvt.fsf@trenco.lwn.net>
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



Noted, thank you!



