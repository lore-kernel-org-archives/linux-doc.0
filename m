Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761856;
	b=K04PxkaOJobzNDahBbVpdAoUCXmkKmSbbN+fXeXyImaKZDd2KEEy24nacSStFSYApIoU
	 onoXZ8aKuPoX2M1vBdswnbrNz8OUpNrY2/UB894a4IiI8hLBUzBk+mEquuunQyi+XVbng
	 b3x36QjueoNycZ4ljqk+l//Aq0SSPkUN256NREztDzfpm4l1BWEUbvlz6iHZBeGUV+LCg
	 6CH9NWW36AsNLh3PXhgbgk3IeGV1hYfraYeBKx2T35nqXnZvWw907J78oQyl/FZ/CihXK
	 anQ4yRrm85lfl+zFW3FlIO/zy6akLN6JJ60D60oV/ci0R9OBQIqXSawfY4QavC08jGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761856;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=fwtNwBM5WZhJ5hxLc6toe6eifiuj0udmq/rXK5vi5HA=;
	b=KMWj3OfJtOlrPwyzJAX8TlUgXpreOe7t5G0A4Y3ZuP7daGVmtTeqJLl4cXFKTXtfJFgA
	 BCFrL4PEICl4RfRCa1XAzktnrp5SsgGOGJl3rsBQ2eRGberE4DHBU31DZjbOH8Q3uFg9y
	 m38P4jWT4suXs/8wQdLeZD8vcluYCQH4SjiCg7j69YSVhQWuGuQPwlZEsToHMh1rlBDZt
	 t9qCI5TIFv0ya4lJKnmh4lWSS3MmKGnMOHX0Taa0XrQ7OlE6yqW5S3GOq7s/kdcD5WAQN
	 ROGEI0myUOZ2tOvKgEP0tIjVGajWUk4oIifFaNTxwFPd2nLm4Qvx7AjuLsG5PrQXH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tutamail.com;
	spf=pass smtp.mailfrom=tutamail.com;
	dkim=pass header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b="uvfqa/Cf";
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6416F606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 20:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6416F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tutamail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tutamail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=uvfqa/Cf
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id 89C001B563080
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:30:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796761854;
	s=s1; d=tutamail.com;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=fwtNwBM5WZhJ5hxLc6toe6eifiuj0udmq/rXK5vi5HA=;
	b=uvfqa/CfFLxYDemJXC25imSoQLFUsE42wKj1q8Y5kWl8epQRlMHY7cYEpMCq1Ase
	AP7z+8LFOBwz31e7klTDsZwYlRkBkp4ZRPVxG04GgH7oFeGxbFiilsDT6mdlHuGUKVY
	vcgwWMVRomD3xEO/mN57UaoHEbHkodkybQb7p9O1a+/9eIgkh9ErxFkcS9JbcyiNVET
	uJHHd5PprqUwq2zutsRzYOaL7z6M+Z0ZVikM+Ld3LyC3fg5a54Qk9XUvGXwn6yvhzgi
	NJK1X34B0QhAqFICPNnlusAhbU0Vwt7ONS1cCWRtMW2vcp3IQXl6pkGuD4DUUDN7fR+
	5ACrwzfBxQ==
Date: Tue, 8 Dec 2026 21:30:54 +0100 (CET)
From: diaa.hanna@tutamail.com
To: Jonathan Corbet <corbet@lwn.net>
Cc: Linux Doc <linux-doc@vger.kernel.org>
Message-ID: <P8MJBJV--F-9@tutamail.com>
In-Reply-To: <87ik1322sh.fsf@trenco.lwn.net>
References: <P8Hr5S5--F-9@tutamail.com> <87ik1322sh.fsf@trenco.lwn.net>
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
Content-Transfer-Encoding: quoted-printable
Feedback-ID: 01cbfbe827ca15556467cfcd75a0ea11f8136bc24c270341993a336c35ba370df0453137136799997e8094fea70d7bf96a2349278b578bbf6f9b0ee8551dde550f:013720079d519a989e805fd4a68fa667fb38541cbedf83969bdb502c32739dedfdc676d739d3af4731031ec2346372c4a2:tutamail

Hello Jon,

Becoming a contributor to the Linux kernel has been a goal of mine
for some time.

That is why I thought starting with documentation translation might
be a good entry point for me (although I am not certain whether it is).

If there are other areas, within documentation or otherwise, where
my skills could be put to better use and provide more value to the
community, I would prefer to pursue those instead.

Regarding the use of LLMs, the initial idea was suggested by
my friend. The proposal was to have an LLM produce an initial
translation of each page, which we would then review for accuracy
using open-source-licensed Arabic translation references. So the
human review aspect has already been taken into account; the plan
was never to rely on LLMs alone.

Regarding long-term commitment, we are fully aware that maintaining
translations in sync with upstream documentation is an ongoing
responsibility, not a one-time effort. We have taken this into account
from the beginning

As for the shortage of Arabic reviewers, I am not entirely sure how
this could be addressed.=C2=A0
