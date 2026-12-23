Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053246;
	b=yjA3I1VjCO2AdUBcrrw5hpxrK9tTZfpz1mFY6qBuS0eODPnAW0W/rWr+LJirRMVRKYgM
	 vEmWcLOecKf6mBplYI7dBrvRUN7/2ADJUlRvLNd7KWpylEaFZFwtB4M71D5xWJPp4TdvA
	 lmo2cz9Lg7eKNDBu0FPrBegWp2gHr0gDjrecRlp8s6yQht+nQM9gtt9ZwProrn+jrj3Ty
	 zv8szZWIBB01mBB2ECGRlM5oqAmUHSmRV8Cf2mHA95LelPVb9dwlwNxW4yP24Iehva3Fd
	 GPduuB9tWJb7J0R6y4wnCA897KMsh8EN6OJCLRZO2dXQ3318bMZtR+F9EuDbA1FuTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
	b=b2K4AQHCJBz2p5P2PbBxQu/a6qpJRod8/DBo3F3NyT5D+ox0km0joNHNSIIN4d7dHJBJ
	 1NeRkhmOIPTmwk+4YaEidvfM/mN66OrC/AKqGNJHdpHvoqVNPXz5/7EsKQ3Nxa1u6M0cu
	 3c4jDjR2Trj3Y4vzRbpXqkWbKYa7tXoBhtyU4wOotBYBwBSxWeBS3XgkkJ6fZO5MdLlYs
	 ik5gWPMcnsYx7SU2+73u1ZChW0OgishbboqQdWGIWjLlhCFFZTfNe+hz88UOj4jDFrkD0
	 fjC4MrZjJJKirzYhLEW+DANNnYhlyV6fO7FboFjlQ15QsyXaxsKQdp8D8jIGfFdHMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M8RrPInX;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E48606A680
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 19:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E48606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M8RrPInX
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso2917141eec.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053245; x=1798658045; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=M8RrPInX4Z5eZzMCZBko1xjq15V5PD7GGKG1gyLS+rjGKMLY87AjLjBbl9JzmGIf62
         X13rGqzJIZ7WG1dAUkmYfF9x5um8e2IV2reONALk/vIvX6+OqM/pOA06ADDhXQnWCoDq
         JXc56DigSXYHKNkkkgZymoPEEvwMwHdvzSiEbxs2F4L615ozQumtBhWMJfR1VhF1ByuV
         aqQ6brxMZYkW6Rzdn1WXglJSdw3H9K6oKxaKsD1Tw2LMkI4O4y6hLvMRI8Jv0rPJohHa
         pSPvNMOb8jWwRfQ+JY5e7W0xKJJ+6R+pPN9ebfhCJc4bBeXgv9sgPFGK21qvCMMroQjn
         YxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053245; x=1798658045;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Vs9zQec8UE3hTDA1gT2Bas0wOeZEMK5+lNcoiCiTK0=;
        b=ihFG8bxU34BOj9CuECcMIzL37h8ZAgSWDnHqNaRzGbKe/6wLe695xz0wKKQO1ZUn5l
         X/8+cK2EqzCwkrrQtFlCbzIg0zO7buq//4W2BqnitWT4x/fWTBD9hdMVRrGcxqPW5iBz
         +pB4wVWfp6nyMqe6/3UYPW3bxhKllz4YlOvfWNGznpbyDRLQqteMQRhc4RUUTn1jvbp0
         2h2hIA7xEx8FyHfEfox2VoEW4kIScx2Ttp+QNAbyOQtbIw9l8pFmWzzWqsB0/noozQDa
         mN2KNESu1PjL6O2dtFYRXUZjfCt6FKGfP5ag/Hyf1WHMJf/31KzNSxm7DgKaNkHfiLg8
         aPXA==
X-Forwarded-Encrypted: i=1; AL+hErEonJ5yyn2dGk3omZBIkHwKgbeahQNE9nG2C/LlvZa4/d6Bnwt56fpdcwEBu6IQlk4mP3T15mtU2DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7usCaSVCn3shswQoRQrnmQJb8GiOp57OUe0j/PIjYGFwhVr2m
	jm60c1q+P6bBkh+z1A+Sv1nlbFT0v7MzNJDpXOTM59mTAgI0heBTNsyLKR7kuuPqqEorCkqw0pj
	9ZMYu25n1qnae9tHOaA==
X-Received: from dyrv48.prod.google.com ([2002:a05:7300:8ab0:b0:38a:dca6:1ac6])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2211:10b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38b27915680mr5746441eec.23.1798053244745;
 Wed, 23 Dec 2026 11:14:04 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:04 -0800
In-Reply-To: <ayi7wEk7gUHQGZx7@infradead.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <ayi7wEk7gUHQGZx7@infradead.org>
Message-ID: <20261223191404.518457-2-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Christoph Hellwig <hch@infradead.org>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, linux-btrfs@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 20, 2026 at 09:40:16PM -0800, Christoph Hellwig wrote:
> The disown/own API looks good, but it probably should be split into
> a separate prep patch, with conversions to it right after.
>
> And from grepping for rwsem_acquire_read there seems to be a few
> other candidates.

Hi Christoph,

Sounds good, I'll split rwsem_disown_read()/rwsem_own_read() into a
standalone prep patch with the conversions right after it in v4.

I checked the other rwsem_acquire_read() and rwsem_release() callers in
the tree: the rwsem_acquire_read() sites are all on synthetic lockdep
maps or non-rw_semaphore locks (blk-core, tty_ldsem, jbd2, kernfs,
ocfs2, percpu-rwsem, zsmalloc), while rwsem_release() turns up one more
real rw_semaphore user in kernel/bpf/mmap_unlock_work.h (which defers
mmap_read_unlock_non_owner() to irq_work). Converting that one to
rwsem_disown_read() as well will also let me drop the irqs_disabled()
check on the trylock path.

Thanks,
Peng
