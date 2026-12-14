Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282105;
	b=zmz+IVptbo4X0M03qPVbqON++WS02m3Gg1MAQmiKDrzmcqGrkr80QcM3tcRqopE7MzcA
	 06RFd0h+gsGTJ2XuagZjDFGEGFMp2UZEQLbJYfNggbtSHH6JEmA4ZwuH/QrjX71fPWRd+
	 xTcwzmdv/iIfMjRGvp0zRSvyddaFsuBr4UhH1AIHF80v5tOmY7EpjgqyNoOav3OlE4uPo
	 BTGCZqheLIN0Jrxp9DMLqUaTmqlsGU+5bltx4x4EWQ+gLDkUb8K1GJzGATy6Bk16Pjw6c
	 eDQRlrp4blwxypsZqUaa3g006UJsetNdo4YgMlkGEH63rkLp13C0QddnQKAuHvrz81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x5tzCX2ZapEkfpIf0PcSWPIWM2TITQ0iUJhsQx7jlcU=;
	b=M0b3WuL3kGMpef6EZmWM4dXFX9/jkaeI1z9jVfze2i37MHD63KcOuDp19tdISVlPnPKE
	 8ZSu5l4MrDe9+yO43DmiuKNaK80X78JTT0PvNFwJcnbMTtCJJHNdHSm9WH3sPatDgRl+8
	 XoCUH3undXuIcFdWcxdQxJQhWUDnlEtyspWorsZkRKMElyFPyD2uQ+riEkf+yeAKOSFAN
	 92kf6fiWlfR/+fGRiF+/Z4VaKik9L60Ch6JVSaEWI4xtCSGtweygLd5x0hU8nAx6N3d62
	 TuxEnKGFv8VOEsC8knp90iSTvCOKQ9O+hwHL31pISbHZHbI+dDqCa9Q3Jn49mQWhRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=ZadE5cYs;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997D7606A331
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997D7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=ZadE5cYs
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b931543721so49157a91.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282104; x=1797886904; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x5tzCX2ZapEkfpIf0PcSWPIWM2TITQ0iUJhsQx7jlcU=;
        b=ZadE5cYszost85tPb4PFl43+0xSrKqFIVkAPAPvU2cTodexMg1mefwu5lSzUmzySx4
         gncpU1P7DT08pQ4FD4haIMhDdLyVQmOCALfTXf5LbCS5+WodSFo489IsLmWHfMg6X3wq
         BQ8B4lc8PiqBPd0iIXz3wIpxZvo0cFwB6v7CVAB6JEWTxyDrdiauYv8kpmV2igFEifcS
         X9KnUcxMSu2+TUF5ANrRDRGDuYiCUI97aHO5uOML1aML3GSKd4LhCuyM6O0eCo+1iyIg
         G/cBEbFcnWtlJWpp4imY/cXNY7JvJlptAO1JZ8unpzm6rLE1y7m8sZzj1EXTDowQGQRl
         kpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282104; x=1797886904;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5tzCX2ZapEkfpIf0PcSWPIWM2TITQ0iUJhsQx7jlcU=;
        b=tcI0zH9whH0a9IYKfWnVOY6rarBqm4Ppi3KyxLVpzxeSox/0Nte6SFgFxf0/GMVzau
         Z1TtcFTFytXjLGPwREef0LjBMRnTRcM9cqRUhOG8HR5l5+WRdQ2h2HC87qOf6OWFPs5E
         QkLt27YFovKqK2Q8SXuqddlQjReB3rpH+dQrT2TNAUeMLrR9YfF7Va+SE9KcUukz0axU
         PYDw9UFKuDoiRHl14rHzyrCTlPWcchUUayxTYnRE8Qo1sCSqk8Hi9s05QNjtlE1o5dzT
         2RLyO0CpQLg7wu8luA1VFSBj8riu1j72lsAgVSYtTwMO7NJVRQdd183L2fZqiyqTWkFq
         WI1w==
X-Forwarded-Encrypted: i=1; AL+hErFQdQtDHeNVaeYuBp6cqEc4Be7/nqUJ39dEM6hd3LybybFrvTOuFYcek6gxK6K2EPBzzlvUnbAK3T8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ6SnVKD5LxpLoV1/fqT2q2YRj2zF/HSbGrHdfrhynhndNfu2a
	P+2n7Hj6EbY767VCMqYddQctIPsbkxZXgHwHiRY/jsFoKTGQ/JDdIPKRn+CcF8j1zruY1vh9v0u
	8x4XMogHrYgUP81zqyjXK/FwzZ8kuIvtxIuvS
X-Gm-Gg: AZFdTZf/4LOduZPnpgAVUce7kpV0kyhYX48hevUngITDHsh0zOYXfS1g0E3vfugSCLl
	i5WqUfnbDjrnPMo/iuXpHUA0fYP5drebLFuhxo3uxTxE2J3WHgI0zCdb+875xeg3grL97hh2xlo
	bXPUxQ5T6ZvRLyUzvVmavRQU7by4BUpo8nXEHz7eTM+O+nglwSUASy0ZYfMjX6dOWTiDJya+P/7
	gbJKsv6bdfLvH2OnZphUh1sJuRFd2ap9eynAOiHei0l/qClKsmgCdfaUiCHZdH3V3AVH9LanQzI
	hgUHPROpP2LbB4phUk+mE5SbsgFBek6Y7pJEzO5ozqC8wyXgLLjTk1gYGHR52WkBvMIVMlKnFQ6
	1SbnhojdZ26goo13HjMKq45dpARCuQxYk+QXbQ5g=
X-Received: by 2002:a17:90b:48ca:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3b9312e9b95mr195832a91.21.1797282103955;
        Mon, 14 Dec 2026 13:01:43 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5e9062sm431972a91.7.2026.12.14.13.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:43 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 4646334181C;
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
Subject: Re: [PATCH v2 20/23] NFS: write back before returning a write
 delegation
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-20-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-20-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209144.3021263.1236089801173119659.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=2023;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=EPbjxfJd384PnBMtREftLjdgDz5AiAe+M4n+CQPDS4c=;
 b=8+ikS76XvkumkWPuroZqOBBJ37BXjHvEQxI+lZr9UgAQxf6neVfbJShp5vNB1QuKMnMDusxNL
 YoOpx1cfsxlBvrC/ll3mK6Y9tm4qImZw60enNFuwdmZ65Y+hZUhkBsM
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> @@ -636,28 +818,46 @@ static bool nfs_delegation_owes_writeback(struct inode *inode,
>  /*
>   * A write delegation is going back to the server, and nothing in the return
>   * path writes back the file's dirty data. Close-to-open consistency covers
> - * the data written before a close(), so start writeback of the data written
> - * before the last close() under this delegation (see
> - * nfs4_delegation_defer_close()) now: once the delegation is gone, another
> - * client can open the file. Data written since then is owed nothing yet: a
> - * file still open for write flushes when it is closed, since the delegation
> - * is gone by then.
> + * the data written before a close(), so write back the data written before
> + * the last close() under this delegation (see nfs4_delegation_defer_close()),
> + * and wait until it is on the server, written FILE_SYNC or committed,
> + * before the delegation goes: once it is gone, another client can open the
> + * file without a recall to hold it off. Data written since then is owed
> + * nothing yet: a file still open for write flushes when it is closed,
> + * since the delegation is gone by then.
> + *
> + * The writeback runs from the nfs_flush_async() work item: it can't run in
> + * the state manager, since it takes folio locks, and a folio lock holder
> + * can be waiting on a WRITE that needs state recovery. Nothing waits for
> + * it: WRITE and COMMIT completion report when it has ended.
>   *
> - * nfs_flush_async_start() does the writeback from a work item. It must not
> - * run in the state manager: it takes folio locks, and a folio lock holder
> - * can be waiting on a WRITE that needs state recovery.
> + * A mount with nocto has given up close-to-open consistency, so there the

This also gives up CTO consistency if !nfs_delegation_defer_return(),
which includes kmalloc failure. I read that as giving up CTO consistency
under severe memory pressure, too.

-- 
Tim Menninger <tmenninger@everpuredata.com>
