Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215889;
	b=BHy9YtRjH1h7aUaPu4PwB1R6VCTCGsnd/Q9fRE1tUjcEhHjxsUXgZnzXOzshRFjGszNn
	 3H86e1mG7yzZxiXdJQK99CFi4SzJivprAdrRjYu657yjawTTMlho2cZ5/8AxKcMskO6bu
	 GIXmP06Qpw6MuW5KEWtV1TOvtvd+UYiGlAFH+pdc2QzNam2J/hBwX85MMhUkg03fkAmhs
	 1quhnL4lz6pa437SvP2Nb1H7GWtCwoIvIJt2DnBxhT13ETgU5503OnnxvOmKH0V6XlloF
	 lfgq2PQnhmsebzbakA9KoVCROyzgoqo9dpBRbOW6CBu0lPNOAEHzSOf+dUprKgenWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215889;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EfFfd/XBdnkky/4C5njDJ8P9LStZaAfe1yZ30aZ5qz0=;
	b=EzwZBwhQkAW7PU78Z3uVfv+OlPRhZwcgAtjXneh4tTDkVuo20KgA95Ps1x95vAH70vYJ
	 +D1751yC/7TjBz5So/Z0iazl7F9qQELJAsM5pOBuMQEVp1FFn1I0z3WYTg6Frt4CNXVLH
	 vsCX7bsh8xZVOcQWeQ8ZBcXCW/p6p7qfJ7fFHW6DdELxwGlssIupLcokon8MepSvF/s8y
	 DqUrQLm6HnGirr/pwvu/ur06Nxd3Moau1K641lnTrl6Wroqhw3HjcQrb2KFIJhP8TyD7h
	 Sreip9kM2ykSmQ66j/PoG89lF6YBmcN4MUGwzfnQuSK71eAx34kpV6SOeBi1uUki88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=OaDMvqaF;
	arc=none smtp.remote-ip=91.218.175.8
Received: from out-8.mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F03606A33C
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 16:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F03606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=OaDMvqaF
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oMW9bYEDn6HUqVPBRY+IrSi0KKPaZ/AA45fLtCty/gM=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798215885; v=1; x=1798820685;
 b=OaDMvqaFPG85QTWnZ/mbcdTDbmf2L7lXwZ0pNJdAieoYsbYG6e3fy9iQ59Q0NjdtcEhOSpP8
 SLsvxZAynxnszz6jRB9rBl5TME8PrFb4q2hqazU/LmorMTvmLeHUnsgiYhSMzaHCju/rO/oycWZ
 q+Qgm2ZWNEOgssjkulaMAexq6BzJtiqgHwDRBAES7H1bYEPkRMGeX4Qj/Q8V5I7MwMib2X2oNeD
 fbq2/rCW4K2SyhEcrElfzCOrCBYSJkYOAYuMsO+jfTQsQ1HrY0J+niq+mULwiZkDyTd5fdwD+sv
 7BF9W7PH2Xu0vVRXCESO9Cerx/iOmXiDhiOHckhAdhUuw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5205db1dec68ead;
	Fri, 25 Dec 2026 16:24:45 +0000
X-Mizu-Trace-ID: a5205db1dec68ead
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 00:24:36 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v7 2/4] docs/zh_CN: Add deprecated translation
Message-ID: <ay6YxMQ7_7GXo5bq@wyuan.org>
References: <20261219053319.6-1-YikunWei@126.com>
 <20261225113426.6-1-YikunWei@126.com>
 <20261225113426.6-3-YikunWei@126.com>
 <ay6XqlZJNt3vqsCC@wyuan.org>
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
In-Reply-To: <ay6XqlZJNt3vqsCC@wyuan.org>

On Sat, Dec 26, 2026 at 12:19:57AM +0800, Weijie Yuan wrote:
> On Fri, Dec 25, 2026 at 07:34:24PM +0800, YikunWei wrote:
> > From: Yikun Wei <YikunWei@126.com>
> > 
> > Translate Documentation/process/deprecated.rst into Chinese.
> > 
> > Update translations/zh_CN/process/index.rst to reference the new
> > translation and drop the item from the TODOLIST.
> > 
> > Update the translation through commit 079a028d6327 ("string: Remove strncpy() from the kernel")
> > Signed-off-by: Yikun Wei <YikunWei@126.com>
> 
> There should be a blank line between "Update ..." and "Signed-off-by".
> And don't forget to properly wrap the line "Update ...", I think our
> script can handle it.

The same applies to 3/4 and 4/4, but don't have to rush to respin.

> Thanks.
> 
> > ---
> >  .../translations/zh_CN/process/deprecated.rst | 355 ++++++++++++++++++
> >  .../translations/zh_CN/process/index.rst      |   6 +-
> >  2 files changed, 360 insertions(+), 1 deletion(-)
> >  create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst
