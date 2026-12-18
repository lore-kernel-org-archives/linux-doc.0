Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597786;
	b=ZBy7uPOY1b9VTdyJ+PGWzjCFTgTsrr+LbycHHtGTwV+3MDPGgT9JRe9/t7OnYPfHdHdv
	 zMn0618JCy/AnyqYoR7qgF1Z0zfOR/4ez3Wg6Fp5FmLs6bQU9huB4LjuRLgSfyt0C22+n
	 HE0KMb+13kofOBmKcFu8tWVuj3JPThRlDTrmQ+cOu+15nCAmBXnjipyzvctl93/8/paTK
	 T8waA8Hh8m5vv4Mxf6EbiNzrE0P2eUYislpSY49SMyJBsrV0XeO/3pFszERlOIO5xJOKy
	 U4cdo17GxWn+MDqozyj9J1PzYQcCjwwXvsLE+obBVfE8K7Lj1P3E7kdm3uleq94E1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597786;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=nsEJFG80GnrHBUEA6STXDyvOjQ7o8WF52o7pXEB8p3XlcDdySPV3WUzuB5ylCps9EiPI
	 Ln8XSiXXkbaa/Q1RV2fCkvmDegmWw0iaVLVNFlF80Xh3Sp/XJfKueNiEbllcGxODQilRG
	 ZaumLmDDBirUmjVW/gZATTskeG4BdlV4vTT9m5O+ZbsuPNnECOsJQBA00kqo5iJQfpArq
	 Cj6QpwpupI9bzYFIVCcqMQ7y5UbZIHS0vHszzaCqIZmlHhPBCBwYWyHp9MQXl/6a3lwOd
	 64FozvZgQYkR5X1OEMCkqgI6w/npKbCvzU+AwXJ061iHAYGadafUiA54kawDXonm48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VIiLbR5W;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e7hzBh//";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEC7606A6A6
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEC7606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VIiLbR5W;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e7hzBh//
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597785;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=VIiLbR5WtHGNbxxHxQ5pkK+9jZn6LritO0q4tYf4PjvvRIy166siH6nWEh84zYFFHL+sWw
	zWaqojziV+0KkTDP0VK7HHLcy6nm+2d+c6dxGoZtzzYcTny3x12Rf4/ggo3I8PIUQQhNdn
	DWudcwVvXyUO6LwUSMuFA28IlgGFgU8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-499-671plcIIMfSWb55l_KXIjg-1; Fri, 18 Dec 2026 12:43:03 +0000
X-MC-Unique: 671plcIIMfSWb55l_KXIjg-1
X-Mimecast-MFC-AGG-ID: 671plcIIMfSWb55l_KXIjg_1797597782
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ec95d04eb6so914444f8f.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597782; x=1798202582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=e7hzBh//YFzfFeYUMYSVZlFeiDUBPXIq7hcEKIWn9NJdXrk00b6GinZXG/LMbtnxGo
         6vwJvudoBDN3BVUxk38rRvRuLj+ToqTdP9+YwvBzN441ls8yF71lWM62YEkqEcqDOqIx
         5iaOnD1heOQvHlLDlNhkJ7ltG41Hr1c4WkB83Zgd5QWb2IuLia7xyROYcX8ITQFH0QsG
         fJPHV2iOvZnDd5zjzMG0hJnRkGGO52fbl5tM9lPfAtdYsrlC1YHG0ZulWpps2oot3QQ0
         DqZVSoHFVhL76e5dxk6XLXR8tr6vTjqDOkyBLYGb5pCBY2Ka52380M3AbLeSuB4UlMp1
         HqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597782; x=1798202582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=ZG/RZLxedkrjrlvcTnItkBcl4CnJBkBIZHruyXe/i3I5F8DkiCb7XuK3TcR60I6LUh
         UXvFpxQ56choxrbGgk18+gUismxlcrRUaYa44Zmb2k6lrqwtKdZIax3voi+0b4Wqklkv
         LTDyDvEKttTCvqxT37OUUIEhhOHXhprqBehw1uaqnIoCuxfGqQl3LD2PFAAVLLOdHPHP
         EfnEQgKNPgkWgPxr4sa+qUeNqC9iPiPhDwtbh5gxYpp1GtMz8luCNZsyj706Q03b0oUi
         ChoAI2HOBqS4INtoZU3+JyZCh+W3zOJ8RRXES/xYqA2W1L6MzIjip8AFXhnqomFxdun+
         4j5Q==
X-Forwarded-Encrypted: i=1; AL+hErGeB9et3Qy9P0dxWx8G0wyR3cFpYFpl11Ke0U31jxaWlUmwkiG46opfKi12kwN6mGnqj0YdGuMUj9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs+ybGGHLiGXLajcRDmX6Oz84OjGSuzjbgnkjmDebvGsRbb0jf
	MQoJXnG37BdUAqg/6MRQeBmmIvmxIbcnoxlUym0VNNeIi0HCoMvsQp8fkV/cq7RNBEbXNsnIekY
	7GVoeClCKA/zyZ7hJaPxyhh6fzbciLT4TIqOs3sd9T1bJHOlAy20VcRHKPvDw/g==
X-Gm-Gg: AZFdTZd1Kle1Bs49sAYiRHieQYuwqX9qYLbP5sFBcMaagtmnYKCKLW6JCkf32wQT4Kr
	V2RBuWR7oyOnXvk7851b7iOmkZZd862GQ+NWyK/N03+irH090xvHiM620QtnvPKzc2vVK8J09DP
	xG6NiOFf93nskFTrpgpIxwVs00w2K8ddd12h8c+12tM7ZrvU5cKTYJFtaNcZKOzh9ZDqBEkqBBP
	NpMssEucjbfUB9df7WaGrpPBYD04QNIquvfG2gz1THx+/5j3dbQdT8XPc17H8y3bnR2HD0ywpn+
	dBs2RGVkctwInDh/QJ/RlsyH2HQa7iWgUnUMJ+csYxtRi+Di+H2zpHnaSY/cVf/+LlKYXG1mj3U
	ADMUYQUwEr3Dn65E22dpKiNarBxzuZ1n6i8FVAF7mrAKElOFRQ3HXPn0OUjbJB6Zax6mYNzaaz+
	r5U/6oEkHPibk1BA==
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929220f8f.55.1797597781716;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929129f8f.55.1797597781018;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7488335f8f.46.2026.12.18.04.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:43:00 -0800 (PST)
Date: Fri, 18 Dec 2026 13:42:57 +0100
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
Subject: Re: [PATCH v8 4/6] Documentation/sched: Update SCHED_DL admission
 control
Message-ID: <ayUqUTPEKuzznEXq@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> + fair-class tasks (see :ref:`fair_server_settings`).

Nit: the label is only added in 5/6, so htmldocs warns at this commit.
Swapping 4/6 and 5/6 would fix it.

Thanks,
Juri
