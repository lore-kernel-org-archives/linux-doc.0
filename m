Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268221;
	b=CDaVqQqA2tzbDsmMsMbf3A1qgJWs5NCqe7Dq5Zx2nn35V51I/39SaKSXzw3NA9IlPgZx
	 du1KE7u0Xypp//gmF/ZZR3BguwKBzQ7WwkCtkv69zGxdaBxTstyd2QZO7bl4XYtgTPRIA
	 GZUH71FBg58m9JYsV4f4bQa4sTCfwp0QKmcmp3OjTRVGyNaXQpM1+X90SayBbrOGXYxrK
	 ywzcLNJDh2pGrPpG+dkgQTSCyZw4AX74MijgbEEibzj6VO+1qPeul/pIPQOseJ2LSGyrM
	 R+/409lYkE1zPEdVev4m141K/nP+dxCxqhcDcwxF+eagujgoawlFd/lw/GCUMZvspbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268221;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=A4U0RayLlbYo8VyPR/XoZBLKYqSLsRvP014M0wUxetDBmzObUhmuTmp/wB6YsKfVuGDV
	 KHOHF3tYJ24lUmq613fAzDXQ1IFkkdOn+FY9qMkP/7ZfL2Y0ABprRa5JPgjFigB6iQ2cC
	 qpnRt3CNZaXNqJ5xKh+38eRlP8SBYfS+F9SZcHIw/dA7hcRIvgHDADVPtauILjJhF9Zmo
	 rzmyZ31BQAfxavKvwg13UjSAlyczsTBJk3eEws82tMAVdieu+Prv97Uwyd3JDVNYNgJVT
	 JlO9aJRwC2dfXk3juEnIAA6KtnEftcEB9DFS7ud9gEuza4LcbxG/lh/C6SgUyYEjtdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ox4seksf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="IcSQf/jx";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BEA606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 17:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ox4seksf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IcSQf/jx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268219;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=Ox4seksfn0yU8pYSO92LcX+Ta5D8eohIDeDfBr3pQCxt+oS70e6XQHgTP84Qip+GtTF8/o
	IBsO2yX81LZsLGrCCtx9e4mQdtO8rLOcqmypWX8TE80TedjbRPRCDlEgLQm4tCfSGyujIq
	jUWk8phCPnqZhMC6YTASvHTHYCj5DU0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-154-rpAkl6kNPQykF2X-Z-ubcw-1; Mon, 14 Dec 2026 17:10:17 +0000
X-MC-Unique: rpAkl6kNPQykF2X-Z-ubcw-1
X-Mimecast-MFC-AGG-ID: rpAkl6kNPQykF2X-Z-ubcw_1797268216
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so1973879f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268216; x=1797873016; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=IcSQf/jxxAIyuF3+Oomy7STv516Hp2KK9kiPelSq0JXpThCMx6Mw1JvBbNe0ubityS
         oHCbr/08bvX+V+Y4uI/6aPqa1k1UXJ687656lZ75u1PSxECaQP7f4VJCqBOBHwQSfyIq
         JKSjxbhJ5OpvQC23/HjXTb2bJVZRBNfl/WreHY1U2aY0PO1vP7EtY+MmLNyDlih+mH7Z
         Z8JDg9YXsnU5pQLTiTjQIboBykUj0I5GgJU+edJJm/K5k8uOesyiu1476ifk+iXjejX/
         D8QXLj5JYQUFUQn2eT0DkN2/14dWLkHcH0mj0QMh9D5oJEPNM84PRzEP+7tiin/Qr5B9
         ZFtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268216; x=1797873016;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=V7l4ML98xPfsY+WExyDT57XGEM7S/mvWGauz98GgMXUdW6hxKNjx6rMr2j21Uqf29q
         oEXB7Rv8DVuljLQwKySzH+r9FFeVQ1N6nXZruTTHHtGIPXiMCg1pXysW4YVhuOjykGFf
         AmtS+9I38GAL2WUNYam2sMRDHdUTOf2D1tfSIdVwDu5DKH5xTQQnKuOJn4NOJ50QSdY5
         iFy3fc8mloW5XJbgCMlWxriAO1bxs6da4Zdlo4fptMdTYEdIjoRINn66RqdyQgfRbWXA
         OobPTfIBt0Zw6ysEh5uKVcyN13wcxBGvMViCWOKATkAT3CF7kaAJ2G7iqorotCZS7HXN
         1Iog==
X-Forwarded-Encrypted: i=1; AL+hErEYd/LIqS0IKQLvUi7T6F1yIGT6IyNqPX4T8nYKOy9iWwRSbRQd1WeiZBQhhf0a3DJFYgNDwtjuWBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHenjGEN3phiXxQgl00p+BiQU8LWmFQRcRl0nMgixeuBBSwTPQ8
	pFEvxGbrEa9CMypZzXN19Xi4uuimkd8nyqO87FZf/qbqG0VMrXDXVwcYuJUp+UaOZhDIdDlikN/
	qayaCTbEoPU4YYs01O8SO2Y2hLn29gO6vhXJJ2aQJqcs8bP+lVMXF0zmYEjlohQ==
X-Gm-Gg: AZFdTZd/C8SjsxHYu9AgaoVapet/MxBONfUjt3kTzV0t2lI96JOI3JuMRKHoim2WaBR
	dxj9dJWK4tD1nZ2TqxiCSUw5U288DohVH0MOOfru5YHubPmaRNYjzSp2GWiPvOoYyHkuqohKu75
	7uFQZA9KIklge/5AVKnev54JjjPN3Xb95u2h41UzBvdogZ50Yadv8rQpx/oVcm81ni2p5nnql98
	8qSE7vixKjqaJsIKY7+OkoJwaOtrzxgY04fzhyo4GotHOxZNScdNnv2pdgBpR0AGnPtW8HnopPI
	s46QOSgQfKN+oqhqXnx5jX2og8MeXHswwmGRoY1tQgWEOqyEX4n4iWetXVoQJjpb/B8Wo4dnL6l
	XL3JZ6Jgd0G4kQAOehZriFgkQ9cyAb75oCVfZxNCREQotWP9PxSHxmT1qWaexW4hZzuhFO3pvBk
	uxt7dYfw/RK6Fkog==
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060676f8f.15.1797268215181;
        Mon, 14 Dec 2026 09:10:15 -0800 (PST)
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060592f8f.15.1797268214665;
        Mon, 14 Dec 2026 09:10:14 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm10442380f8f.20.2026.12.14.09.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:10:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:10:10 +0100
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
Message-ID: <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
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
In-Reply-To: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>    - sysfs init is skipped for !CONFIG_SYSFS. Sashiko complains that the
>      kobj are allocated on per-CPU and added to rq and not allocated
>      at runtime and miss a release callback. Given that the rq is never
>      released I don't see why the kobj should be allocated at runtime.

Agreed, embedding it in the rq is fine with me.

...

>    - Sashiko complains that the sysfs interface does not verify RT_GROUP
>      budget (which is marked broken). Do want that? It also complains
>      about the rollback in the RT_GROUP case which I am not to worried
>      about because we want to remove it…

Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
for it. If anything, I'd rather drop sched_rt_global_validate() and the
rollback from the procfs handlers too, so procfs and sysfs behave the
same and there is less code to remove later.

...

I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
since with a BPF scheduler in switch-all mode the ext server is the one
doing the job. Not to put more work on your plate (and we can leave this
as a follow-up series), I've put together a few patches on top of this
series doing that (plus the sched_ext selftest update), feel free to
take them if they look useful:

  https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs

Also, Andrea (Cc-ed), what do you think?

Thanks,
Juri
