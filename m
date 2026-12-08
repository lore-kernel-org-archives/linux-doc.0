Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=WafDcEJTQX7MRLNY65JmAnq5eLH25EAYPzs7mlAvBCnvG+KsCo3rI8SnRkbBCRCQv/SF
	 DjdMDG9Ia9ag8i6is8FSugTYm4txDWIPlEYXCws+WjzAp9RTuQxkSIDGe9YXIaNz0gTzT
	 LfJhy4VGdBFzlfDFDiOdJ+dlXYN0CU1gXRHwx+6FAa6Az6RYp79PJai6VRVxTlM8Qe1Gz
	 Rqouuej71jHqw3LHAMLyavxS83chbHRXbZXri5pcFFh/DmFB3H6DCWdmGu4OVu/hlaoSo
	 i5AG1/l61lE3EBeSbolmZZyX2EVqylDkZ7cla0q0Drdw+mFUQK4vP8aOnkLII0wJNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=Rzffta1m2Hu3CkXqZzzRyaJPe82Iyu1gSbcExjMtaZL9FbN52XgeU+v8iDh1C5HKSgmY
	 CV9C2iiJYw/Ffp+B+X6KRU8kAAzCGRehEVNXKoBhJCtWvq1yRACqqu2aQn4SNdagG2Ekl
	 tIz8OtYi5vls4e0DLYXOeC2+6ymlu2vBW1X/KjGUKlyHMJqzt/ve83l3mqmKkusG7p4wj
	 GePb7ObmD0r+OCQhZLvH4n9blqEH7/cqlRAtTh4Ar9XQa1lT5U529oVdwxo5dqh8/o4J3
	 ou7LJ72rpexbqPqoNwyoCIrvWSZ3H6NwYo4ZvVoLwtdoGrbxJZ1cgkwrwJwbstjlBeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1E1606A32D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso961165e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=gvi56H3GzK5JqlWMVkrDNEdy67jLDYtBp9oEdxGZWR9vDWrwKjUIpByK+jz0+pOX5c
         42RK6lsJel0lYq0lUrZuNb7JmbGMjdtxvmARdBYmaO206+QCZIdJY+aI5o2PQ38aqi/O
         I0rWAHpII8mPu+VAOkan4sZUjZCC9FzcrMvN2zaMkM3oOKgYJ0QUe8IlEJV/tkV57EWu
         8og0spJRRfkRhtPzj9JWvWl3bxriWAToQxk7R/1vO6BquM3nn7s+MfM1hCu1BzT+Jyn3
         RX7WocoC0JocAbMmfqaU7yTjwLVKKBQ1es/iy79Fh1M/C7n+17qTMAcUvd4biQQSvAkw
         /VAQ==
X-Forwarded-Encrypted: i=1; AL+hErH+8Bx5BdYZ2J16zU13T5SjMkn+b0vpgy7cIzYDHYZRklZONstoSfNRwVaE37zNF75XHC2EJ3Par00=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TM79rD/8oqDvdm7ljippQwpEzGQMWqBCUEdJ5M7sTbFnp0Y6N
	1yiLPOZ0HTbUu7Hw3cgMq/c1aEkliqt7lVFYVzJ4kiRPWua8pb+gLthZ
X-Gm-Gg: AZFdTZe3jhWIFze/zNqU4H/durMf53MLbq9oGI+x/ByZMTjTEnD2kJMoapf0cnk4B/E
	P2AGrrdAbQnk5HSc+61qwAF43WpgIO3RoDmmejZnaDc9CQgSo4BbbUtevCPxP6JPpNgDG6iBK2r
	wBCC69bh2ga4dwde1IDxUXBjVxv+tKJsqT01MO2B2Gl9utz8edT1XzNS7x9sqlkuHSFhTogtDDg
	ZtFq9+mDeh5aATJ8v5pvBMVtIF0sk1kQsbju45DD01DULGQyDeLem80vUEZ/sTe+1O6LTJmosKp
	XVQjwvWK9t6Mw1Aw2+0ApJxD4vJ8I2LMVaTbSdaNa/A6q7bptQPCZARpCApL6vUOovipfOz5l7U
	dCKQ7JYZE+br376dONIaa+jrLlBJ4XxrnXFwcJ5gZVy6HNC0MSADLw0v3naLeBW3iGvYy7XGHgQ
	djFw56H7d2+xSY0LzC9XZ1kcZLiJz8Qi7Q7bKwbyPBHNp7wJgAVvp3kQ1YPxsLD63pTL/1mvg+y
	7tRDdl4tvmOJxi3XO0q5Yc0QTlxpMW01BHrwVkKAOItxx9ISaFYZQ6aYuZAves1x3adfsT2/5WT
	W6EcA2r1wMKtHD7N3qKUgPHuFA==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
