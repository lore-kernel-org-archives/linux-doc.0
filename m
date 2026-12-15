Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343267;
	b=XSkqf7SaQACpnD3hgE2dCxdUwhR1y8FFXuCUIzD3rH9NS/qRA/5Ld8XKkfBFSPefum5A
	 Xb6jvfNq9rJtSPIXrKXF3Erx59A5lrJJtVBtHwBKM7L0pwKyXKdfTm+VdMTyKs3CDnTBt
	 PcUzVlkUntI6sVowocLwXAjR5kcDscF9IycDjQsyMvC8gM3jttkXmgelpZ0DYVo8Op0EB
	 KOpZBb41T2OJ7W/k7X5AFcp4Lo8/c4hZj9/zEtmQeZ+qe5SCnEWTaWeG0y7Qfsiqzfy5/
	 KQrEe6gPHnqIRgxziYGzwQfmLJYgn0tBMXeNT3xaDqjQGcpvw3HGwZBQ0pk1ZCRI8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343267;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
	b=CqBPw7wVIQjl1JuaVQWFxJ9chkHDTOs54sHhkQXx6EBkAQmqpopLL7GSs0XK2RdSA+El
	 YBzmEbR3XE2/WPJf/SNGZtnfBa4dGecKIHbZB/agm2G+bjYE6aTmNDl+ZPtJOHozzBULP
	 BUz+zMpKD49J/jDv32GafnsekZ6NSj/Q+f7yEZUcSdvchKF7wqa1y7CKJAqWqugWtRUYz
	 JOp1K79MVMmOgHGvMr8fDjMAoehNV7kt96KIdRoiWk2UpxJ12EIi1BQzxE5QxmZtHCjFS
	 VN+oSyFjFcitNs+DC+pgwqYUbFK/yP5h5lc7CMYxfT56xoE522bxb4ILJwi7i3zFJQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SkflEc95;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kdQeT6Wh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67042606A31F
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 14:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67042606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SkflEc95;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kdQeT6Wh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797343266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
	b=SkflEc95zyl5BVvpVq6pn8/pU6x8hTjMohUP76ZynbKD980gbrb9uk1VlxtEoXgirl66PS
	IgUpRUtYXLqtJhsaoTd3/ZZbO4dENnSBcavuso05e83e5z5vhAUW9V6gTYc99ZML6MIhlR
	scmqtARVOTIl/XeRNMhnHMi9paZEcfg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-5vIjxClTO6yLMRKmU4Cq8w-1; Tue, 15 Dec 2026 14:01:04 +0000
X-MC-Unique: 5vIjxClTO6yLMRKmU4Cq8w-1
X-Mimecast-MFC-AGG-ID: 5vIjxClTO6yLMRKmU4Cq8w_1797343263
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso5872765e9.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 06:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797343263; x=1797948063; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
        b=kdQeT6WhS8FZxNOt0dbh8y7aTb/Bg19tcbnfMXAMxwmCSxH1v/NPJ3uAgwTRHJ/xk4
         kFxyeCBgJmMz7T/YvFO0Ihb+DGiurF8w28QCSnhNqtDPJKU6tid0g8+RlN+mgD/+BuOG
         AtmKOo0qvAdxgmbEN+KIRw5qxOOlHDsTw4nY5DtH+Vye6bGqcRxTNB8QzGnAdxX1x7Sc
         SbvHFSKfEgqC9a9V2xXpKBuA54VEcq6712a1pjUPAebF6NDeETI+ieWq2mgTeLI2Khsa
         SPoJ2Y5si64pZfc6Z++Ff+Aeu08tfBu7Cqs7j7SJ86R1yk38832WpvUcHL7eepUUE1Q4
         +SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343263; x=1797948063;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
        b=QDhl/SR6deNID1FgXp3xw4wYfIsN5fh27Rb3+aHRiIv0pYR+yIKTNYDpsIEsP+FKMq
         cQf1y+CZqkiSTIaehT4Jg0Dp7xKbXGyH35oUV+Uh6xQiKZkZZ/8EmYqA3kFiKg8Sgvxb
         H25WRJEE9P/7O4yCcCwK12Zs/cxI2l16zFq5Pb6R17apLNM+BdFhpYxLVP6DyQDe3HeS
         pC2Kg2t30zYTlHrT2ueQZhSDess+/Rm6XCsKtFVYZlfbSL2bcaJ28UWNZ6E7Zt42mE4V
         KuEtaopAwVaC6z20SaVM23cAc5pbUc3h/Tl2PGfEX9XeWDaxZyFTdfiJIUb5renNmBLJ
         U5Nw==
X-Forwarded-Encrypted: i=1; AL+hErEPwniMFYAwHDtd3nLL2O1zxmfm5Vspn9K0nrre1WBGIQHdMW1PiFDp1kfmoQiyp8DFk+jSrebqiqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH73H/lGz9Y3K9BEEe2wUjyjeQdr9dbUoFV1LP7J/n/TqF7tUQx
	AQ4y6abMXkDU+tI271+joLgEw1b7coURC5HJZWHgp8GC59EFdaXjF+DyAFn/bdFLaAETVkb9eRi
	KAGIOMNC01E6po2dS5mfyGNvjU/udqlfhJr9igGqRi5GmU11ozE/1U/t/4um66Q==
X-Gm-Gg: AZFdTZeO6AVArieW1dGBqFOorZYb30YKqKPOZb4hWYiZYNuOeqLJow+1zgl+NWinc7t
	D7QtCRHwhOaNMiOa08Ub58JzRKX1QVZlC+Hu/h+oUHrULjMWLdS5YVvlvkx+km8p83gkPda8U26
	/Sz4cLXSjO+ydvT45j9PvbUtbKXJBTTHxUJ7+NPVrEfalvojK9NBP6YR+RY9dpwlX6NL/pCSkAs
	78f16sbUTCRdNLO+sq2HVGdENT3FH+xlcRNNJDlEHmjxti2SjCXiD3kr6/9labspDvvFStsevV7
	YRgzEwsX4NBMP5hrhbAvt+pE2qWAmzoSGwsUiuVgyG2dp00PfVm/F0qoqJoN0z0NN9b/NYeozEB
	jleXJU9Y3zazEpMzo6i7h8E7qlWFyK1hMRcbr31WyRvvPxO7keuGj2Mcs0KnwCHn2EekWOzWXcy
	OItOM4vDj3yJKgvQ==
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr158517825e9.24.1797343262570;
        Tue, 15 Dec 2026 06:01:02 -0800 (PST)
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr158516445e9.24.1797343261328;
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm82509565e9.8.2026.12.15.06.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:00 -0800 (PST)
Date: Tue, 15 Dec 2026 15:00:57 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215135710.no0iC4m5@linutronix.de>

On 15/12/26 14:57, Sebastian Andrzej Siewior wrote:
> On 2026-12-14 18:10:10 [+0100], Juri Lelli wrote:
> > Hello,
> Hi,
> 
> > On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:
> > 
> > >    - Sashiko complains that the sysfs interface does not verify RT_GROUP
> > >      budget (which is marked broken). Do want that? It also complains
> > >      about the rollback in the RT_GROUP case which I am not to worried
> > >      about because we want to remove it…
> > 
> > Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
> > for it. If anything, I'd rather drop sched_rt_global_validate() and the
> > rollback from the procfs handlers too, so procfs and sysfs behave the
> > same and there is less code to remove later.
> 
> I rewrote that part actually in v7 and decided that it doesn't matter,
> if we go for compatibility with proc let's do it correctly. Then I broke
> a few things while at it and have now a v8 ready which should hopefully
> solve all that and it got a bit simpler.

Ah, cool. :)

> > ...
> > 
> > I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
> > since with a BPF scheduler in switch-all mode the ext server is the one
> > doing the job. Not to put more work on your plate (and we can leave this
> > as a follow-up series), I've put together a few patches on top of this
> > series doing that (plus the sched_ext selftest update), feel free to
> > take them if they look useful:
> > 
> >   https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs
> > 
> > Also, Andrea (Cc-ed), what do you think?
> 
> I am all for it if the interface suits everyone. Not sure if we want to
> move both interfaces at once or one after the other. But they look
> reasonable enough to pick them for the v8.

Not sure either. Would be nice to hear what Peter and others think about
it.

Thanks,
Juri
