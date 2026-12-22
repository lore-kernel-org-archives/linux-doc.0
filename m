Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948983;
	b=Ii+30TpC9ix/262wudMg3WEcLW6MCwLUHSI8EDgCgBn5wL0ejZTcm/2qjnqU74IMA6KW
	 m+Y83TlDSQK4RJlWZ8PYjn5TtQEbk/x4vurMHGCEzz+vJBojMtzLOkncHYjiRCybo7cVh
	 kLVkCjBcYjrkQgXRVxvnlR9dUxoKWfrbHl2/ESyNwvbrj/48OQBi2IqZwrudi3TdgKuUs
	 SZhRDgBQi18iZ5asjHZN6dkXdVUSEmocH+iI7CnCE9YDFk+cijQPJpc+pyDwl7yWmT68q
	 Oedr9mwks/wY5fKb7bqmFWov3lQUKh4dSlTrG4DytTvbEWWi0pTuJrxqKjnESU9nDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
	b=pyBdq4/DHVNzmIwi5LIasSD0ocFyvCVd1SRo2RMENjvu7Q6YJf5x/bnXNjGPUgPoUmgA
	 k4IfzXlVU5a/jQYV3pFf01x/UzyXapb8q1WVcQ/NtWYmphQ+JQQbwKEtSyAe23UrWyga8
	 aAhcTGSb24L2w1qlK71nvH1k9Lujce46JFkiE1PkDGEY2MQzB29JD+Pn/PdvSDSlHZAzU
	 7bKwjjFJUvxGfseBBV25KptfmAwyyIsxSD9+s+2vkdQw2Fki5VftdZ0iH0vx4KEmGYYOQ
	 dvzyzTxdVzwT+/YodQtIYjUEIGy4BfCpKrun0ugTBA2C/ddwLOf9E3uAOB7xdD7Oehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C359A606A33A
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C359A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso1570404eec.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 06:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948982; x=1798553782; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=oAsYgvzkgYTUUc0n7HPpVvAJoD/8H2SsuZpfe6nPlXp8G4MlwYuhwR9/p+NX0GdM9O
         cLlIUJqBKEcXy2w8R338ep+4rdo9ULjmVMuWemvcdPVWmPziQSuLjX7ZAiP9PDpTPnFh
         lcl8x+AV3jnN7cGi/7Unb6EvYD1fwGKQnVGH0F94avGvKDXLwJJiuswz4cQ8bHTw0YEf
         noiVklfNoQ8Ewkm+pNAkrP4ynlES+qmGHIOglVNFqaaJ69z9qVrs4VitVoQyaPdvBcOZ
         EgCu2vN44FNrJpMzlbiZOTrelTFcbu+CexLyc5NNPwVfLfDj/BR/QdJQnYCiWTFkMwR/
         e96w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948982; x=1798553782;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=P9dWgNIHZzUu1Y0iuNy4IdLn23zETaiiHnxDZW+FIHASOHGRLWoHc9whDn2oJVPY6e
         fjFcaDXbIdTUwXJgpqxc6OKRrxflgb2FTmDiZXj/EeV9pOtFQrHfBKeXVwEueJvGLdUj
         bXr+22S7dWXPjMbs0uWl0n20D4STBjA0wxWrZoN9nV9GCUAkfMRVKnTETTPFpVo/fFeR
         b+slAt6R4Kkkba1nD6KMhUXv+3kkO3DKNcVXMMK65tmG0xbVrMuzrLbLh+ZWGskRTEB1
         wY6Hsobnv+pnzDr0vV1hho69OHuL1qdACV7zf+dEVALSECr3ZYKLwb/llbK1xH18CNPT
         HrdA==
X-Forwarded-Encrypted: i=1; AL+hErGimW/RJdUA7Cnsmv3YE+uNyGpa5/0lC6eOwU0fum1zSUZDl1zXBuRB/U+QSP/2E1wal+3KwmFG3f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuGwMP69PFjMGFDBY3pu+/fzy4qAAEfOwl6ovLqMOjSCB2eFI9
	NkflDKllrFRaXcwW+P/owQTT3AybspB1w4b2uLcq3AnLcK3PgU4Gs4LK
X-Gm-Gg: AZFdTZezk2rUdjSSehVS9Zj03K+gjjz0xCkWTYVM2hrlP1c2sDrt9r55pMvyj7U4Pxk
	TPseu8h7TVa+NRGkurmmXDTJXqIF1iXl18e7vzou64mWX6vU2CG26AEHXWCVdi299pffZgjX5zb
	/6bUebmCyqhdNmzFN+C/5FUuNSTArgKU3Ja+uIpSHp7TRsHd93/uMy6Zg6NKO5gP9+i0ktc+aHW
	7tTPMLNBUrvRAnIFSql4MBNQy80RzwSiJ/j7qdjcCEUXdNXLkqTiOC0CR7DaH76Bf0injy3kjF7
	z/NbLRyukc8IgqFMhsYq4ULeKVwyDLo2B8MMSX1xmcCXHJmhG8N3TmNfzya9UqKnv4itw7PDcoQ
	8calfbNt3NBi/0/eWkpoIMZvUNitfQVzg0mTkpCbliBrR3l/Mtk7lf50AOOGQJO68MRzXR8OxOu
	K/HN5SxrnQPJQLoWH/fvCLPYeZ6W54iOTlvzzik461W5cLy3X+fDVIBtbII2LII7MHZtlksprtM
	oHS5pDsgv2DqBCxyJPu/eX8lf1ZlduvHvRk2z5PWVuMQBQXxvrgGqZPsii1zzF6/WWnm5FSN8qh
	WV5jRxGqqCWDBGjZCXvC2htmACIhBZZV8jZk8UDTW8pFxPCB
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr2933271eec.4.1797948981693;
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm33666206c88.7.2026.12.22.06.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Alex Williamson <alex@shazbot.org>, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>, Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Date: Tue, 22 Dec 2026 19:36:03 +0530
Message-ID: <jyl1csvo.ritesh.list@gmail.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com> <20261221080635.07eba344@shazbot.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list

Alex Williamson <alex@shazbot.org> writes:

> we can't even
> get SPAPR support for patches proposed on list[1][2].

> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

Hi Alex,

These must have fallen through the cracks due to work related travels
during 1st week of December and then working through several other fixes
and patches to get in shape before v7.5 merge window.

Will get to those soon! Thanks for bringing it up.

-ritesh

