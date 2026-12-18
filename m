Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598574;
	b=sd8+s05bvSoA5//GyZoTHVQJsuHW3/nPZbhv5StElDPMbc0SrU37oc92kFSugtTUV0iv
	 o/IIToaKeYjEnS2ueMFI3ZSIcPoL+8VYbvydsK9GhZ4AHNeZK/kyVfRF7hjosK+kL6PP5
	 765zMmgNZEOzq4X4CcMn8VIUoZaOeymQIw3Ii9prB67rdLkdacZIGHn+zT/cIy4drsCqv
	 wrG34rPYzmZG+l9GSQ0xnIsgd/C2W5SBrBxaLW0W6hVrrpb6s9tMS4gEGAy15haKvup0H
	 9HOsBrqLiJBSkfpMnb9gLk/hE8QJBvTX5tZab4GrfJ9xwGW0EmmOwPmGmKlarI2s25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598574;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=luHGrgdw0RhayNG8iUn/Mffil/Xxccg3gGuKJMyfWCHC4tvQwxlEr95wNCbQItv3UO/+
	 2gNKyM97ym3WVE5OY6AXnnxO5i3umuiV6zH3J/BZTBUY0Ip9uH9eyCnsfhtrhBqR0DB0q
	 B85XhjdR0jHcCWOttuNV6INxCcrl/6BcCJz8pqrHAypR6D9Bq2nYfHuIlHDAOyTDdGwo9
	 7h1PDlWiAcvymLnJJNWHQWJU11CKs4ItQaCsADGOcp2YFI2lv0n9U0oeKQQ5CGdkMrEFK
	 tVKbsmVgE9GsMDbdjnqQrthwf2ij+LdXY+qV49H4FX7P7W0Pj9Ud5+CvnUvYI9oqhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5IFiWNj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3FA606A6A6
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3FA606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5IFiWNj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598572;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=c5IFiWNjHa2vAfmo4NTZNPnEPUQZfBvC1LBvxjg+CtwPbm83pxs+7J0rMBEui1XVeIk7qG
	urnwR4dy0xUz9t+eYdjxKkSQ8Aa69mr88Jaiq4G+oxDR3L11bNbJ0B6PIvSDruPrm+Q2lU
	6BBVOu9m2xZcl+m/Aded6l+4z4w/t/c=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-571-ahRu6bDoM5mmo-3hnD6k9Q-1; Fri, 18 Dec 2026 12:56:10 +0000
X-MC-Unique: ahRu6bDoM5mmo-3hnD6k9Q-1
X-Mimecast-MFC-AGG-ID: ahRu6bDoM5mmo-3hnD6k9Q_1797598569
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-490c1867460so1256303f8f.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598569; x=1798203369; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=XbErnccycPy0ty56GAMWfMjjHFWGdvbrqSUJqxBX7zNdkz9BpxER+daa+iW2kM0mz5
         c0YE7f/+rv8cD6RudFZhdS/iPTYV2ZsMPt5cfZv6A+FAHukYDOeT6KAK25lLrdpgQ9b0
         jJASSTwb+YxTe16xYnPI60uE06/xp4mEw8a8MYxzJZj725Z6IdHEG1sduPNPqsIPSh3c
         lvhprFPuo1zYqvhxiJ/oJN4qeApz5Vbm4FxaDGgsm3imKbiQkIuQJixOnF0WS2KEcqGf
         Qww6mHXKoGtO9eXZ4q8kO+4FaBWXIK8ZBcobUn7avINjq6uSjUqoGzgIF9pdZQLqs4z/
         5+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598569; x=1798203369;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=SQHy2mWS9DzlQrnecSq9SGki0q325WDDmrj/zQsR+UcdrOpBSOD03t2x59YxeYJsoi
         j9P0vnVZrNSe8upATM2F6HlXoGNmd1ZjmVw+EbKgmhLLsNFm0kQttP+o5xJ67tGwyUnZ
         LFsQQTBO+SOexXgY50iq7A0LDATdDq48iBDClz8W0Iq+7MfNmk4C5IkT5vI842hHzG+G
         BSXUmXmOdQoWx4DDIXPC6InxBoaMv569zub6GEIW1n8OOBaPOi1iAoGGAkU+VdnBSkqv
         avmlEld+49wcGZgkyXnC5URtSkmI1OTxr2hAW2Y3K43airGtoUlqvidyADle5nj/q//N
         peag==
X-Forwarded-Encrypted: i=1; AL+hErGRKbsNrgB9jmE9UYBlVbIe3UCsYvvTwSjiuuFOwTq3leT1E+6AhQsZnG5sv3l7yLodcTIdvTQDyiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH03gVk3tip6fwBDBTI/YtfT5r0NoD8c6oZgOgQX5RE4Ko8HhCi
	UH27ERKJDixhmDDF00x/XD+WfGHrOg0Zhtj2rrvILP4F/PyUbvVlYuwgK4wv31mytK7cArDfsGh
	twlgDSWAmbX5WngX9HJ4aAgVfjbjc/rR0J9kgtKGuBxHtTi1RiDcOUjSU22qcSA==
X-Gm-Gg: AZFdTZefWYiwb+6ajj9oAx0m9gJHH3ZItqQDB4OiVgFLVvu88LaukHyyBt2vTrh2kVr
	l/TqqkwkU41ZDTkc5GWuTkj3WXldmVpmCdP9PYmybFVwRxq8hjLiE4y9jjN5JgPvZpnQ9c9sjju
	lNDJiwMbRjpCF4tnAIZ7N52tuv7G+jwGRb8Ezle+YUTupCf3g2YpK1c8ZN2VBpFt9+Y0nWuqTP3
	vtp84Q+AJEKvpbESfMJMBqiizKnyZD+9AOznEZm9VJ/D5cQJROqXP1Dwz+sG/ebiiztOik/pf3L
	EQcEUbI8TJo3/WH8eyXBfLJ7qEhJIKMvWFfCA6fa62D7wU8dILOdRbdhXTp/MNayfB4FiIg9WfT
	nk5tQoLtPfQfsqCqwdGSib6FcjTZ7EsOON1cnoV6xmorvylRRnIY/a8tDVVRMq6J1B7VU73HtpC
	S15+dqvIop2t6wJQ==
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836636f8f.33.1797598569039;
        Fri, 18 Dec 2026 04:56:09 -0800 (PST)
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836596f8f.33.1797598568715;
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm20946479f8f.14.2026.12.18.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Date: Fri, 18 Dec 2026 13:56:05 +0100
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
Subject: Re: [PATCH v8 3/6] Documentation/sched: Drop the section enumeration
 in sched-deadline
Message-ID: <ayUtZdrLf0W0UlPn@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> Each headline within the document has a manual numbering. If a new
> section is added in the middle of the document then one has to renumber
> the sections that follow plus update the maunal TOC at the top of the
> document.
> 
> Remove the manual created TOC and the numbers before the section. The
> rendered HTML has a TOC.
> 
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
