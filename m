Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597611;
	b=algehdqBKzQ98T9XJHG5uJrddB9rNkgoyLq9jh3tKTubfV/IcGwrQD8bVrASm+rOXiLP
	 8jP089cL13dWaCz3yjUFqg5DyOW9+YQcK6JvB+5MhMKF6KB9qotFfUjLCYcOZQRxbAlqX
	 y2kFarURvpm+ujgDOaee5XpPlSmzu4F4AthF9vCBtO8LaQTr6Dhuq0IA1SU+Dcm/RkLR8
	 zWuBdDfAzNoToMONuuibkZQj64NF++bjDiHkDaRC2Ehsq4SEiwb+HF4iyvqrLtMwzNo7w
	 MdzR/E5k9X6SfjfyRCRnI+6dY3EWP9PCSrHSvrbhlEKw11eysracAzNKVI/b/wEPZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597611;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
	b=PJfyacxBMOrGuVe71eGYPMRVhkEiduws20T2KiUj+MfyX8rtx7ICOU8UY4dv6P3h2p43
	 IbKW5ZKgRpRw94jgOTKpr2r3eLt3eI4rE9iUPtZO7eRW5dT3S5KHzzo7tJIjz45UZguNo
	 BGQWkjtahANOxpTevu1VHkLCHoHNWjptk/PNFQtBniahSXJB6LVy7uya2O/p1FrNvoulF
	 ZHtavNiGBJ0jDn9NXgB8R6FBO9X+hvp+fs5u/9Z/j4HKG6N8Os7YKF0sLbs+slU6wqjXk
	 etoPKcWUB2BMjYI0fZkjkCDPxJn2mJkWH2sSj/Na9FhIgWfJ5ZjM5L4EdSd42ZDRXLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGA05RMK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QX5Scq31;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD138606A6AB
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD138606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGA05RMK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QX5Scq31
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597609;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
	b=GGA05RMK6zRC/XjPuXsA4ZMzxX3eHfoCH1kDpe0ETaT74RR+vzxhWRUQE9mZzKVmjQvoSS
	JHjzdV1Mfp5jxLxm9qbN6LQ97P4bLpKEsY3aSWqnwFoc+XoPdDhUdYY4A4V8ivFSuxuBKg
	4HrktpZ96qu44jpiJVq1kSxVjTOBaj4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-633-HE6xOru5NbGH1A8gz1HG5g-1; Fri, 18 Dec 2026 12:40:08 +0000
X-MC-Unique: HE6xOru5NbGH1A8gz1HG5g-1
X-Mimecast-MFC-AGG-ID: HE6xOru5NbGH1A8gz1HG5g_1797597607
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso15368835e9.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597607; x=1798202407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
        b=QX5Scq31eJLF/iaTKHpNEgdwfE3HrXALE0ljSLt02B0Cpk1T8T3sXqKKb0+9Bannoq
         fE/kPnpkI293FOZeo2WoNhWEd7pWWh4Qpu7qaoVzE41fGMLUWEFRCMykDUi7J5YxcjAK
         6++PmxgMx5H18LYFhT4mVAFhRJ4zPbMg2lTbikRc0fMGyDURrpw8VkhoBouX4UNOUZkz
         xXC5BJGAQ9ZDjzy1iY2RCgAL6OJjZqtnMiNQof0eboor07Q7D0/2geN3ujtVCnoBES5n
         4KI6W1Si+QuakwE68JkdLd0NDKyOSzlJeXVfAZ8hCz5z47mT7MytgI0AzM/8/V0sa51m
         M5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597607; x=1798202407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
        b=EYOXCd4syAvJI6oQsMg8zEYPCEsXGu86HMg2vfQwkkjN2DLYZlf2M4H6a98E8WBl9b
         e2A/JRE/r/CreFETcwEzLlKMSG+pYvhcguBwolKS7n4xdFR/xAHiHlLJEjcIDxQBsTJR
         ZIyOGbn8a35YiYSTl5tbibSH4SFmTC5dJ6OWu6di5V+HOXFtODLvJHnxaJrahxPMY76H
         NGS8SO617DCVL9ssJcCHpnOQMupuqQujfbXFnRZtuN3Nt7UI7N8Fvjdh/8nzk2z5aR1y
         c4IRJ93nPC6YOuW2tWyggAjQbXK+BtoIU4auJSHrwjdbsgEG81jsoSwLLhaZu+ITwbSa
         pYWg==
X-Forwarded-Encrypted: i=1; AL+hErEfhe2IzaCwBtaxPXldlqNswoWKynBwEXlEMPwYsqGBiMHTLQN13rkn+GJOQE3in2za8hgEeHd655U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBBsBlR0hNuEKJUP8LmrA5FwbHX4hzI13pgBbOcXJUEIEm5wNl
	zB03L1YSE4Wghwu1C3f8P8m4gOGnWJ+wBJVVLlHUxO2376tdq0fDDLPiKRCUjYyZ4oCJ7NQMmAV
	x7lpVbwZBRcr22T2mukpm+1lniAO2K4RwMXENjojYs8QAhWvSdvHZwu+KjycUJA==
X-Gm-Gg: AZFdTZc+Vbp958aA7R2CIJyjXUZ0abLWTNACO64NplFzTP+5x6nyWzXOn/wFZ8tpXOm
	k9KeAUweNJyf9cuIRcVm636EFTn3zUKDyr1MJ4vb6bNSL+qfZWDYhML0N1q75WS4xmS13tr+n05
	RwFgKw+oIqP8WEk5NTcLdfFqiXVt8s1VOwcsSp7eErUi4AiUr25Q8PqE0jivd+ObRzBQwhCgFBy
	N68UccBSLmrve9p445OfGQKLYTDLczIS1srFwZ6RlPLCVFvjL+3rBVj8wRwdDxrVoH8mD0jE1px
	S6NRsFLTu3pxxqaUG48lX0xKdgCr8xTg4jM1VN8VDO2P8LQegU+1ZVDNVsqm/G2ZNMngDJNryRg
	bkHeV3Y9WiZ7fGuoNoBiZn/NwRUvAm3kcfJOyIKUkx9dSYfYQE0TRvpCrh3Ac2kUREoS6P7P41d
	Gm4I6AwPRTMV3qjg==
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr102445225e9.14.1797597606792;
        Fri, 18 Dec 2026 04:40:06 -0800 (PST)
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr102444645e9.14.1797597606412;
        Fri, 18 Dec 2026 04:40:06 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm346738445e9.15.2026.12.18.04.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:05 -0800 (PST)
Date: Fri, 18 Dec 2026 13:40:02 +0100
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
Subject: Re: [PATCH v8 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <ayUponCE1Kgc15ll@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> +static void sched_rt_proc_warning(void)
> +{
> +	const char *msg =
> +		"sched_rt_{period,runtime}_us controls on SCHED_DEADLINE admission control and\n"
> +		"it has been disabled.\n"
> +		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{period,runtime}\n";

Kind of minor, bear with me, but my v4 wording [1] was for a warning on
any write. Now that it is only printed when runtime is set to -1, maybe
just:

  "sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
  "RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"

Thanks,
Juri

1 - https://lore.kernel.org/all/awVi0VQJCBNYc8u9@jlelli-thinkpadt14gen4.remote.csb/
