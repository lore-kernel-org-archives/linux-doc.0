Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415538;
	b=tpwpu9Akwr45U21VA8CXI8jJPvGdv7qDYbI5oQX+7aF3vraZLKY5n2/+1BaTVzimcw6u
	 pRcslsixy1dyGwRnHdRM18V//4k8ey5D1J8pup4fJv0KfH+DbSnlqlUnLXYb6gI0qYQK8
	 SE+NiKLeQtrdesdkXqlLOZSLtc85NZBzBFY4WRmoeqCcjCAO5hLcAO0ZVBeXlt2oVMLvv
	 lvMywe7oimLAxxzExcpWKmcpwTW2Z2PE7r6st1PAETxtAFWWYc6oWjurtaudP/STW98X1
	 +zkrKmnHnG5Jw3ffqNX4bFgunNz5Ri+BnGjmzP0V3UqA5yzjAAM4l9To4kWhnT6i0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415538;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=saKUMnlibsE/dbgH+XXsR+Xwou5t1AsOV5wvqjfB5UFmdAOEdk5W7pHs2w12Y/YgWAHg
	 nx1A677ZJmF1Ic1XSdxnN19zazIm9BOfhnPQE62/D41Rnyd60NWp6hRxcDaLmm+5c5vSx
	 0QV/siIBBtmRlziRgGM2TH98zzVIEVO4MsfJz6+zoyIK9BK0I2M0z3R7lcR0Crhc5NaMI
	 3jlOJimDzOJ7v9TcRO9oI/aUzpd0NsB9H+gSV0WVJ5GK+nly8H61N61aKbr4IFsxHoxX5
	 Kf8XM+QwedyH3HiuvOOXQQ5tjDUWMMrNCAWNJz7pTq5oavq4La1C7Ij5SMyNfhQ3QSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7tCuYhj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qLB4VYvK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9845606C092
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 10:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9845606C092
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7tCuYhj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qLB4VYvK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797415536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=N7tCuYhjt+sU/aG/3QQGkVwO81xFP6syVa2Nj3dzWB9JsgvW3dzPjZgtVld/9pJgqeV61h
	aSnoOevLdp7xRBhVDEcb6w9M/gwaUvFoLv2uSH2SzgR/5uhbXZ22EuWMtx46UPyzaF6x2F
	j2Y47g8whAKBwQ3L3kwBOfEDSLgYGbM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-501-37BfqM89N9--K4wcHUPGiA-1; Wed, 16 Dec 2026 10:05:34 +0000
X-MC-Unique: 37BfqM89N9--K4wcHUPGiA-1
X-Mimecast-MFC-AGG-ID: 37BfqM89N9--K4wcHUPGiA_1797415534
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so17143875e9.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 02:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797415533; x=1798020333; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=qLB4VYvKlCzZ3WyxZbsGJ33g+X8dyDzbyEMzdLVOwoJpOAsqTSt4i9JBY7S0Pu5SbG
         3b27fMAxGTsi3Vl4/TR0DKUyJCFtVV2xp6QCBWKp0gA2JWWt2UchQD+6oN8mAfHH3eYB
         mDivcNmqDF8p9RY5YxHMTqdnZ2DpTOSx/TSJr/CFfCBhxCmSt6bpsDfV9Cc/I5Yu/jJq
         /QrWbnapyLKTg92MO6atpHqZxrE3scpBRMF5q6LQK0ChbBZcV5xCRtWrqIuufRGNfY/f
         LQ/6TkMFQ4Vyuh3BhN9meqsfgJh1h3Rg1GopS6+VWfkBuPiLa5EvbX0f9yCRKo4xw7dc
         RCqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415533; x=1798020333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=KIR/KjakK+P5pVHUj40q1ekD5ooA50Rjeof50BZYoKeXfmNZd1T3LgoVowLNzRZ+p8
         uAtuLs6uB69+mjXO3/Yq68IvaoonJSNnEECfI6SFUjOcs5OY6qpCp7FBywZoVPBC1OBu
         afQHaJ00wlDrSCoZvaqnPyZ3DMTH5dR8rHecH+1yCosvz6XW0R4TeR1tj4kfEFYq6nvC
         Z3n08cK0lKRtonN7NNapjJTI+jwRTLs0aDN1WZ82g9ZX3xztKO6jw1IsmB5vDpe9VABJ
         jhzkjdGKim6YNNrgoMXjPK19Fn6QW1vG8JFsDvKV4q4yzav1YVh4ZD2k0+qNvx8iEEOI
         G1Mw==
X-Forwarded-Encrypted: i=1; AL+hErEhdgMTd6DuPI0hhjE3LLTxzsLtALTqSHBKdF7r2PNh2bopRqv8QGAw8OyHqTBTTpNDfJxDrYhX31I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKx/hTc5U2gLYGDiZGeoHth0ZnSsF0JGOwA7Hdd6aMzNd36n0w
	601M07Lgo4qOAGtEAzWpScWeceZgwFHVzy+dYT+Rz8jZBKcYMaJtqeTW7Y8iHmrYAU3fbw6oWPw
	6zwEJUIemXGON7WI9Kf4hS7qXcIe4Y/GYJoDHlnm0ccci4aeOxAEwyUZ8WNxzTw==
X-Gm-Gg: AZFdTZdwaHD5cK6iVDMZaFmMTJqEBb1Lu9zf7KYpZRGQXJQdTpw8IMJF/xt0mGjkret
	kFs2LelzbfUrbc0w24mX8aeE2DotG3eC8oDJa+Jgb0aP61cN+4JiwzK3tGxNDIY3g5xfhkg48rF
	CRdOigcO+96pSZTcMvd1hnT5FmDDfGqMcJVehn9pNIUcJ3btaOr7h9MHMH+MI3XAo4TbFWX06xa
	57WS9JVSrdcuxWiVfE279k6F46bFHovn52oEFYPvPV2TfCt9ms0vx6f3wuvsfF/w1fpOv0gz+iA
	ol1VUjxk1Gu0XaMaJ5cAt+z7hsfAuNKFGHnX9y+fIwNrGDsQ+XssXgu3CiaiJBnUM5c2NAoMGAO
	3Ob+QwCQbwE6jcL+Vasf2vRfSvbbiuctOsIroDtZ7wXVITdIT3Ff5FRYvnSZ79a/BxMVfMwQu5d
	XGLtW1B/TDAPhIXg==
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29803925e9.33.1797415533370;
        Wed, 16 Dec 2026 02:05:33 -0800 (PST)
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29803345e9.33.1797415532665;
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm125362885e9.13.2026.12.16.02.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Date: Wed, 16 Dec 2026 11:05:29 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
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
Message-ID: <ayJiaah7DHdkGxK4@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
 <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
 <20261215141556.TA42_0KW@linutronix.de>
 <20261216075633.GE2160990@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261216075633.GE2160990@noisy.programming.kicks-ass.net>

On 16/12/26 08:56, Peter Zijlstra wrote:
> On Tue, Dec 15, 2026 at 03:15:56PM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-15 15:04:21 [+0100], Peter Zijlstra wrote:
> > > On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:
> > > 
> > > > > 
> > > > > I am all for it if the interface suits everyone. Not sure if we want to
> > > > > move both interfaces at once or one after the other. But they look
> > > > > reasonable enough to pick them for the v8.
> > > > 
> > > > Not sure either. Would be nice to hear what Peter and others think about
> > > > it.
> > > 
> > > I wanted to sit on the debugfs interface until we get that whole
> > > rt-on-deadline-server thing sorted. By then we'll hopefully have a
> > > better idea of what our interface requirements actually are.
> > 
> > What do you mean by that? Don't we have this already as the fair-server
> > or do I miss something?
> 
> That all lives in /debugfs and is per cpu. This is one global control
> and then we get cgroup controls that are looking to be a single file
> where you can write granular (read per-cpu) or global things into.
> Something we can probably use for the fair/ext servers too.
> 
> It would be nice; if we're going to break things (like moving procfs to
> sysfs will be) to make sure they're all aligned.
> 
> Also, at this point I'm not sure what remains of the global setting
> beyond perhaps disabling bandwidth control entirely -- ideally we'd get
> rid of that option and limit it to inside a server.
> 
> This then completely removes the need for this global knob.
> 
> Anyway, once we have all the pieces in place, we should look at what the
> full interface actually should look like.
> 
> Have all the various server controls take the same format; remove
> redundant settings, etc.

Just so everybody following this discussion know, I just replied to the HCBS
(rt-on-daedline-server) thread trying to summarize the interface
discussion (including global controls for dl-servers):

https://lore.kernel.org/lkml/ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb/

Thanks,
Juri
