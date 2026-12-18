Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598523;
	b=IeBjUCXDObDy9OFB7WyzWvhjdsZl98whd4NaRBccJY7pOvedmvBYrH78hD5YwQPKl51c
	 yN519wxM4aFz49nn4wk0E4D6uBB4+ypNlJ/7Yku0qUzVPFJHxsbyODMqpgMl9YtM3Vg8x
	 SAYRRFMEicq71sAjweb0sKw4HvwXRCstGcb4Zby5i57FVo0vQHdjtJ1tf+1JfOsk1ZS0d
	 QAfxJ8VahUpght4YAtfH7SCOzxfJGSu5ytbCwZTCHeM4Bdtos+ljkJ8KvRpSGiaPMsggM
	 sd8iRjV2beKGGTrkDcFlE1Veq41a3dZl3P1Oun8792SF6yTRcArm5Z8iMi7d9bPjhOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598523;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=utJVegynm429oMjQE+Rtm9FzKJEbSpPMeJ6X7znV6RPPwM2ZMCtIIT76sUfiollRQZYy
	 fag5UfN6SOwU0Cevl0TbYczyEiHngp0ea6pzlWNVMyGEON1qVcmAGkyERztvFzSmACuLg
	 IBKtycr1Vu9vn7t+Zc1UbY8dg3ioQa4iqn0Ls11KLsBvrUCxYjySHsKv4csqhV5Q2UwlV
	 sV2GaW7YNBPqBGfIdWIowHOn288g0tfjdwWeKhO80DwHwOlkd4F2KpKCKFhNzyZ6K54B9
	 cRT54Lm/pxBYBfkEgt3zF2YZVwSfjjJVyQzmtFQHU59IaV7pTf6tVlXjOvcYgiYsDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EVgTyMDC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A6F606A6B3
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A6F606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EVgTyMDC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=EVgTyMDCz+NcC6OPhdX81re1/zcUfJZL18ZpEjdNSk1J018OxwHr/bbcM48ZSOi/tvb5sn
	6tQ15+er4vdDC6J5bWVzEYFNW1WKbPX4spynO5wNHo0tufN2L8dggMETnkSCw/C16xOUX1
	8gJLOtJa8ycBp4xvViRLBqkRitOL4nE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-459-1amfY4W4MMe7c8xaZjnYVA-1; Fri, 18 Dec 2026 12:55:19 +0000
X-MC-Unique: 1amfY4W4MMe7c8xaZjnYVA-1
X-Mimecast-MFC-AGG-ID: 1amfY4W4MMe7c8xaZjnYVA_1797598518
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1e510632so17997945e9.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598518; x=1798203318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=El3qTuO2DthkGHIWdiRe5lA/CAzxKZ494kT+8zo+JaxJanZ8/Too2nQbMQjDq2c/Q6
         Q26YEK1fB7N3H3GX+MitUaSioO/HzvZ/bEgXWvscSh2tXj16d9YUvRYVCPb1YqwfO005
         bIo1oXHUZn9yVQOan7Uqmvp6sHaL7TIuRN4di+OvEk+A3X/+P5G60xjBed1MtNGctjx4
         LP3JB2xrDTjUCMQnCLxEbCoq+5Slnz+/jStFwHnhQHXQAnp1UUX6oK2cylA4Sg6Xz1hY
         4kp0ZGswmv6lqhBkvWw/71l0kZFT/NCdIrSpIQ5Ry7AUQGFVh87h2lTTZj3PkTM9IcbR
         mCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598518; x=1798203318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=XOSTRcFTgGBKUA4R45oc0YPrXt1PwBY5mwAE93Y2KcOzuiK0fI2zl7H6uGNpYOyy9t
         bBbphJL6xrYE2V+OLu/TTW+Ro0xoxaszaWwfK5mzwBEm/ptclRQHaphbdPOCM0jh30hX
         8bI+GmgsIWP0oqqPxWJd37PQiICfvEqkCHIz3vHrIvDR4g+G5QCkm+Zew9MVHivQx4mb
         2lAeubzDHe8jMiddbmeUV4xAL3hqRqz3++bxi5cThCUq5oP9ytkPW61mk50qsmD+oCRM
         6E32LGweMCah/oCHldg2EyPJEie95q4ylDoIZT5pn6NEO7MIPwYEeKceBouwb4oJhn3n
         h0xw==
X-Forwarded-Encrypted: i=1; AL+hErH5c59MvKNzsT6wx9UGGnpZrG3U4Wo2WxAh8I20Ihz4da19oK9vMuIKEf3f5rUPzDcFmzKlHo6eErU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoGtl5DgZcV6okLqIAc37CrNKLy9rPPeFOh5TWVS2j43RPZX2B
	aDVGrjxoS+eNKF8BNN+XgLVCOmIqCn2GaGymy0CuDliOAqf0wgn0zHfBrgQf+7pWVveS3/kULHl
	a/jXyD4hWukWs1ZRUa9Y/9YRxUxsr+pax9vqfA4QmP8jzMADi/uuOgwfDDcpGnA==
X-Gm-Gg: AZFdTZerMNLhNF6U5vrs526h5UxQsui8fJYjfwoRaEjvEW7vA+vECGZZiTdVNigcz2B
	fU71uEeLtbFK/V/bcveDw1+0UTKu8w7UaBGr/r6Khe/7/eX+aWQXlAHHMzFaoDkZlzipCGrDx1e
	H5Y0JDgly3oHlHig+6CR3aDzQ9rllPKZH1gRv2x/OJq+VZzG9iY6tGq4vTYO12Su1ZSHKYP2kiV
	SRgxcvS6ug/f8zt5ZBMLQhII7P0SbUI0h8f7WeLfWtPE+VwyCQtnfFZNwZI8ekXFtmmZ6Yok5la
	SeXcic//PQ6YCOe2Ge1aKvm2xZPsFcYqxdbEhOPfnP/nc78p+xWOvMLKcIM2KHbWrmV8SpJxkpT
	hBEu6/RMAPimWcoOTEQgT5+ifFE7w4ZB7CTNC5be81ROuqYNoCGg8HpFKIno3/kzuck3YRne2PT
	8SdzxBhkklbH2xsQ==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985415e9.17.1797598517688;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985015e9.17.1797598517271;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm24033445e9.3.2026.12.18.04.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:55:16 -0800 (PST)
Date: Fri, 18 Dec 2026 13:55:13 +0100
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
Subject: Re: [PATCH v8 6/6] Documentation/sched: Replace wrong reference to
 CPU affinity
Message-ID: <ayUtMXh0J_M2gVFW@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> - later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt tasks from a -deadline
> - server; in which case the -rt bandwidth is a direct subset of dl_bw.
> + later. The ideal situation is to run -rt tasks from a -deadline server (the fair
> + server); in which case the -rt bandwidth is a direct subset of dl_bw.

Running -rt tasks from a -deadline server is what HCBS is working on,
so I'd drop "(the fair server)", or point to "Future plans" instead.

Thanks,
Juri
