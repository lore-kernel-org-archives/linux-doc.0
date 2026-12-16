Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440624;
	b=wQj4TTFoCzEYRi+9OLWEoXl94b8xOxADVptTgW/FtuAeyTXEKFnJmavT3Z9GUae/jE0Q
	 8GFBOZHjFLWYUH+V58kRNMEbdJWvT8BlMyq0tVlSPn1oR/2+9nbamJT4nHBfVEqgBFKUa
	 MCcbMzmGefVTLEne9DpEQx9H5VXwjDpBJb+V1SyS2VqY8re7tgC2N6qBJqoCPNd/3VfMq
	 psd63GADdIcjS4q7t06dLX6sfZqPdKihr+Hs6oJU6axiHBJqLVsl0QyzFZRpZ22YJZkyZ
	 lxg9rc7/yuG5+JUNLqgN+n4UO8kVilpcJi5iSV889CX0rEqSGQ4kPqFKOQd/HZjSoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440624;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
	b=Pb1nUQMZuAX2gibhZ9pnMha7z/jtpYIr49Yq7am7qPgHAgkee4cVlh3mW5Xpz9qZVeei
	 gRWEsHx+AUqHT7ZzqL7KjCF/H9p0aX9Ebm8wvlsFBnNe4b5bSrU79kAmpokwRe7MeAzT0
	 oUBc0/wSGQinJeedG/oheJWPaINHoPDWToZ8/wYZbZK1Jwez75as0MGEC7hdPZiQNAfBj
	 +TmrlmimncbbDuGfcLViKaPHtstYsbXG/PqNoG1+4MAvWjwel5YgX4xmr4/cvAmVy2beH
	 lPW/w1xOW4sAbaTLyDUszrn/cz41JpGSnTNrR1w+/eHgGJIn4YDgVf8pv4mhqAeFTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X4ZFVYRE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDuKUI2L;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E72606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X4ZFVYRE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDuKUI2L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797440622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
	b=X4ZFVYREp7pOuI56JrqMlIkNGDd3wwOKLluzr3d2r9uS00gwdKk5tVfx2t9A0Em+aUPJ/F
	4R8YfyEuoubKN8BvjUtZghBn/2IFR4Ki4sjeMNirEv4DSfgzsv8AGp5fSuUzBoG73bFufp
	LP5AYW2/PZAEBtq0/x+v3xr3sHe5jwI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-88-vbuM5u8XMoyIDD5UTWfvZg-1; Wed, 16 Dec 2026 17:03:40 +0000
X-MC-Unique: vbuM5u8XMoyIDD5UTWfvZg-1
X-Mimecast-MFC-AGG-ID: vbuM5u8XMoyIDD5UTWfvZg_1797440619
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so1522498f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 09:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797440619; x=1798045419; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
        b=TDuKUI2LbwzW8PN/aaIBnVa7Bi9rN+/2mS0fmEISXmPS977xI5lUWpuiXQcMVxSIIQ
         DtvFt4l3/J0hadFxBMdvHVbdisTFe+8qpniQNSUeHYd8kuRn8J3FLOeMb7qnKeCJHxpz
         9eLN9yDB6LCc9hm4xPVOQMUmW8p3tIPQYs0VTcqw6wlmEbu6d9/aQ2/EWiUG8sKq6voW
         87wVH1mPvcuJEd58vzehx1vHD3sFbWL45OFmklOadhpM3R0yJylfU7zsc92+DuyUNT75
         zJRiuoI3TYUeD0Mo2z9zzvhfTLVfiIzVcOgMNX69cXao7vN0lF1Ja/OxWSnsB2lBJmje
         7XCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440619; x=1798045419;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwLjoI/kMj3A7r/fNhRfSRxdGAfMCudazxrB2c8JxZs=;
        b=w8sqqpVAiZGZckOfKekWXPiY1DS9BRgdEsJcv4baDyxcz02R1/4REK9clPbUTf4aJo
         o1vSa8MjVSURo6HDYkpOWqSiLpa+eGA24dQtDhmiXX3YKoRg7bLH7Ph9J9deGOyGBpfd
         Gqv4xHd0X05UP1a8nqv+SZ5oV8YL2odoSCVmb/6YFP0japgESmfdJcOvxkCcLZV6oj+M
         +izZolF4vzUU+HYJbfmGAborPIp6IpdF6OyI8Z77LkbtztNUjT+CAoJxnS1qjLhYIL0M
         7EZUMGvLkJnEz44UYnkr0DWnCnbVDYgnqpE8okm8qsokmzSL1wQOmYuLM4KpymcN6D+8
         EScA==
X-Forwarded-Encrypted: i=1; AL+hErFhtR3QldDalLEhpTlcnflQeI90v2YuFz6eW6LVdAO58raazabAW21+bCXboamJbVYp5PaDSR6w9tQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeg81tc5oPfZcrUOUrDmRKVw+BhcCkDvJmwo7oj5Eo5Crn1vIm
	49462aoTUzNrXW3WCHcMYnZKoBsXtsJ57NGm8XtZg4Han6TCh3k01kleVevTEcl2VoJfxHd51UD
	6JxY2z/j+JSoWgKrixaezVcs5mcFJVdnO1cEgb1CUPw++UV72EWGgxGFurfMXWw==
X-Gm-Gg: AZFdTZcOA47wtKkJISYUSE3doDdiqnpos5C8shIVO3/20yM6VUFJ7UNABcy4Hd9RCOY
	yIgsT7WUDihRW4M2+HYIETdOBByXMMKj9GBW6xyaBveE+/K59wxa5mSJrDZLMd5wDhTlBGRWLv/
	XTROoJLlhd5HGol4DRX8braCh9yRwCNTWc8zwFo0/B2YrYG81W0bxa+jg/D1a2bsfi/PmurmyVb
	Q9iK9rmAyLxDiS7fn+DuTTEkVoola5Qy1zqscHIga5MFJJ9YE66hj2J17F/fpqzWLzen+s7SHDh
	tK1BBqEZ94Qllml5+ezJtQq70SXP3gcYmrUNDLz06TnvNRYycDi4WZrGGXo5QTrD2T3jzkJ4TcD
	7/wjDGqeQqe/SzD9hkdHywOygPfUOwWd7sSa5eH6zLq8cNZXEZWbUb03s8p1VpH87CbmBi4qAvp
	oHxY7YVKepImetXg==
X-Received: by 2002:a05:6000:2886:b0:4cf:418d:84e9 with SMTP id ffacd0b85a97d-4ea7ad5e15fmr5214770f8f.1.1797440619168;
        Wed, 16 Dec 2026 09:03:39 -0800 (PST)
X-Received: by 2002:a05:6000:2886:b0:4cf:418d:84e9 with SMTP id ffacd0b85a97d-4ea7ad5e15fmr5214706f8f.1.1797440618770;
        Wed, 16 Dec 2026 09:03:38 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm135265f8f.49.2026.12.16.09.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:38 -0800 (PST)
Date: Wed, 16 Dec 2026 18:03:35 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: mumumu0722@gmail.com, Waiman Long <longman@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Tejun Heo <tj@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: RT/DL tasks in isolated cpuset partitions
Message-ID: <ayLEZxaly9N6tpYg@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144347.294504-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261207144347.294504-1-keisuke.nishimura@inria.fr>

Hello,

On 07/12/26 15:43, Keisuke Nishimura wrote:

...

> First, with deadline admission control enabled, no deadline task can be
> created in an isolated partition once there are two isolated partitions
> (or an isolated partition and isolcpus=).

Right, that's not intended; it's a side effect of all isolated CPUs
being attached to def_root_domain, so the span check in
__sched_setscheduler() / dl_task_check_affinity() sees all of them. It
also means they share a single DEADLINE bandwidth pool, and RT push IPIs
(rto_mask lives in the root domain) can cross from one isolated
partition to another. Giving isolated partitions their own root
domain(s) instead of sharing def_root_domain is probably the direction
to look at; whether per partition or per CPU changes RT/DL migration
inside multi-CPU isolated partitions, so it needs some thought.

...

> Second, ... RT and deadline tasks can move within the partition
> via push/pull if their affinity allows it. Is my understanding
> correct? 

Yes. Isolated partitions only lose sched-domain (fair) load balancing;
RT/DL wakeup placement and push/pull work on the root domain, so tasks
whose affinity spans several CPUs of the partition can still migrate.
Waiman, that's why the "should not move" expectation doesn't hold for
RT/DL today.

On the doc patch, a few nits: please mention deadline tasks as well as
RT in cgroup-v2.rst, and in sched-deadline.rst please avoid "do not use
isolated partitions": a single isolated partition (with no
isolcpus=domain) works. Better to say the affinity must cover all
isolated CPUs when admission control is enabled, and point to the
example above (cpuset.cpus.partition set to "root") for pinning.

Thanks,
Juri
