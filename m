Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032429;
	b=xnFhQmfq4ecXS6VxwvdxVaPfcyRv3OFZ0Z1/LRh1jw5wfB9YRENaoZNtDa8Vex90XWHw
	 /ZMRoGT5U4LFgFvuxWQJW7jWMH/aExUey6BsjI4cQQJc7lG3YoeHQcD8GsCl6ON4Cq2Cz
	 oX0BC69kq2bleCZdsIyWgH/ML7ZwTA3HSyUy+DHWYlld/sz1XO6ulNoauIPYNngYli5LT
	 1GDJH3OY8xTkaLDHDRaqYzI6QBEzIb5XAFC0GAGA6Low3yN6Wx8vuZ0AKPZ60JxTxfZyp
	 e+35txNlPvsWbHreTZiTGkA9RR4uIhtzqSxHDPcZj3IvwwbAtjvnlFp5LI3+JNopfiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=nkU0Mvuk6G2BiAlw2N2EYepjIlpjGCCunYZDXFkRTabLjBs10WrbcMeQPK1svRDH3p8W
	 KKByFVdLDLMa/uJdhs6XxwqYUV9Pc1nrRdCEeQPut76ktj2l9Ctl5u+N5uujGvsVwDWiL
	 +02DOov7utEW1bG1akm8dfFwzr4fs6KhG4iwu0GixuIjsM4GFoPWzoo+7XrQ2A7lsU9OS
	 +n9Hgm4/fWNFD/mhpIOxDrGpwJd6xWw8Xhcp5y6WBM1EVEap/9QS/uO7zKtcYp9Osu0/V
	 Rdhxqn+lQyR+jqxn/jNjFVKKOyfwmcGCj1qLQkBuORWE2wRBsQBG9PYzNlIEE3L5FVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNGYYh5r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A84B606A32A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A84B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CNGYYh5r
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d21051042so681309266b.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 01:53:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032427; cv=none;
        d=google.com; s=arc-20260327;
        b=lZJwD74V2/A9n+3pvuXPzYpObS5TVK9nhBhxJuf+rUTeMGcBZKFtnpyDa742/L0gki
         EYw1MZjA8dqUihQzOPvliZ/nhPXvPI3t4uQYNdCYOHj0+9WtjwIHJ0tkIPmJu/wEn9n4
         ijCdydNQJiGyLlWy+TSr2K8EWS0GJO4E5y9bfv56SNAhz3TvvrfMg8bSYXoy+AiMecxa
         8gDvvOgB2eSa+GDBLI4MvfSXCo+aYV3jggHuixuLA+KMdSgifhFBDwHGCaI3otzcB/+V
         naGIqky7a6MBYGQ3ny8Y0iL6xvfXWesq77Vnhq99+8XrdFnSILLJGfCzRpmq7SlGIYeb
         Y9tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=VHH+08snYcwFln1zK8RRJr53nC3d0WoWc3laqRr2x64=;
        b=PmvKorN6w7fVPoCo9sH7WTdFZuLDWhDfVaxBTh5NonSgMDrsOjoCADMlj4VDW3fe/X
         0/RSU0zMT1YEOTGCiTAZLxxLQclSqr1nXFBDUxYF7e8ydygqLbKFt0dhDrLCAuV6vvas
         IdUYufstzeJDiyesaNuKgZej4si5CA5WS6hEgYptHRtkqdeC7RpNqmUqLJSvQqh+o5sL
         U1EBGCUsd88vkLngcoYBcyDTJOaQD/zsk9ybijEhfi+jz4X+3VEh8cdd5PznyiQD5RUh
         j+JWPCK8WUq/8nkfCMFmcF8+5jm+aiEISIUIUKMUd37co7avx0wIlt6dHoDha74iTQaq
         93Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032427; x=1796637227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=CNGYYh5rd5bK50exzlEvYEVOdkxz2T8Isfws4Sj+YeqzrwQMMy3nEJtZA5hcgy9kVG
         0QmMNRldDozQ4TlOaSFvpl7Cd+t8Ss3b5+aMGObYM701tojuTRcyr6eUEGWcd0yiH4fz
         3RWrHgD6+d8lH3MrfVheo0E5HtGzZpzAp1LF1TLFNMFINzxbcwLCFgz1XePxOdR/uV1a
         ZTeOXJdxkQzCCXV42ldaPmf8SeKpgedP60mLvMr7dOZ1xvPKta6Dxe+AZdK28E8KSfpl
         x7Ipn0DUkTJgeCh6LWl921kR9OncZOUIYc3RrN0/VlsXVWMb9vSPVxgLreqZKi7j0tF1
         eI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032427; x=1796637227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=exkA5uFI0HJq46C8a31/TnRcEc2wUhFICRnxTrEI3trkIZqcOEUR7AWX9spddNU8mk
         IVM1dZUhv2d71/+tg8eV3iENHGe6r0q+G9iX9L0EoP2j+advDNBnsfv8XXj35ya9JTMr
         ZgYQfYer0lChB8W4GSAIZOvTZfK81FofsA6mcGMDmvKJKRhyrB/LVKBOCxtblpuXWSBb
         ahDYZsMwA1WJGDGaV9eW2MdbKuKJxB1RWo0W4FBJazRQ05sRj4Mv8iaEYDOOzaQLOeO5
         Kib+QU5PqnzZ6Zw7/Wz3as6rwFMUvUAruV3MNPsBm1DNynxSBd0HW0RfnE8FFLHU6iyI
         dNSA==
X-Forwarded-Encrypted: i=1; AL+hErHHY2e3vmBhn0mSKwfE7EsBA5jUJhdudN7lgi5NKW4ufuwQU3tQou109Q4h6eIzb1aJ3w93pzw979Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dDCR5pBo26VyuNoArmz5Am58pzsdWkdNLEiLM5wQ5+b4ijuZJ
	T3296W7eUY25z2vaPWgL8TWL7YdhlLRnzuPHIqbskvYIiKvII0e2ilnvqofoJgc+aZQSkZEUKcX
	taQg8Z7LlFraJDZl0yENz2im0UdV+aA2JST130SpzOg==
X-Gm-Gg: AZFdTZepCCsWPLGHITG7pl+V4auxhE3tIbmW3AfzT5D5RR50LiuYZh9OSWtBa1On962
	Ogt/NPHNEbRr1rzwEJl5tZU3FOYuOSeRDZf57lSkCIN6VJ0v4u1DBH5T2c2MU08J0EEAeJCDk0V
	AHMoI4PByJesrmXx+ekBYLLhanw6ljFBbBhjksmKY+hM3DSJjJpDtKPWRl2/eBNIud2OI/MhOcw
	AGTbCoPBTzHwYxnvLmW6A1g9CxXfsl3F5Y+tlL0B9u/alRqyBbovFsN6l9/HAHzN+bnQcUZN1jK
	MXQQfbAepBRkb+2IaQBUl1LCJOJbxAzLG0Kkl5y9VSOZWfgaj3mLUqNQm4ghnB9itHwB1/Ziylf
	T+km6+WEByBcPwkc9pXR6eTqUyCO6Pfe0g6JTGgzpRBDTYZsuCAp3ki3lN8B00jnWJcpltA==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
