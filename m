Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282130;
	b=Oxrdl1DjtmtfCqaDg2LY98lPtbIDSikXE6nBQ6oVSroa8n5VtPIMIADHi8nV0BiCSj14
	 s6B/HEIMgO8LPfvNKLFnnvo/RpD8Bx87frrT0nAxfCP6LkDA6R/71WoJ1Awlwq9xEdXBI
	 zE4LODWXKtcClIDPE9E+ZzILhFza5a3x3w1Agv6mvqi9Tchm9j9HJ/bVZI9v/Y6QgDZ3x
	 iIYRz5MjCeeANS6pjirRDv/9WHF2TBul17x712+MR3gyzsuU8hcRZXq82VZcFxGK4Rl0c
	 E3EuSm/TdqBnuC7cplRnKaAs5c0QdcfEpcKgbsaPG+DcrwOETuTDNlnrc24hbefHpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DuuH9DON12TAOVtFcjEJbOjDjmt/qARo41n42Adz9CA=;
	b=QAzSL3BV8A4T6CrlfVCmW054wytipUBPN7QspwKJjtUTEEnFEPIwwW5G+P6K47QH0dcG
	 WI92zXhuWhskIXvp2A6RotZinSv0UDuE74YCxxoNYB0baQXQi9saASqijkml4upLNPZHQ
	 66KHAANdsA7/lK8dI9CTfN+bBz9jkx9xt0C5Dn6fh1czohVPJLBZqqcljUJplpLE9MjHs
	 7S6UvWw+c6hNbNldtVVLKFMUT3T3sx7WM25FnQRpIbRhfTN2BPzPiL0KahOtsRrfepcte
	 14KIQgJHngPRndIFzUC3fP+SJIf8RklVAhh2pKsJqniHBDfg2FZq7DEpDvlk4IUwefQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uCHvs3iO;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F59606A321
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F59606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uCHvs3iO
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so2460776a91.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282130; x=1797886930; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DuuH9DON12TAOVtFcjEJbOjDjmt/qARo41n42Adz9CA=;
        b=uCHvs3iODLTkVbqVcGzLlVG59Tyr8GIXP7gVSSAYAHKrbDuIrUueXKCl+qwrUo8NPS
         sjBD7ovI2fF2uyyQtnrzWq5ugVAl3dbKoOrN2z6T6+FiLHXxXTQFQPS4xmDN/fcjxJUC
         dSUIDInQFbZF9gyW3t9e77UZmqFeRib+Kq6HDoBb/Xsz2bpDemweL9CTSFZogMcTqQDE
         lEGhknD5flQ6LEQnIvuB2JLrIMU26CmgLIe84EfNuoG5E1gsqDeMvNmL4rR+dhX+QTtO
         3AzX/XYmd+6QzBXQzKGn2ZQ4gVI49HAZsaD4WTz/k9SC7JPTKlVqK9jvreWYBRzbThMe
         clGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282130; x=1797886930;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuuH9DON12TAOVtFcjEJbOjDjmt/qARo41n42Adz9CA=;
        b=bTKdgA6dYI8ls2D9d72QAKxzqfKi6VYgO2xK5aMcvazN7niLf++b2GFPw70zDnYpT+
         LU8KYvN4I1z1ixLl6lhfwzUozYufbefY4mgOVnLb7y6133dvbo3E7zPvt7yPhybDV0t+
         5Nv6CKlIajRQhEnH522tE6LqlzaHktfmyQ7IZND2H5woP7L5MCHvvxWuccNq7l3USv3d
         2yt8sOAQPuhpYSPZYQ7c9HCXo2ZJm5o8yJS30pJ275CPC+KqTZqjwVyz6NWJYybDaImF
         DQNAiy3yg0elonB3Nf4vvO69z0h9ThW10L2R0u2D/CoSr99UUMFOMty2vAaHJklgRz/q
         1zgQ==
X-Forwarded-Encrypted: i=1; AL+hErFVISjX1P+rk0eLT+Ku93OKppll7njjzCkVTFhePjy9svOkbS+PHzQlEZcyRrDNjIUqQLTsvGAEXU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMc5gKX99PQAuY8tOO1YVQAHUR2FTQ0/SmlFThbrHR+keRn8nd
	KTK9//dLcGzVHYJ0q1RAY9tSPWoh5nxmWvOhSc3TQBpb/g3XINLiNt0hrX6KQwYL/8fWBJELTIU
	NR71LsJqPXHfwJl0nGxLcjpAVKCmD1Hm7t82W
X-Gm-Gg: AZFdTZfWJtL9PYZGWdGUFWnE6+APsM33tooHQqC3hY2wvRUbY3hR4QzlId6Qj9Szpad
	xtk48KWQu3G37druDzSbiAUOjDMsR6MgE0zR4a8IX1QELCA3I/4PuDUOTAnlCp8sk9MBfgr0g9z
	scoou327hbKIc4jT0P8rAcx97CWit+ftPAI+HnR94mI6ao3KQW0t/pWKbVJ0O8IPYLW7ZLgffw0
	1ZAbrVTHHMl9xxoRI7fI1243QHqO2GLKEYiKVoJ2OwvxQLA5TEYeKvA9jhZHtzTB6ca0COI6TbW
	syKzliY7k87rEqT1yuxiMmzgWMEguvcJpD1ZsCYTicEW/1NNvIBVS2qI9OPcA/RZdcNrTg2QfRd
	93/7vg39kxBmZVviVv/Fwt52ZxOb+woclQU+vOwI=
X-Received: by 2002:a17:90b:5185:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b8e9d2be74mr6390493a91.1.1797282129915;
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5dc8c1sm385663a91.5.2026.12.14.13.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 0BB7E340697;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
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
Subject: Re: [PATCH v2 03/23] NFS: add tracepoints for write congestion
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-3-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-3-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209128.3021263.7015095258795561487.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=1284;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=pNCvoKzpO4j+QOiZa2YLU/mjqihXxpd9x0Aj2Ki03jc=;
 b=vRoKUucLgMTLy0ZRYZY3XGdsI4yfUJVomhK26/mre5N0fWaHpxSnkFAFNKvo6PtdB0VYV2ZpA
 YfWw6WmJJYUDSTK0jYwmhE9RAvKFEae4Yt+GJkPLB0Et6uZcOq455Xh
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> The NFS client throttles buffered writeback once too much data is
> under writeback to a server, but nothing reports when that happens.
> That makes it hard to tell whether the throttle is doing anything, or
> to compare its behaviour across changes.
> 
> Add three tracepoints:
> 
> - nfs_write_congestion_on: the in-flight count rose above the ON
>   threshold and the congested flag was set
> - nfs_write_congestion_off: the count fell below the OFF threshold and
>   the flag was cleared
> - nfs_write_congestion_wait: a writer found the server congested and
>   waits for the flag to clear. If it has cleared in the meantime, the
>   writer doesn't sleep, so this counts waits started, not sleeps.

I've been chasing a write=eager stall and these would help.

1. Caller context on nfs_write_congestion_wait: sync_mode, background vs
   sync, and the fileid. I can't tell a flusher wait from an fsync() or
   write() wait, and that's the distinction I needed.

2. The wait duration, as a wait_done event or elapsed time on wakeup.
   Without it I can't tell whether close() or write() latency comes from
   the throttle or the RPC queue.

Just suggestions based on my experience. Take or leave them.

-- 
Tim Menninger <tmenninger@everpuredata.com>
