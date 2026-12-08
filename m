Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691301;
	b=0Dw5ZtUQJRB6iz0+XShSgZdgpS/ugOJ8KJ9n0sJJLBcOgMTjrxRwrmq0eR09tNfcPmUY
	 lJLqFVwJuTNvExuJwm2BTONOg4ZyjZkgrWVSA/lLikAFrTe/f+50ClfWWf7xrvtiOzvjK
	 sqwI2Jds7aXMlZkei068e7EX9RJUaLDQUyVoliBU8WKLIvI2vfFgKKH3bRlz+bqYKTbKZ
	 QBAKX0/XiiXp+yXu4bX227sySbSI4ZRsrTfM/CPA+OrEC6VUX4WHyAQkmM18tV2QSsoIC
	 OSsg+UaOJX0SI67FZIhcRbcfRIsL5qkrcLd2iNlOr7c3H7BqY6esABlNMAkQ0dtgPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
	b=AwXuxfUZy7zD3dMbSACj5ACn8O+Rit0sg8q4cQJ9tG8WB9A24riORp8RRWiREYFxvKtD
	 B38+VeFMT9EQSMUC2MxMDxo17Dx/hKJ1UbHEi2Fuku8/l2cKbX3ZDCQ6lEQy0n3tYud9z
	 x8WdckZbRmB/sx6uWqrDmpacIywh1oPl3Hi0FjSSaKYNPYShlWHFRgsqiMCG5RjK81Xks
	 CQTShHjwSi3AREax1PqafelKmTmU/JltxEBXvs7K05/oRsXIZti6mDPCN+mx6EVfWHzE4
	 9WjKPiWJ47KYPD3YxFLGBob+AMDlgf70JfN5UEgubdxc0tGMp6kJ7PmH7kuA3TX56HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="Y7f/X/KW";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917EC606A333
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 00:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Y7f/X/KW
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961bfe1a0so266750085a.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 16:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691299; x=1797296099; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=Y7f/X/KWrcZsI6ioAH0wk187j44Xpb7UQ0T/hMGw9anHbZC291d/ucb9nsO3qfotVg
         /uf6gDsUB7ISQkt3RmeFY6MyjONsS8YyR1NSvEmX8SejiHhaPMQERg8E0LGFJVTR4SwE
         5yyf5PFPwu7XIrAjraO2oCzOeG7JL8WHSzuz7C0RT+TlmFnFZUfkXoMrzxYlqnpXUG31
         qniRts4QAT6gRtvPYSxZ/ll0Nzi9TPy3y+j030PMmbDhVU8eppWBa70zX/y1miMupRRc
         ZF6dV5xRNnlZdxqpLpEs68pio3WZQ0YZxjdFHJy9gZbiSYnvs/Qn6Ar/vVe0wLTi6b6R
         c+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691299; x=1797296099;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7c9ucp4LfdcSbbtzpDiPnOdTTywsm7b4HnjA6p4mBVI=;
        b=gVN/lcznLFE5d6lJZWfHaeNO96WLnGqF+9ElLbgT+qOSFyTSt3lHjpPgFZ+WEOvb80
         6JSDsIAEvd08lfbmofDXpnGxfbom7XvLUwxs0CNrTWR4qC3lLNdYEsgA1sYjLknMtOEj
         TTIWFkt1yD2amnCsNUIfBBRoA8Ym55rKfjTSkboWMx7VAb6DA6CUO1Va9IC0H0VDAAnU
         rJW/qMPV0ur3Ke+69n5FQLunJk/Zf43JnEWNUYjjhJDSHFRnLFYOCWN8wldf/G/VFr9c
         NhVavTUNLziBHoFExJ3/PMBnt07WhgxyJz1ROyMsA4pA1Yjey+bs/s9XA7jE1cFLejUC
         zogg==
X-Forwarded-Encrypted: i=1; AL+hErG+r/yU23TV2ZKozRE9Tqo3c2WacJY+B5euZmneMpbO5gsbEm48QAUWYbvnFiTNF5OoYs2jsMMR6LM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FJ1chBtZ5zOm3wz3CvQjUxdaHQz4r6N6LBYzWCTp2BI1n8Lxw
	3gDU0c/uyZV3pkl/gF7m787/4A8o1Xft7OfJxf9+yzhMrDAp76qr1W7JhJfCvLe9WgI=
X-Gm-Gg: AZFdTZct0wjN02p6cvK5zK+Cy3RU0rw9A87b9GHFBhshLe5tNsQX+WQ7VSUTpFKf8oy
	Pf9HqXBBjVLqXjpy3pUYBVNiXRWhtNyoCuUvEQ5IkaiVYtKHqKl8av8WuxOSoQeloyfzU96mZwN
	pn5OqXzJp9cJAZyN20/CX60Pk2ucynfbA6cNcdTyDT/864XbuJMV+/diU/y44fOsot7UnCXjkbp
	7YY1W1xH2+Lu5JfH58qYf8Og/sEYJUfl3FJ55bV1BSoaReNE9+3QgKWWaMXWRnLY4bd2p7Jd8/j
	ipckdy4wou6GBnGMo2Xn1Nmy0eQJkSLJ2PrDzZS8MQ6CvpnQer6upbcyj5/0bWBxrUvttHgVNSn
	akCr6n3+Ur99Yclp3Sl1NcJt9n5l4NLoMemCCCDVcJs+89RgMTXg6ZN9q3csTcFqf5UV1q7WccP
	yKcYJbX4GNMW5BPj4AmWMOUBMvS95AnKRSY5sNoWUrA/cjvvrKI6DKbalfleAPpPNJnfICR+PyC
	MsJ+kzqk716PAUDvj3crUeowzqEmz7QqsA6d23Xt8OO6s4XgPT9hzbPW57AX5NOEJuvyggm8yvq
	ufl+pEc34TDezwIR651tXSVa+QNUlbwVijC6GWFvnXG+ndPTN85IaLdhJjZYqqkRcmvI7rgdkbH
	XAcscaQS/9Od9pHM42wS1StFUVLoMdA==
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1883846685a.20.1796691299324;
        Mon, 07 Dec 2026 16:54:59 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm1048143485a.31.2026.12.07.16.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:54:58 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajTu-00000001k64-0Baw;
	Mon, 07 Dec 2026 20:54:58 -0400
Date: Mon, 7 Dec 2026 20:54:58 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261208005458.GR1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <yq5awlpp1nre.fsf@kernel.org>
 <20261204172102.GJ1074888@ziepe.ca>
 <yq5aqzfuzjn6.fsf@kernel.org>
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
In-Reply-To: <yq5aqzfuzjn6.fsf@kernel.org>

On Sun, Dec 06, 2026 at 05:49:25PM +0530, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@ziepe.ca> writes:
> 
> > On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
> >> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
> >> and ctlv_publish()? TSM drivers may call attestation_register() while
> >> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
> >> taking registration_lock here introduces this dependency:
> >> 
> >>     pci_tsm_rwsem -> ctlv->registration_lock
> >> 
> >> CTLV operations hold registration_lock while invoking callbacks, and
> >> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
> >> dependency.
> >> 
> >> I think we should preserve this lock ordering:
> >> 
> >>     ctlv->registration_lock -> pci_tsm_rwsem
> >> 
> >> and avoid taking registration_lock during ctlv_publish() and
> >> ctlv_device_add().
> >
> > That doesn't seem like tsm is using its locks right. Lets not create
> > another rtnl_lock :\
> >
> 
> 
> I have been reworking the TSM locking. The simplified scheme removes
> pci_tsm_rwsem and separates association lookup from operation state:
> 
>   - pci_dev::tsm_lock protects lookup/replacement of pci_dev::tsm and
>     taking an association reference.
> 
>   - pci_tsm::lock is a per-association mutex protecting connection and
>     session state, including disconnecting and the usage counts.
> 
>   - arm_rmm_pdev::lock protects the firmware PDEV state and shared
>     communication buffers.
> 
> Connect still holds pci_tsm::lock while running the backend connect
> callback and registering attestation. This serializes connect against
> disconnect and operations on the newly installed association.
> Attestation registration calls attestation_register(), which in turn
> calls ctlv_device_add() and ctlv_publish().
> 
> Later, SPDM start, evidence acceptance, and end run with
> ctlv::registration_lock held for read. For the CCA host, these take:
> 
>     ctlv::registration_lock (read)
>       -> attestation_dev::lock
>         -> pci_tsm::lock
>           -> arm_rmm_pdev::lock
> 
> pci_tsm::lock is needed here to serialize session transitions against
> disconnect. In particular, start must check the connection state and
> take a connection_users reference under that mutex.

This seems like it is duplicating the attestation_dev lock? Why do you
need another lock?

The SPDM session is owned by attestation, not by tsm.

If you disconnect, eg remove the tsm then you remove attestation and
its locks will ensure it is done right.

If you want to defer creating, or destroy the RMM's pdev then that
should be alock inside armm_rmm_pdev's memory which is only allocated
once when creating the attestation driver.

Jason
