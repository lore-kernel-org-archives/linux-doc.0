Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261893;
	b=d+no6gEli32Mv5nXkxYZ++pkfGHyYXx76Wm7uRWEKwTQFKstRl6p5mK40by7XBpbqnlu
	 i2mtc15bVvx0BY8Y18jcqcMMcBHk1j4LAq13s4YrSFe8iIjFoLGx7Vt3HGWK3YM1Dv8De
	 UogYP1L04HCX6XKpPXFDMbkrlHbDNvTfFcW57Ybg5XfZ+QCkzDqZTC8T4MqBCiZNad5Db
	 9R1Vxdctaf6mLS2bnNRX79FK6FTLrphb6/DqwY3IpR8+sxnNivIVAweI/HwZMqMfT+31h
	 NxOfDclBrIJWLmw+MKjVULxWrunhhqN3a5X/ObWRqS4pz1YxUrQaF2XyeNnBF0bO55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261893;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=vh2GB9w3cqsJkkCnBxmhD6zDRHDFSyHPVjsxPvEao8afkfwnY4pErE9iZ0Bz7LeYu0N6
	 PBcZQ9u7Pvfe+wuCdmKZ4Rb2qEtS47Fb6vTbNrjIASLC9XAwb9Tz5SJU1wyXraGhRVw0d
	 KsR38LM/tRxOcWgdN8m7gfyKVasT8aGs1vRIsE4qA0wV023IMNCouAsTAQKl0CSumEkDV
	 H3g4PSmQc2ZmLN5kZdQfwt+Y6bPfposYiyP/MijhAsDz6yZrYLCvpxW4Zm27v9k3mSQmV
	 ZhWup6xDuZj7tDbXEm+3F5fkPwhycnUuVY5rQBeinqgDcwDqeI8pQplqRSJdscKG3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WjRowXwQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4762606A32C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4762606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WjRowXwQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=hudvpiGfJT/qcRLZJRLbUt76TiEt2lBCO7BxjV0lk+yn5bfQC0+L/qLk39O6frBXYTZe55
	UVjGug1+u3rc75qNJqQ0kiXJuUWVIHPN2cbywI4YCt51n5EZdL1SATVyts6ZhhV+6F/otu
	cg3O+Edg5nCL5lrh59imaBlJtfpP2eI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-b7Am1o1NNi-Il-thx1Ag2A-1; Mon, 14 Dec 2026 15:24:49 +0000
X-MC-Unique: b7Am1o1NNi-Il-thx1Ag2A-1
X-Mimecast-MFC-AGG-ID: b7Am1o1NNi-Il-thx1Ag2A_1797261888
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso2778219f8f.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261888; x=1797866688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=WjRowXwQj7b0LpQGfaX91vbDJ1scLJNRmdyq7SHGGlrhSsILZ6qqi3m+KuDwgqBd/l
         iIV5IP4gkZ8jHQVJrO9iL9lXwL0XkF3sI6USQPexwgtcQcnC2Ce6cYpw1tACGgk0+dLt
         Ecz8zAA+uQz/BKnZKwPbBd2GWM6WZwThRYV4mmmFEl+6+SCQ5fflv0Z8ZGj+k6ggGGc3
         8johRl2ToPKtwVqFTIAqZ4tfnU05eglDVT530NKrOeBh3ZJQxTS/V5e0BK/Wk/0C8euZ
         Yzvsm6BxK652RoFbwhgfhtdx61rhrOxekcus/c6I+CP05iPbOecq8gLHleYEh4K8vpBG
         UJYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261888; x=1797866688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=ekpSgUQIYErrn3v2DxeO8ZIg9JHH2sDtCfCibytIbwlnAI5oPvmDy9C9maokkrVVHP
         iSy+UGlTOYgzlSW7vP/zlghaKdaJmJDtoWsdTtRx8bANNEfHUGkm/7ZE2jKZs4MCuZST
         g9K28tXKbQAzQRENPd3LdjFQwkLiIqjydRXCAiivxmsOJ36ReeDBF/RU57izlV1AdcLI
         BrWfj0Aa57x1Ap6piBZ48V8T8RZP0boNxnbuyYnJ2nVktuDBWQBfJbzsUr49gw1PgjWW
         LxZLFlzQ1Gl7wcHm96w6fcAk5syQa95ci0+mQdOLeuafj0/nagXn2oULdLZuTYElnXLp
         6Paw==
X-Forwarded-Encrypted: i=1; AL+hErFOajZUXK5c5G2yoBQUVPHdPvDk6N2QcCk1c+oKo9Ii3uXtmf6UTAS8uY3C8fcxxZpEC8JkcLt7NJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5OBzOe4Z2NdJwBwgPVTHMi1mSsPdFts6jfjV+x9KTZ00QKV36
	Eh8YratfgK110/cSFlSXPz1/78C+R2+ADBsXctogGhU9Bv+CgHc0jqoIcQtrQR52IAve7NMSLIf
	H2mvVEpu7haJJI/tN4Kkx86w0iQUVuxdLkCYZizhQSRBBatkoYJ9PQsE1ULuAvA==
X-Gm-Gg: AZFdTZdH+uHTdgbzZuNLHVLcOXPhjGMN66xCu5FSjwK/agaAH4AkmU8R2cG9WK5lUxC
	7IBXLVjyLvREGfe57BrfV6qWrzQvAF0lGVYQ6wK6fsPhzyNJsRD56LpJD2EAoocToRhjlLcSOCT
	Zqz08T5YZpd+O91g9nmuU9QjW9aXmdPwSnt8QcnFW4Tr8lZdIg/uI/YezQSKoQiywpSTuEKt+wK
	mvoTiKmyqKPrc0vmGZDFIIDRf+K7X149hjkiFlFWm5hfsdrlDbWQcuvfHjzwa0lpN2xT/T0Kmeu
	EW6rtdgWSnthYp8wQ4zMQAtjRCWHZDlxF2HdcARqcpKZ/Qov9I3Ml7GSXD9T7IXE5Hafs3q07EP
	uMEH8J5XzlWm+0VrkUmsDhwCkjHII7ldaXhvB2bIouyUgMOaOpuyQO3dgp8nw1DHybSOH5S2HfR
	4S4fpLSTKHAKXorg==
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288656f8f.35.1797261887551;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288575f8f.35.1797261887157;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ced4sm11074105f8f.43.2026.12.14.07.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:24:46 -0800 (PST)
Date: Mon, 14 Dec 2026 16:24:43 +0100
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
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v6 6/7] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayAKO81EMctajjE9@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>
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
In-Reply-To: <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while real-time group
> + scheduling has throttling and real-time task have throttling via the
> + fair_server see below),

This is a bit hard to parse. Maybe "(while -rt tasks don't: they are
throttled by RT group scheduling, if enabled, or by the fair server, see
below)"?

...

> + By default, the runtime is 50 ms and the period is 1000 ms. This reserves
> + 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
> + tasks can use up to the remaining 95%. The reserved runtime is shared by
> + fair-class tasks on that CPU; it is not a 50 ms guarantee for each
> + individual task.

It might be worth adding that the fair server is deferred, so it only
kicks in when needed, which is the nice difference from the old RT
throttling. Something like:

 The fair server runs in deferred mode: time that fair-class tasks get
 on their own (and idle time) is counted against its runtime, and the
 server only runs when fair-class tasks have been starved long enough
 that the remaining runtime barely fits before the end of the period.
 Until then, and whenever no fair-class task is runnable, real-time
 tasks run unthrottled; they can use the whole CPU if nothing else
 needs it.

Thanks,
Juri
