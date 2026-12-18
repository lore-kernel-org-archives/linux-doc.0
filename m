Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597294;
	b=dAFU9mnMJObKHxR4EG11KqOEaHkHPR60QZ3LpI8xeUkYnicrNFiG5uvYunNRqBCsoi2/
	 /XUAk8OYts8d52i2dAGLJpew/IcYMYs7ssy9PjJm5AEhhlYV1j1yt6StlXc4Yw0EQHia1
	 C1w4tLQ7P+vlx/qPftmWhX96gPaSSlF8ZztYFmNADRISlMxsEGKVH7GOvx5Ak1WkpK7iO
	 snIgbFkW+jZUOiPPNDoJDiPUjdn4PXaaZGuDTVmva5/c3Xt7xjQcoEPGBmCVjVkJEP0Vu
	 oVDVw/5ZiTMJOV0xIK56b6t0sTuR9pWdMG9XI3jDa6varOqGrBFpFL0dcFhnxVQXNmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597294;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
	b=TeSf9bc1IcyqhYLrh/0HQrFyYzpbXV7jEY4WUgNVXX+CjdexFuHS08WKSLYTGxAiupq2
	 EqQmuuoSFl2W4aG2uf+gxxVfP0xlsm0Ux+J+3ucTRcIj3FYZ4Fe7qlWCUz4FmSFcY6qjB
	 c6T555+uczAWOsd56kKuYPURZr/IA8P3ppqbqlVJ/wtULkwYlyijab8/VSJWKTPKEtKJf
	 lEN1p1wekajSEc3R86q9QXSGae96yk0R/hR6U80cXwqpi6Ke9ojKekxYNMMDxF/lhJLEc
	 d78j9NSuTtBGodCkM8/+rLqs0Qs4uKuK1cv3opYD8O/76HjvmLK4rttVRHd7/ZFLxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aZZ+RpmE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X334ub0x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741D7606A682
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741D7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aZZ+RpmE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X334ub0x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597292;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
	b=aZZ+RpmEpx+6oxDU0aONW6lsZm7iAmJtH/wV6iQx8Dy89iLF3U0gMirjtjF6Q2rTL0UezB
	EGfnL2gNuCR1yOUdh0EPjoAvpiVkCcPLvLkAuk305e3fb6UVM+ZQvtuZiALCbcgx5dZ+bR
	J3WBvvpUiBJK4mZbZpoLwgpNHqEOCVA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-CM3Ss_vrM7SlgI4jZpdmdQ-1; Fri, 18 Dec 2026 12:34:50 +0000
X-MC-Unique: CM3Ss_vrM7SlgI4jZpdmdQ-1
X-Mimecast-MFC-AGG-ID: CM3Ss_vrM7SlgI4jZpdmdQ_1797597290
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso14370045e9.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597289; x=1798202089; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
        b=X334ub0xrOYK+GDgxYpxuUj/oo5PbYq/GPdSCAhaS0TUUaaFz4mUMVPuuLhlGXAIru
         KK8n6VJScL9aHg40/qrji/ydvm16HatV7HUdkMmMhMeAkPwT1P7IuYRo5vNl/FcrgM4q
         /z4XuuCjuyMaxhHu60Q5eCqs0pqEvqWLiHqDK+ZXPlYfsq8tjPJhaeq3H02SKwaipEeJ
         BLsrFgutlYX9hZzQPDFTZ1kzJtuVpqjPYV3HOnLZaB88//wv8trnZMMCjTmU8tXpdQAe
         UDa6TVR9rYSW3eLr00UprW5B/+r5ukE9RieTW9IZKlc7Cyy568tZzrxHrKU7ym6tzx2y
         XmJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597289; x=1798202089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
        b=RDqfeYyIkWJfdLQhge90QqkLlBAtPlb4vdW5heysvA0SHB6dFNksI9F6SMlPk54vYP
         suhvfUlA0rNAO+/Poc62wMG5wFU0KUfQ6vs/oVkNreNQ5cSoplqsI80jFcAOPfBxQjnY
         SLCBn8wuly2I7fVPSKkm6dBYoI/sAgAKdMyTro+LCIceBT7RTNgZ0aiYrkL42mWKZVw2
         SKeJFbQhCenaZdmdioWzKxGVrJoEUxLVOYXSEclc4OfAH3CrDBamgWHEry1nBxVQ030q
         H1xNaV4KOYzM6ko3zegRGKqcWFWgoosL588zJxKbp3Q8tUFEbhAIal157ovKTsnuLBsg
         EaOg==
X-Forwarded-Encrypted: i=1; AL+hErH6Y7+TcrsMUmqOcyo+PLrksOpvLPzmlUNw53Hj6G8s+qqkIZSYB24UoT0YZU7TmSqDdiJ9Pv37+/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBF5XslvEpPGyD3wG/8usXYVrwvnWXWNAyB5d2IzNmY/HkMxf/
	0EzIsO+mYDuWOXtorvJm7wEC0+kJpoyUuPaWtf7cCNjBJ8ulz9uk/3VgJ4Lzup4tNKxnid4cACQ
	+63qbdKBx7NH/cINnKm2HrYIet8s1DCe27NzVOhEb5GqAQrHk37oE9RAOv7jf/g==
X-Gm-Gg: AZFdTZeu4hm3XLrfSAgvfr4E4UElC3LclsoSb/z42xRlwlaYoFCOs2cM4NdzZd+iXLx
	DmoH/7MvaKIad2Icd/aHflpt70i0YnU9XKabgV5UySdE0wjrnCh8R3GdZkVPNmOBRhPPSeJcIrs
	huLFq2RgnKRlc2xEXPjUk0CYgswBvQRz4X3H8b9etzNdhRdKseuOxylvRrXqF2wahMklaIG5V9u
	vgilEv+ds/abA+3xRDworFT/ig7HrbqO9Y5jfQy+evYZRL0OzEsvnzXqtDvwDHp9O6QVbxzywZ0
	qgMq+EQvQAbUEFt+rLcgU8N2oPE7pOzjawDn838PWeylijC5IaPHedVC308l/HjElIIKWGlzRq2
	CNmkacpebqa1viwU6maOj6UZsnBq9B0pTq18eHhoo52Lfj7t3afdY2h2jGF4XIdwwvBblsZB2WX
	5nBcdWWjKqU7kD8Q==
X-Received: by 2002:a05:600c:a117:b0:4bd:a28c:1fa5 with SMTP id 5b1f17b1804b1-4bda28c1ff1mr53576585e9.30.1797597289361;
        Fri, 18 Dec 2026 04:34:49 -0800 (PST)
X-Received: by 2002:a05:600c:a117:b0:4bd:a28c:1fa5 with SMTP id 5b1f17b1804b1-4bda28c1ff1mr53575735e9.30.1797597288830;
        Fri, 18 Dec 2026 04:34:48 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm20131645f8f.35.2026.12.18.04.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:34:48 -0800 (PST)
Date: Fri, 18 Dec 2026 13:34:45 +0100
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
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

>  The default values for sched_rt_period_us (1000000 or 1s) and
> -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
>  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
>  real-time tasks will not lock up the machine but leave a little time to recover
>  it.  By setting runtime to -1 you'd get the old behaviour back.

Read on its own, this now says SCHED_OTHER gets nothing and nothing
protects it from run-away RT tasks, which isn't the case. The fair
server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
root and child groups alike. So I believe I agree with Matteo's v7
comment. can't we say something like the following?

  The default values for sched_rt_period_us (1000000 or 1s) and
  sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
  group level. Starvation of SCHED_OTHER tasks is prevented by the fair
  server, which reserves 5% of each CPU for them by default, see
  Documentation/scheduler/sched-deadline.rst.

Changelog typos: "can no be", "distors", "is stuck can only".

With that:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
