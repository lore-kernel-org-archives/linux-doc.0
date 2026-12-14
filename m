Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282102;
	b=aWdV3pa/gxhZTJRliUj5mh7MG08O243KdCFvCBiBCdIzUVBGNQe23rZFxlNPAmMG6xJV
	 +CaYAe4FfT6io2uKUo4qzNNrXwJj3qbz39OcvTFRJqRnaSjrPxsgXPGX39cB/Vag18O8N
	 Eomi61xsg8eQw4DsFGrExFh3BEJiaH47mGk1m0zJFlAe55Ny/VzSuDIgkYmE3QkJ4pjV2
	 wI6Tyz+F6XL+hyhxXM1H2pPjdIZPl7Hl7xA5mWVSHbKAbpH2gpHrU8lw448kq2FvZEsyw
	 3oyZtaYICT41+CwogV6gCVw2jg2bekC1moKphU8+641uPys/b+pGxoW7StnWzUaTkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jKYgOWfLIXV8vfWZm7oZaNbOqIwiIt40NRwoKJ5Laps=;
	b=vqZRKlgDmHRQUywTdMCBqw7cu4JeRQYKkYTRaneDWaD4XfT3Spd3ZWmq7AM016PZMbQa
	 foo4MpxW+t7V2zMNoneTRMm1w85dXx/RpAgEjpaL1R//x+UkWcNBHXxjnT1eIaoh0G3Ev
	 5GgltgHr2HqRTzoM2GcK8CxB99illgVyVRAP6q45nm1v+aYM85MNgNspby9wTZRddkpmn
	 mHoTm4/c6PrxkeSmLoSp0Z2emuOXqe0r55i1CYfjsOHJMpIC0/hfEiJsi1qMjQrIBwW/L
	 smrN2XzpPjegxzamPiJMmLLTzUhK8XmEyiewqqcIcX7SPUortWDk146pb4lPhfMK+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Likigxyb;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F94606A321
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F94606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Likigxyb
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so2335671a91.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282101; x=1797886901; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jKYgOWfLIXV8vfWZm7oZaNbOqIwiIt40NRwoKJ5Laps=;
        b=LikigxybolDiaTMlsHI6NsIwVW+6xaav78EbemeAsEqSY6+uCy+RNenV+Pt+id2xoK
         /YCDuWGsiiDr4ul6vMc1Ov8Qb1P1TkmrdPlbJPtPG3SzfTUCN+T1dKV6KgXvmu47cTSa
         ORhtJs1pCKvGdSso/3ljGGk5WjwSup6I5XM3KQtXj+WhkKIUQFAuZVML/iX1WuPyTzJB
         sNOJJ0vw3/cHyEJUk+TA3epP/+sYOBtWeP4BxCPOIO+tqrTbWxLr0FZN1y/SQhs2Fv2M
         2QEKyAGjBOR3dBILQuvNZwWNVGCWqHoxcq6wflBbudIdThr8eeNhP8CCtuj9TEFOWLyI
         GS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282101; x=1797886901;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKYgOWfLIXV8vfWZm7oZaNbOqIwiIt40NRwoKJ5Laps=;
        b=tBS4neCYEdyZv8frc/FMMk7pbERPt3dWbk0Qk2f25+uQSbjAwCQ/HkdSzSZ/VWbMfN
         B+m5sAam14ahFUxO/lopKrnZm7szP5Yi/2fzPZLE3AeP7kZJGHdEk5NqhiOOnpcbZEMO
         4HWxhwGzINqziZgJSYQJfgqv4cypQYxaWALi6asXkN9s3jyVB6z0vMY76ayS/AeNaJls
         zF5Hvz9aUtSzI/aey2fGG/OQ1S8ZyDq+/+ZfQLKRAGKpmtWQxh8xAxI8ejyKDjpKesU4
         ZcPcrJb2FsstX3oR8diIl9ovNHlLZBsONuNsdENFeXvWhV8naAetOpHrM40pSwd8/VLv
         XLfg==
X-Forwarded-Encrypted: i=1; AL+hErHG8E0ysbQiMcIc8DM9GHhsL5XqUo01kReSqHm9kIlYOg+ce26vqzjvG2ElbViGbGbNnE+IjWin8dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1q4OlM/1d6Rvcd3AGXBd8xVv731Z/TvNfApoOHfY5h+jmnVQS
	K1NSUzri9leWE4X2QOu9w/OXtvIvDzVArD1h5obiB+jzUemIgDiik+xN+pV1uq6IcdteaNBM6p1
	Mdv1ocBuuq8rcru1dc1C6QrGOr8rS5LemAZRD
X-Gm-Gg: AZFdTZcBhA2QldSh9HqFLQeM70mmfuUGI9BJfCBkAmjmP5+f8scBxG9oLYrpzj5vddN
	To6Gn2R6HOqD/VFAjlFwDsGW0D+A2ZFtQw8xWb26u3K+vQ0Do6cfOVz2OOMNDJ/nfPCycreLeKw
	asXUz8qazSeizXCdoCJESjG4OSXzeuKxgMrYUTTBc5Xys4L7nn6uFfGItXK+RuhQonjnC50cBuK
	JjE5/hxUH7qZ+qWeO/4NIH9xygGoPub+GHi+cG6KRcqhvFGfdtnHjmm5wub+T/aa41LQWxDxZ14
	8VFdTIi72EnbalQLf6wOgycNtdKPp4YXqJTM3OxIKgjz5euUY6Tusx0Z2XrotLRl2kB/SbblmbS
	HiHBy46NxGDjbuRxaPX8lKHokfjDVngyq/EBafbE=
X-Received: by 2002:a17:90b:3f90:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b8e9fdcc0fmr7299943a91.18.1797282100684;
        Mon, 14 Dec 2026 13:01:40 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b91484absm3144000a91.0.2026.12.14.13.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:40 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 05CBF340614;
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
Subject: Re: [PATCH v2 02/23] NFS: refresh the delegation's change
 attribute on reclaim
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-2-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-2-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209128.3021263.6165179013142293985.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=1061;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=ih8W/r2Zx9zWbzluRJhfyjPY3/S6m2z+Rpb2NPv1qpY=;
 b=HgbrqkhnoWIpJwfAJq0jN6dKUeFj2ILcfeA7pv22T42wULajp0enwbcELlRqCUtqECm3h7yqR
 J7EbBCoIZKeCw9kHfUn8i5zt0BPFI/y3B5eO0lynGoIDpxD8zLtDPSx
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:08 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> nfs4_callback_getattr() answers CB_GETATTR with delegation->change_attr,
> plus one if writeback is pending. The server compares that with the
> change attribute it recorded when it granted the delegation, and treats
> a mismatch as a modification by the holder.
> 
> nfs_inode_reclaim_delegation() updates the stateid, type and cred of an
> existing delegation but keeps the change attribute from the original
> grant. After a server restart, the server records the file's current
> change attribute when it grants the reclaim. If the file was written
> before the restart, that differs from the client's value, so every
> CB_GETATTR reply looks like a modification even after writeback has
> drained. knfsd then marks the file modified, or for a delegation with
> delegated timestamps, recalls it on the first GETATTR from another
> client.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
