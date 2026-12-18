Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598208;
	b=SMO2jSiqNxE4ev3gJ+lE3Ys4qyjKNvhU+fxP6apcWwHbz6AzR7HgW/Fp+xR57xy/pP4y
	 rWOns+QuppVpcbzyhcx6+8+Ym6/t/FqB+y/edvz8xbItTHl598f227QDqZYweWAmoFHqL
	 KBO95aNyxl7oEx2wzQWUYB50GbB9ZH1oYl4lWmXZKIjYaIXe2m/Xt6LG/hs5L1n+qQxAA
	 WgxS9V57503DlBiag4WNGIK3s8AZBdT9260psrg8nE7Ho2fjgHxIloLcI6hsjVKSbQZVz
	 SFtopM/ywk0tDNvaBbRDy2KsLHXeA4eWS29F/TfJk3NqbrgeYlKc0xQSBSAnFJfa7Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=CWF33cmyRuKcueYD0IK8IFZOGJGh3pV1oRD1hgx9z0h6T9T1JXYSqYw6RYkXEdeFgZa7
	 z2WIJBeILSlXUohImB/DZWqs168GgaV7rYdqGoPNToBhku5hSzhlUd9iq94gZKlZlbxir
	 Xr2zbfOugKrxrwCm/LurbXnyxk5Nsv8RS/3UW0usflpVPZbHaW84+5aXjBW37rju6O+j+
	 s+JQuoiyZT6FsjevTsgYzusCqIsWLZuLQ0sKvs6Gi4DDauuhn+1fxNG/Oghzf5iVWWmE1
	 LRKA+5B3fhK9k+I5gwJEFHqrZwDFfXhRtS/I9vARUQ6fkx9w7FAjSu2baAuIS9hCMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkcTLqMx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDE8606A6B0
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDE8606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkcTLqMx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=CkcTLqMxe2vBfkXkmGWA6rfXZCoMA8L4BBygF3yBLlgYjJ9GKh8qATt4Cnz+dabkia1/Zy
	/Hj4A0ZyKh0+zYH0KSrzaqRtIvJPmqu4vX0fW0ugauHKkhYXAaYEtgI6nw48rZ1wCQh+Fu
	09Dyi0qoqSrrUtejG9OT12mHzlKrNao=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-56-eQljVLL-PH6o575SXj15dw-1; Fri, 18 Dec 2026 12:50:04 +0000
X-MC-Unique: eQljVLL-PH6o575SXj15dw-1
X-Mimecast-MFC-AGG-ID: eQljVLL-PH6o575SXj15dw_1797598203
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso17232685e9.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598203; x=1798203003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=c6qpvtKYdBVl1sFbVbCZQi2uBwgIJyZZOeganBrijtFe3MXblbMhj55YrOuzWXZes1
         r1oNmyRurIketv/IAlYhKuNsv3kYkdayCIN9VguGyQgix7I2V+6POY/V9fAGpBgNyUt/
         ZNhOewx504FBqoF/6iHUEvAPbGiwQ2FFy4a6p5rBRf0R627f31makI/n8MG39+65A9NC
         7cvuPKnj3drh9MTQ48u0H1u6hkwZw+eEAmOfrOgUWUNpg0SDSkTnacZdRJlTeSL+QKxw
         Wlse1cuq1BeaLCfNroE06RHS1Nqr7TbEgaWHoSM/mk7n2Dui7LXKxQlHSGjbXCgNuXdN
         3LbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598203; x=1798203003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=IUBTVyzst+G4C2jfyBtf6cKchI478nYuoxMgbdQLQ/t6MsMpXZrU0UqlZEDHl3tlYq
         Gi1Mn6nDzRoHf3dOmuXh2gxriO2PZ9UWrfB5wG8kL5c1kB8u5sUlXhECSMzeVpZqs2JO
         WrBy0tq8nDx7QVpzmb0y7RhnI38fdbDuLpKyk0xPQrtB15QPkNz8KxFiPhjtg9NZ6Ks8
         +uli3aTC2ieIhVWeAGjugPJxkXsjR2LraIXNNFzYWuZL298AUgJoAYIqD2Xsv5oUpzYR
         yEaONc8PK6B6hcesh6ma9CchPd6danTtrj5mGsjXvVpShcwWNR5ZmfUPXwKoeApKC3ye
         lqOQ==
X-Forwarded-Encrypted: i=1; AL+hErFyaudUD20Ln54eQtJpA8UKsYtxuicIHltWkAbQsPD/SMSCnebtOXbZ5kA5YYpSBa/4D7AyYGsUgWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFnCW5NCy98NzO7H6g7UmI+KV3OCPzjr5WOJ/dqJ1Mh+dmCPXh
	Kp4BE1gXZA7DuddROdORwEIHD23pAbDXNHyZyuYko6gHxWV72i/cvyvCrIBql4nanhQwZ4fFmch
	iKATue/iFF5oQroeux5ETgmpRbZ0mMWjUzywHcIA5HBGRao1LVqtS9fm1wHIeYQ==
X-Gm-Gg: AZFdTZeaku3IYqc4S+gsDL5lTcU3+YmmcNpxjjYniqSgc2/KLVfnHVWhZ72V4pWFsTH
	+lIF9uu8Y8Hn17Xv/LvuRlOSOyTqV7PJyuWlpBC4V9aXlNmnJonZ6JDtKj+DxKzWefyWdBfELzv
	mTqgSChmNmJnVp96uBG9jCYm8quyF7Yx5bO6R6vVPqQ44li0Ws3N0uRIv8qBA1J1gEoX764zxaC
	31chXcgiuJxTHFTAlcLBhJoF1SBgCAX6alGQqSYkfsFRxBph1kNcdEzfCZ4OnYhk9hSnZd+VTFn
	hCFRKgg3R+7li20v41K5uUrWTWAdPdRi5l/0Vb4h8/me3/G6V2kVE8XFh1RawxAT3xmDmQgRyd+
	FyTsCHLBHHVcsLfP9QtZSFVFCS96jKVvO6cqJXVUtPUdUJl7jj/C2U0Yip2jUjKElQVfVrLOJS5
	+90EQE4iOMNqL73A==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32675625e9.17.1797598203115;
        Fri, 18 Dec 2026 04:50:03 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32674965e9.17.1797598202652;
        Fri, 18 Dec 2026 04:50:02 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm300741315e9.11.2026.12.18.04.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:01 -0800 (PST)
Date: Fri, 18 Dec 2026 13:49:59 +0100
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
Subject: Re: [PATCH v8 5/6] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayUr90WNe9MDV8On@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while -rt tasks don't:
> + they are throttled by RT group scheduling, if enabled, or by the fair server,
> + see below),
>   and thus we don't need a higher level throttling mechanism to enforce the
>   desired bandwidth. In other words, this means that interface parameters are

Nit: could you reflow the paragraph? The inserted part leaves "see below),"
on a line of its own.

With the Sashiko points addressed:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
