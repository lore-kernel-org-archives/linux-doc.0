Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615844;
	b=FqBnV5XlRFt3Vqx8AipL+7bnucKx/bYcMzAyZX9iH2xP2HZziN7FAdB0d59M0G1n6wND
	 g5rf/YzUqKsEbjXcZ9vQQMCNAM2rlh4ZO4FmiJVEihyFZHl+7TYgiN3849zcP9ZQc7vgY
	 u32dMnBA5PUukNL390klyGLq86nK8f26bAZVnaVYUE7yKVSD8kLXZ0E2uHV/yG3fdwa1S
	 ed/SoKdWicgtxd4Yyh5qnpL9K/v0jG0QM392Fj/wI861LsQcHctdcWN6A9LRhoPCJBzsB
	 pamJN07zAitXWzw/7XxR90r3qT9JArLi+bXZCk5l4j2kxSO5rTafhXUDretXQn4sqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rRf9tFqrRnYecJGuf9n6eUr9VcjcQIvHq/ELF5zx/ks=;
	b=b0ph0aOT+YWA2t+6e4N1l3UyqA+wIU2i2I1K1Q1mLiT14oZ/t/tv5o7ceGqAhTPBFVSf
	 jrwME1VlCPJQ1p05/WeAiGHQIWf2BBjxygLND+x9x5GdmmN3SttiCbz4O7QkXeznR7mmS
	 ixTrjoPKaT+Auitho56GtRi0CwhTt7NookeH6FhlAkS2auuis1X+hyigXgIBJFfpZmtwJ
	 0u/bu4tzAWwADm6hzupxhOnrnmqz+45vqPYNGLjAFzgRtsXax6Vqdtx/3S4ca/Duc+Mdy
	 xTLf74qgDflfkzhL1NdURIQwRaITABcLDZnq/quHYD9U2WgVoHd8Ani+AtxzY2+V3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=2Zp7ulv5;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA66606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 17:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA66606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=2Zp7ulv5
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-77bf892b496so623385137.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615843; x=1798220643; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRf9tFqrRnYecJGuf9n6eUr9VcjcQIvHq/ELF5zx/ks=;
        b=2Zp7ulv5PUjMccOabjugSwSFBrPymUduB3vNreLCB8tJuajAsF3AXmIkfXkgDAayex
         A5M+NR8TOtZVauCJW7NknsS6yTkf0a+/51UlC9yN/N7jkjhQY7GEGU4PTFzVS8+SKqkk
         J0+p/AskMkpxsgUIn5S5qx1+7XUPZO0c4kFu+PxohQ5vfzmqOoMQOL9yEZRV4gV1KMAb
         f9FsurlbVMtkrJT0cgA31bTW+iJ9QTwu+27fm65q5b6bbjhU6jAhlhDXVvoq/Dmpjttt
         DyOoi6mpm+i0KjQrkPh6yiEL1mtUg7sgiP+wxFtjTYOdC5N90ABjmhLEZGwv9I0pBtk8
         N80g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615843; x=1798220643;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rRf9tFqrRnYecJGuf9n6eUr9VcjcQIvHq/ELF5zx/ks=;
        b=aqrKCTDxxOYttkmQ3FxKschtJXTE88ViLhy+D6uJ63UpiNd8YyotI9zkxsFATEJzAG
         PgiT9VXL5tHtbumn6YirdI6tw8x9GmjN0XqkeaZEiio5yH6jn6HrYE+avVNWYGo59Ugu
         gz2Xm5PziDSxN20yLdC1kDmYW+cd3ZWl2uYqSkeVI8tcdvFLGF1H2zJbuNG6IATvLybA
         lOItpmmw7CN17pTfSmfwS+xQdAboD/cZkwhxGJGMgWMMBvaJvTc07PWqVpUc3oqKl5Z8
         HmLHQsRTDelxkAehVHkJMuSnZPbja6yla2T7LVYHBADQIEBhqFqq800FjBXRCQ6F0dff
         WxUQ==
X-Forwarded-Encrypted: i=1; AL+hErG0pRpX88KMJuXskMnQSO6FXclkkn9+c3KZrFyolPF6WUvzm1Zc50YNL/u+2glzUex6WvwGWCzO+6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGdGkQUmG+cfYb/SLUh09VWmK/UtFwI36borbDlZrbQRvjbvHo
	6IY2UbQTtJolAHLEAtXUVlUY2ftpmvJDsdn5JIngEm1mEmGKHgxCsjcPpvFbdKWdGDXg2Y/DRpm
	Vf5OdCdNns8ye15YWpRWLAvI/ZrzwjP9ERvO3
X-Gm-Gg: AZFdTZc1Mbaj+HpGOTeelj0vd5QtX8+UApg1e27+CcDL0eeX1iV51yYXJkzicPvwvkW
	91zWLsB+g54dzHsMpiDQzOZPJEWlt5MSe/ix9NqKPtwc/7jFmkFQLjOafPs5f/OKuFeay3erJ3r
	NCoVlouJaQet0THDuKccGNRzG7w1xhgCTBSTddofYNvCFWgH40UsI75aujyo7Xqmd+TAe7VX9uo
	k26yyqial5Chfl5D3h9Y5sDy+ZcVklw9elqUHLzSt7j4gX3BUhlThIPFvyE0+sZ7xlyl2p6aDkU
	KmhJoBCu1HbSQtFGImOzLVA1HtAs38vojnfXq6Go6SKiYlotIFg2CypYZlYdLPRupn71xAIneR0
	ReJzW6x6uowR/3TNxVWAq33UdQcd/y/GWJCkI2NqMhcLxPxvo5Q==
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd76d045d4mr1841811137.29.1797615842569;
        Fri, 18 Dec 2026 09:44:02 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dbc059f2b3sm270248137.28.2026.12.18.09.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:02 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 97E143401F2;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 02/26] NFS: add tracepoints for write congestion
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-2-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-2-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583894.1466430.2439804423567039637.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=1809;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=6b83vnqX28orsx4AX2uKVWnixsA+gWzZedCWMhnkb2s=;
 b=EkUOMf8De3BTkxjDIXND0en8kULKF2zgxjw30HkkjTz115MFMarlp6Jc6P8cr9+yVKb53PnP/
 BPd59wNHxipCQp4W1GEbK8EN5ymnY+0R7l9edZL7OpOibicxKP2oKgC
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> The NFS client throttles buffered writeback once too much data is
> under writeback to a server, but nothing reports when that happens.
> That makes it hard to tell whether the throttle is doing anything, or
> to compare its behaviour across changes.
> 
> Add four tracepoints:
> 
> - nfs_write_congestion_on: the in-flight count rose above the ON
>   threshold and the congested flag was set
> - nfs_write_congestion_off: the count fell below the OFF threshold and
>   the flag was cleared
> - nfs_write_congestion_wait: a writer found the server congested and
>   waits for the flag to clear. If it has cleared in the meantime, the
>   writer doesn't sleep, so this counts waits started, not sleeps.
> - nfs_write_congestion_wait_done: the wait has ended. It reports how
>   long the writer waited, in microseconds, and the error if a fatal
>   signal ended the wait. With it, a trace shows whether the latency of
>   write(), close() or fsync() comes from this throttle or from the RPC
>   queue.

I used these to check the eager-write fix in 06/26:

  - on/off pair up (480/480 in a 4 s, 16 x 4 GiB sequential run)
    and report the DS as the target.
  - wait/wait_done pair 1:1 (7462/7462), all error=0, and the
    elapsed time made it easy to see what the throttle costs a
    writer: p50 ~4 ms, p99 ~14 ms, max ~86 ms.
  - On a write=eager mount every wait comes from the writer itself
    with sync_mode=ALL, which is how I confirmed the fix.
  - skip with reason=INTEGRITY fires for small fsync()ed files whose
    last WRITE goes to a congested client (617 of them alongside a
    large eager writer). That's the case that couldn't be seen
    before.

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
