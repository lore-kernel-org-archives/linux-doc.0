Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282131;
	b=WT8agYaFTkSjVUZYpMHpyZu8D8voFbKiLk8f6dbGX+lTJOxtgCDv5/EYupd6/MxKPSQV
	 HfAuZlD9B4bmAKGxNjM2VukxCmgg7KBBMxOQouEUNBo1CPc3xuc/mqFWzSw2Aaqt3V9ha
	 pPok7VjAFaKN08p71BNnzlurrex9jbxi5E6RPgB5e4Oet9jVsYQf8UWSpYOrLBx9i5Yb5
	 sYhbqwSoHmdAv4ocFrq9bzzg6l+hJD2WnmUG3LGu2iLgQQMIj3pBaRDYy1XbnfjkMVqK0
	 o5sF5N2tUZ1xcBMMDnH4UTrDcOUEkEHCUsaSQuTGEiWpEOvjUeolEeBGwMJsY9KZIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9fojtICV9oaBqMKO4pgvFUcw+zCbjf/T0QOr4S9sT5s=;
	b=4DHcfdzU2McZaZJj0BycHpvzO9cfGwYjvV2qTcDyldtHJZPja8GgLz+qyUN3vykPNLzb
	 cnDKsvt1XFe07qCaKV62dJZ8uQQ7hFXEdibR5JagIW5oam5TE9dZuLpe+nKP8GqT1UETz
	 OG7aw8FZcrinKF0G7TJQNPE+h9u6y+Eg9Nzgq9DnEOuS68ZwTOb5r50AE1B5gmQSgrsE7
	 hE3ZeZHU7Pp/6yhVzNRPBNrvesFj5dUJ+ezP4HkLCfAR8/4Ppdt1U4/tfmNW1YOEWW+GU
	 EqiwUKUWft2sGlrEgj6yk0X52xPaEPhbByNW/jdjxMI+8pEnr0+JjRLuDHUHgRRc7Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=QfaqqY90;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33022606A32D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33022606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=QfaqqY90
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f046b0adc0so474915ad.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282130; x=1797886930; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9fojtICV9oaBqMKO4pgvFUcw+zCbjf/T0QOr4S9sT5s=;
        b=QfaqqY90EIovD17Qu/V9Ba2BhEQ7lP4/b9Zmuik/Bd12wUk5WIrcwIAE94fEVjHMkD
         1aUcwUrko6PphoP5sYnnciAPSK4K1NorjerRsaEwwjWTWBJjG1wV/Wiis1PlsgLWunm5
         mzY/dOKeuqvYxBoj0zkQ1gcQKvzgEm/+FwLt2XEGXcsT11yk6hOYSYvC8zyUAX8KG36t
         vR4GybXt2FVIxg6H/Y1/QmIL4qkiXNXJF8riX0oQMHa0kTPkuvPt/PxSgC6/XcMYJB6L
         HUkBE3FdgJDwy9jUs2QclO1EBclTiFaU5qMkoJdhnMuqN1Bg1J2DWNPTnr/H3VJqw55e
         MZQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282130; x=1797886930;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fojtICV9oaBqMKO4pgvFUcw+zCbjf/T0QOr4S9sT5s=;
        b=BQzfm/6X5f3H5Oo7k+BoAOdb/i1XckHChJ9skoIRVy8YUob2BthCluT5LR1EEOTZ3R
         7FmtYrTr+Bp8A0qev/c5RANhnmd0cL7YWhYf5Rs5u12brkH1wIyU2yBHxynGPp4D6zzt
         eUoWlKwcElnOwVH0zIKkcO5uvklp/8XYNk75w9DLuCpX7lxmZO9csaJPLq7ad4vz4fAj
         wkXYxNh8HW9zq4Azh+0lcfQvoW1tH6WiITbY5VHfYy389AgOLO8eSzP0azVP8W+5Atc2
         7Lk4M7KbVuSex5kDWyPEoe/UHR+meUBu5HTHFbCFqk6gzRr3BBaoGwfPN3KfvZptkyqy
         wOGQ==
X-Forwarded-Encrypted: i=1; AL+hErEqIq/3HaqD3GoVuJ8DDx+1/aUNJN4P3icfnoXHcBJ4RTLAUfvqVipo0++sf/spil14/qpAr0/7Xws=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2x9HtY2v4ZG3lsPx7waKEeCWkMMu96IpRr/x4UpSS0LHby0D3
	AYpkH0dhammZddb9YuJPeoEV5ERWuH8askZBoK03dZp11qUKpmNVYf+6esR8V8CSLHjE6KgUVxl
	fFoh+Wy90LpZJ1+9xWn1xyh5PLe+ZWgskLy+I
X-Gm-Gg: AZFdTZc/t6FEGfLyG+81qsXPhpAgNC9IheJoG+dKJmPQY6Pv0J2L0k4qSYQPUTWalGd
	0hrF+xR409q4VIqyG4f+j/C4bLzrjJc+Iy28StK/LDMNvINN8VGObLBHkB4cwE6KVZ4y+B9dq8z
	ccAr+OTZ2DiF1wMarQrLYZS8PSqHo9myfGtOFfG4c13QMcAYAFNinMU5Zx16GZr4y1LmUcw9FNc
	2lUGLravKp3Lyx3cU7eScZkl/zGjxl1gjIl8zVsigNpuBbcXzvwW/d/z7TFAbPRzdAPEEtivzMh
	6xx1dns9v7U5mfdPBMEiQQUsoeCLbRPcGZ/nAtrfznLXWb4cgO+s1pPKZAPpNNpuAcUsi03+jaw
	Dv3Ed8ZTjExcPX1iBtwXtq/2OZMSG+Lxj0V4IiwM=
X-Received: by 2002:a17:902:e80c:b0:2e3:1bb4:6121 with SMTP id d9443c01a7336-2f5047b6db9mr645065ad.49.1797282130467;
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3bc5873sm3410875ad.57.2026.12.14.13.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 1BB50340DD8;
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
Subject: Re: [PATCH v2 06/23] NFS: charge write congestion at RPC
 submission, per target client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-6-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-6-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209130.3021263.6506636556281411579.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=699;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=3RowGdTlkdkqQbhZbKuxwS3t/os6pgoSEWaTSgAjgcM=;
 b=MCmD1R7bYINnVeuwX7hvNTUpu/4VCvfr/ZoxGslMkHaZbFQNBWsGz5MxA9ha7sv0J/2bgLAFb
 8RAY8QrcnZvBc/hmpU9Lufmfxw4apslrsMDjZFAmnLaZC+fZMegkb1w
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:12 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> Write congestion is accounted per folio: the count goes up in
> nfs_do_writepage() when the folio is marked for writeback and down
> when writeback ends. That has three problems.
> 
> First, the count goes up before the request is sent. Requests queued
> in a pageio descriptor are counted even though they are not in flight,
> so throttling inside the writeback loop is not safe: N writers whose
> queued requests together exceed the OFF threshold could all wait and
> never be woken.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
