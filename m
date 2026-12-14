Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282132;
	b=PTOPyPsY9eWu/Omta6cNIHOuRNAaVnMkpq6PTnBj/EompRKJ/wz+I7E00R8k1UwXnr5m
	 gSgEM0kNkVWZTbSk2XR2uZkxnIJqaDD3XE7bQClGH5DYKFsvDwLPDiskARNF27FxiGFl6
	 w3RigysJ8YELPeyaU1T3Ohj1vg+pHkhttSNdXDL88AfM4Ww49bMurKS5f8Zo7HK4qvb2t
	 3CdX2ncd1o4KZSqkJ9pXtPIvkGKGiRtaxpzZoP7Kvm/01veuRXVpekQN3dFHsYzGKvUnL
	 bAaa2kenis+k0fg6XscuibeO8Fi4tCMelTa4RAUS3TAi3kHmYQYKnYHspfWDoxDht0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8r5vWrjvwIy677TeZswnv1N/4k9M6NXJTjVcvRqHYso=;
	b=A3zJfRSVod9orHhe50+kAtKhbLkcI5tPByfGTwhn1kQBFBTDT9gikZNYWoZ2BK5lesCY
	 lvjiqixQyKuuJbZfoLs2gtavHSl6ArbsmfOO3ncemGlRJrQaSERQP73lx+zdI35OjlvSS
	 F0kIS9YPW+1kdYFqkzv741T3AjwoaDhFJ7JziCN322FzP+QDS2cfdzHhLkUJiXVBiO6CZ
	 R2cdNKzV1X34/LbfBlRPprICFrFROgRxFSrWT9cGuv/G1qtALPV3GoBqlX5+hzOP5YbIG
	 IW4m3mOkpVyUPhMIXrCJfJE7XDTHqsjfzHc2m7hhbl20tyeb6yCSwaH+j/AKuSt64Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dp1Kof2Z;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DAA606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dp1Kof2Z
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f020d0169eso701365ad.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282131; x=1797886931; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8r5vWrjvwIy677TeZswnv1N/4k9M6NXJTjVcvRqHYso=;
        b=dp1Kof2ZqmVRdZJ8wHXzrUbtEyhOLgP6f0RLjzegcFlcvPBvW5+cziC6fTXdLebxv0
         KAId0T2OzycwcIU8s/ykFvT1UkODjHrdgsaUkqzYrFEVGqAmiHhFs6UxwNlDqGtY+vrW
         +sKYC7W9XA9syf+fVYelg7waYHzXa8GID7YfsJd0AfZc0G8vZaGzNhsn18O/GPJG6zY1
         haEmyOMXbsq62nQ+M5WgeoepNS923UsTKfITo+v5IXqfOXMJuLXlWGIIZ8bDxBwex35M
         ZrNA9rLXzUQpmfWW4JUsggrKcyU/GD6tzLt+08xECrNKOxBL7Wlw8cmTU4iigpsGDjs+
         n73A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282131; x=1797886931;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8r5vWrjvwIy677TeZswnv1N/4k9M6NXJTjVcvRqHYso=;
        b=LW6R8EHMa1+uMpbl4XiyP2sxn7iXuvzpoL3sGiOOT+qEBof3yMcLLOnW8/In7BysQA
         sF73fBRsgoHDOsqdLJtAdUbvYOIEuKrBlnYxr7p968YsIbdbm55NGHVc/SSuMeIZW3eg
         mxVqyoni8MClBoOnUXhqeAMx7P3Y7Ll+pmRCKCkfZD7ddm5fII4XCkcIfnN1iqnAZUYf
         6zl6WGj+l7KZEyQ8yszCw7PRILwciAfPptwpEEk3kOt9B3SyypAbWgeUbK7uaj0G7iaX
         Qf8DLuNN8YkGboYlVduBzGPNU6MvnBNhb3JF+TBHEwp5+OXadmTcl2F9Y2v7z6TwZ18T
         kt2A==
X-Forwarded-Encrypted: i=1; AL+hErG73exEpFML6Za6qZxPUUqx8oUKKesEBZAmnn4Nr8pu6+jUq3WJXbL5XvHVBPsbiPe0iPntw+CMs7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMgXHx+fCpU2vsgwUe3fKWaS1Lwz2VsGWas+3Ws7wkDpmY2Ppb
	PiUisnY4RwDjTbiJFJzrvaiEkhjhaOFs7qUHjSpxHRvonlE4UZ/EvDFzdjs2hxi8n1BUZ44beKl
	wiplU3J2wo7CUUhWwq+Z/O0WiWLh6NOYxNSuS
X-Gm-Gg: AZFdTZcyddVL8o5jJJVtEPSOyYApNYHC6QfuNSGWGjxyBonqhnIHj2mvkr8KEyNf6xG
	ZwXIcruciEYLCnekThpFo2v8YoOv2e6+45SApZCnCMJFkVx/5Un0yD+V8JNtrofDqHgK794jPA9
	CJdS6DVy3Ip41b3dDbhMWfXPbP8z+KCQJ8gJYXsRGIPd0mEmHVXFe7+cqY6O1K5FLGIwSeJFNFJ
	n1RESpSq/RJz4LUY+8NlUK+MCv5jQxDTrB8svbnHqRZ1MQA4qNAcot2APB87/cH0zM3Dy55I/vF
	txPGxS0A9Ue0tZbcRMOAs5Xw1yRXH3a7WiLJyIo3WBVWfcIQ8gLbhQGf5KFQAYtoRHrmQU31tLU
	1g5wrmGpdsfj3bBpC/cF7jNyj6PnEhP1i9zdT5Fw=
X-Received: by 2002:a17:902:fd8f:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f4a929a35bmr60300965ad.10.1797282131082;
        Mon, 14 Dec 2026 13:02:11 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3cb0336sm3185905ad.54.2026.12.14.13.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:11 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 10CAC340ACC;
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
Subject: Re: [PATCH v2 04/23] NFS: fall back to RPC when LOCALIO can't
 start an I/O
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-4-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-4-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209129.3021263.4195359232601788042.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=452;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=JTdMVLN7Z60cBqlieRvBSO27uE/RsyO7rLs9SGLQTuU=;
 b=GTlxQzQHM/i6gfg9N3rfyLIwIxDDWTT980qKLe4zrG1J4w7aqb6h/w2N/YhAx7FGclEOtyZr4
 hobqUWyYSPSA5hvpJqjvGvN+rt2iyJk7xPuNv4oEB8bypEHIum+El2Y
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
> without completing the header or putting the nfsd_file. Since commit
> e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
> happens on a GFP_NOIO allocation failure for a WRITE, or when the local
> file has no read_iter or write_iter.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
