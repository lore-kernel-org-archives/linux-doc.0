Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282132;
	b=nYJ+NA2A8+Y0Do+drQmkuHHWP1ezrD2IQdGBu7/ZrgVToUvAGNYHuq8E1/9Eb2lA6ESM
	 JOpfdCtPTS7wTUZaSYydTZ9Ozv4tSRpzvqH7p/lKeIR6OsKnh/ZdwdeUdS+oEPlHLcAP4
	 t3k2j2hFjqmljB5wR4oo0BVBJMRZ0UW6QQmBTy15cSuQESgUfoqr5PEvt3x+5u+z6p+vQ
	 XDR21vICM/NjkVP3oqrt6rLe5SzWuf1UNSCgH1Zz8xdXOO1yunCk4SPzYMG9nTJS3bxGx
	 1O+tDyiXzYYMp/kfkLDP7OFuRb3jdR9JdZ0YuhZf+PoYMkBVr5EhQ9TuvvTYuoJfutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jdyl5qQI7Ebnl1bAdFs/vzZ6PJP2TDvux/33K4czp90=;
	b=JxurXe3ZySXaWXnESlc8eXQhmY2BfhLz/CKbIGhIUZQq5Rl2p2tq5tjZCoMqKkbipUod
	 emILSwrQ5mS8soHBaB79BatVZuJpM/isE3MNepJZdqtFxo7cXmSnSDnsMCoHSs79aUJ1i
	 yiE9Ey934t/ztuLHNFPPsDYNzkUwXQIp3uKXyT+1qirjU6uqVop/D0jgJBg2q6eYMjLBu
	 CL7BbamdrBJMCldwrROVSp88ynG8lzcdTYSHO9wK3VxglPheAuNh0hFit0T9CBaNOdkap
	 D5w9PK2N/x7P/s5ei1p9Hg/i6X2vLrt50vFodKLyhwVXoYOGRO1pqn2j7h1LOB2vqmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=J3xX3CQS;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1872606A322
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1872606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=J3xX3CQS
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so2399085a91.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282131; x=1797886931; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jdyl5qQI7Ebnl1bAdFs/vzZ6PJP2TDvux/33K4czp90=;
        b=J3xX3CQS63anFBJCZoVMJMFhrb9ubrX2+oZoeXnpib1I819ezF40Sm/GXMBJSPstaW
         odyg2a8qMz6+al6U3ZHmxTgtBQzYkpfmrzIFeMgstyuwhf5Hgz2JCcHne87zAYTWnjfn
         WLNV09lAxrZ1bHLfiVabYlZsXx3xWYoKHGvb8nMgWWMy+UCYAEgNDi32cTINfCb8l9jW
         YqtXX/vthhmtM9y/c6qozYt6NJjjHSDzdUJCxhA0QP98ByMncc0M+fMGH6tOgnKQBja3
         RvCBe18Q7fpfPXZuq8cbT/vT7yRVY9L14Y0cbH+HGDp+osQrk69/vGTzv3B2S9HBuwUQ
         aXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282131; x=1797886931;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jdyl5qQI7Ebnl1bAdFs/vzZ6PJP2TDvux/33K4czp90=;
        b=aTEMK5gKnf3KT6GSZqA0mo6WqE2gihERvzwdFwN+FjNElECthEu969tifqTTgx7zHp
         m/cIfr8I5nLqEhqNDPe9rxRM3KKLaeJGbmgadL+e3Dmpcw3g4S6TBjx4NPhkSrUAPObh
         iP5puZtiXdMR+JsEdgbalQ1UUUIk7a4eKUGz1RjNnnkSlqYLTGA1GqzP3OcZL0m8KzvU
         slix7Uk/KKm5EHyhsKe73TJ1BQ6lI+g1mwHNbZayJLkLzv6bNDCbrheQKqHQUGQh8DG1
         JPQeYHHibI9FdGPsxNq0ozgDhGBZZ2jEGsOwUcmHPUcilRFd12cxNUQ3ko6lIXxsVapV
         9POw==
X-Forwarded-Encrypted: i=1; AL+hErHwU9YhkJjkaF0avaLrBVUwVSji1lXMPaW52RRbBPFOpX72A+stBSQcsbCD+GCGGZ3LH8DY6V8AbPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtvU12+XMG9KJzaZ1Lb0XjYF1YFIix/H/v/dHxm4szHkDMzMIx
	cCvW0B0J/XvC4hOyXqdPpcxttlsg4+HfUZTcZXycBA0HMHG+mkklPi2k+pddxgO2yFD/xyafTcE
	zMntPBNioiqUEexfAjr7oE8cMH+vXWt10I8oz
X-Gm-Gg: AZFdTZei8XfvyefNXTl0QGomAPX6RjtZZYtCP3uCzQYtJndGbDtXpKnK114ocy4Igt7
	oCovJIMzjWlMmV9gL8ZQ7HFDg6WtZPanhcUiWhvORaOTY4Y6gF95M6ON86OrGd2NIIhJAcBKIgD
	CAWcoBLJza1WU6tnlKXwtioDFkB70BWnAp71KNLflMdyRrmZKWsHXnVNFzR1kH87w+5YaShfp4X
	s+GkxMc/0EWcfOjGyuOjNj64V+gAggVV+yLDuW18Fa1+jwBnk1kOgAiXRgMVzJJw+oJp0QdAgXx
	9TeGzQ7Bdny5BNAWpeKZSAzDHeCCUwVBTaFLsUc/E1glqqq3jl3iH8exC9cUKmNq8q1tWCxjduL
	ndtb3gNOGtRDV1u9actUoP9Kp9zLAlm8UxR/sOEU=
X-Received: by 2002:a17:90b:6cf:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b8ea032235mr5872420a91.66.1797282130933;
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5dda66sm423000a91.6.2026.12.14.13.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 20D76341549;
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
Subject: Re: [PATCH v2 07/23] NFS: throttle writeback in the writepages
 loop, for all sync modes
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-7-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-7-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209130.3021263.18311408426546464086.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=3854;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=LaFVY2ksCRUPrMRkxLVtpVcpqXzFP5fsa2ZW0HgtThg=;
 b=j48iuDkjhchUNc/zBuseynrhwm+eAtL+SXrbgTGZ0Nu+/cnevZSJWR2FuaHsk5jzr1wx4YZdd
 p/w7dWUop3CCNitaQoW0FznPDIgN/O8vWBMVdVaKVQ8+q4K+/9vSSU6
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> @@ -754,20 +809,55 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
>  		nfs_pageio_init_write(&pgio, inode, priority, false,
>  				      &nfs_async_write_completion_ops);
>  		pgio.pg_io_completion = ioc;
> +		pgio.pg_throttle = 1;
>  		while ((folio = writeback_iter(mapping, wbc, folio, &err))) {
>  			err = nfs_do_writepage(folio, wbc, &pgio);
>  			folio_unlock(folio);
> +			if (!pgio.pg_congested_clp)
> +				continue;
> +			/*
> +			 * Throttle before sending more. On a fatal signal,
> +			 * stop waiting and let writeback_iter() see the
> +			 * error so that it releases its folio batch.
> +			 */
> +			if (err || killed) {

A tracepoint here and at the final send below, with the reason, would
make the cases where a congested client doesn't throttle the writer
visible: here, a fatal signal or a writeback error; at the final send,
integrity writeback (the eager-write gap below); and from 09/23, an
nfs_flush_nowait() context.

> +				nfs_pageio_clear_congested(&pgio);
> +				continue;
> +			}
> +			err = nfs_writepages_throttle(&pgio);
> +			if (err == -ERESTARTSYS)
> +				killed = true;
>  		}
>  		pgio.pg_error = 0;
>  		nfs_pageio_complete(&pgio);
> +		/*
> +		 * The last WRITE may have gone to a congested client too. In
> +		 * background writeback, wait for that here: otherwise a
> +		 * flusher working through small files, each sent in a single
> +		 * WRITE from here, would never wait. Integrity writeback goes
> +		 * on to wait for its own WRITEs, so don't make it wait for
> +		 * other files' as well. Nor wait if the final send failed,
> +		 * just as nfs_writepages_throttle() doesn't.
> +		 */
> +		if (pgio.pg_congested_clp && wbc->sync_mode == WB_SYNC_NONE &&
> +		    !killed && !pgio.pg_error &&
> +		    nfs_pageio_wait_congested(&pgio))
> +			killed = true;
> +		nfs_pageio_clear_congested(&pgio);

I think write=eager gets past the new limit here. nfs_file_write()
calls filemap_fdatawrite_range() over just the bytes it wrote, which
is WB_SYNC_ALL. For a write() of up to wsize, the request is still in
the descriptor when writeback_iter() runs out, so it goes out from the
final nfs_pageio_complete(). pg_congested_clp then gets set, but this
check is WB_SYNC_NONE only, so the writer returns without waiting.
"Integrity writeback goes on to wait for its own WRITEs" holds for
fsync/close, but not here: the eager caller doesn't wait at all.

I applied the series to v7.4-rc6 (it applied cleanly) and ran buffered
writers with nconnect=16, write=eager and nfs_congestion_kb=262144:

  - NFSv4.1 flexfiles, 16 threads x 4 GiB, 1 MiB seq: up to 49.8 GB
    under writeback, WRITE queue time 1.7 s per op, close() p50 3.7 s
    (3.5 s without the series). The DS accepted 1 MiB WRITEs, so each
    write() was a single RPC: 65,536 WRITEs for 64 GiB.
  - NFSv4.1 flexfiles, 96 threads, 64 KiB random: ~1.8 GB in writeback
    throughout, about 7x nfs_congestion_kb.
  - knfsd export rate-limited to ~470 MB/s (no pNFS), 16 threads x
    1 GiB, 1 MiB seq: writeback grew steadily to 15.9 GB, WRITE queue
    time 5.0 s.

At scale, this shows up as close() waiting behind tens of GB of other
files' WRITEs, sometimes for over 120 s.

Two ways I can see to close it. One is to throttle in the eager path
of nfs_file_write() after filemap_fdatawrite_range(); nfs_end_io_write()
has already run there, so no inode locks are held. The other is to
mark eager flushes on the wbc and let them take this wait as well. A
local version of the first, on the old per-folio counter, kept close()
under ~1.5 s at ~470 MB/s and above, with goodput within ~1%. Against
a 12 MB/s server close() still took ~20 s, since 256 MB is about 20 s
of WRITEs there.

-- 
Tim Menninger <tmenninger@everpuredata.com>
