Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=Dzs5/rdD+27mtTujKbveYWPNbz5/fV5NzDAB/tQQwqUxs/uHaksHLzP226UYGxIIKP5K
	 GyHRJ6F7Q5wBhFbR4Z5Va2GV+YIhy5piZW4rjefDNHRd3g/2aiYCqS51ffExLWDqNNzyq
	 kIto4gv2h/OGjJzRI2y8ZfovOVYj+6WvuOy6BCvxK4NqLullYYkdhFeO12XWl80gT6GLr
	 D8ESSoLCnQUtBmaARQjSdp3y331QFeEnwiN4KbNHU8VWJRvXwkhSHJXoMWguzdG8TMggQ
	 yMDF0KddtVpzJuu/ONFuXtJHufbmKLi/cnX4U5iW7WLnXFql9MGpNVGdHnIKyuWyxdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=FvzcM+mN7GYzYELWnmo+sl9r+dvDaJCXCUdAwzoHlmRF/JAEOcw/zMcAcaPXl9kojnBL
	 D4QFxAx1LUnGCVIb5f30Ksx5fxuz0pCIFrHVBzu5zvd3JQh0GYlvV+s33OrPPPCSKyXQV
	 srye6RggmIOvMDfYllBhT3v/S5DuR4ezRiSayVCbmEflIZAgB4gEu0tC873vBE5Wf3eUF
	 fFfqEYwyun3/3aoAL01wUZKZHbrC3a4B7tV0FyAo+/xaDQ9dhX2NhrnuWmkLdyPpoKXuA
	 N9/YnlOweKf32tK+fxllqh4XiqDuhzrxq/do+6ANppZr0RTDJ12dLeSe1FEr3krmH9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C43606A32D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4371368a12.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=sgdHMFHAIn7qLznojEkXpV4qEAq4YJjBCo6Cv/ulkBZ03esemyHjPj9trBZDY0pI4r
         WIoiBBAuoN/Msq2tRra0mn1eFpZ39RebDbKLb99IA2wk65CKyaNVdM/fWG6t2yaG/7PE
         mO56nMmJDU6X3BkXqgW1f9mmmA1/ulgzVUWGXVmGyuWPvSrzzFj+XmNslGEPEXtJmEQ/
         jNk1OeXvuDWFzQBGJeZjMQjycL+f/LVVxaVyye0QhMLWp3ND5xfBbU0wwh1CyNRN4cBK
         fKJgvtX8zX3+sfxmdh38jBHF9uQQ4ly9PnJH0vPhjSEZZ340S50eiN3pI9PAHvDTKArz
         p8ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=2MQzpAiMShP8f61vuq65T6iL+fTimRq7UNcxYv6fTJM=;
        b=iPWrfZwLjNPqQ91zdBcn+cGyhvECIEj89F3AnX2byEHNFjr5VPLrcs3QMk9/h3Agye
         kWEdKXtZi8MRb7HeShRzKVatYMsI9zkIZIjazYNliqwHUJJ86I+l08I7x9VuVMmUPRcF
         BxVNZpJp3ZNoyfQCoKzsJMl5H+kikyIyBTjSXS0BD7PU9WJzH6GBhjcEBJB6XFRWeSvs
         eU1GilV1E9nFU77bRcnhadZqzmHiHh8LlTzVsMoM9R3YNykkWf6dTSAxzFcLoBpOG+fv
         xbTbaZCdCCGyrx0prZSz0/qNDKKRglVf9+9pbfqisRjOjAkTFl7hQ3gT95tVtot5v8u9
         gAGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=zX6HWfsfXzc1EpZHMzFWXtXR8BUbCkCM7yr5pbs531I4mmhW4c5+XAVQyp3YyXVVOJ
         JOPDeQhPEYsSc0xS0/ejv+su31OQXGamPJSkgmk+tizv98uu02Bpe022CfVvko+6N0K+
         3G1LYwEKW86Snn7k0H3v8s9YSe/H5diUTxqdYy8BximD0umSdquFDNpiEmCD/VBgScYK
         BHGoQCEjIMO3T4ErEmjybfRCvqtsy7wzqPQRBVNYkmdyvN7ORPK8QMlQLzEJo/CuolVj
         3KBA/avyUg3rU6R1YimeRCFENWeANJT9YPCLdghXB90jVQNYt36+YtbrYJv9GJnJ4mfE
         DlUA==
X-Forwarded-Encrypted: i=1; AL+hErGNUr2gFCIUuQ3kBa1Ey0J4Y+VDB2sN2hav624OQiNP3slKYUohc/vomYhnX7pEFcPGJoALvMLI7iE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3hxwVP1BiWD7AxG0zp98xCbCAp18Ane624GEwxdz0zFcrGDeO
	qo6e9qJeaOoTmh/G+zQAEkF8s/IpNM500/XAhcYkrVbd+9uU+ykMk3mereBLnbiZriZFGUnfTp0
	POsf/p0jYeKIn3SYvMyVUTSx190pjkkA=
X-Gm-Gg: AZFdTZeV7PLIY9DU56t/tfZlyEyQLuotnLt26CNLEIYuaJozmIN0VS3tPpHkACnywJg
	Sxt0bwolCQEH7PxTqKOY/lE7beZGAy67QgGotjlRZZLmucD07ZK8pLNWezgagHFTBRgoXbngKzf
	JgNJp11/m0AbZxlMT9OkqVce7kUmkSu+veY2SbIUjyl8GHHFKX96BS3jg68yRW6RE/F/pIN7L94
	neZVEUxZPVY1YxIiFmvxJGLnmPa6IW514NBVk5ezbFxs3teCWTy5v2nqOIOuwP0awuT/sEtxZJE
	S2SWJrQuAgSRmL0aBrlDI/z4Qzikvi98nziJ3Bo5uaNz4A3GOQmfQ+2JsQ/8ev3mo8VPWOFxqTm
	86qDRFipqUNxo5H2qMVYFaNIqj5b0jUCLOjZrod8d/SV0UVrs+EyE9cEuhxhyAnC4GUpmEQ==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
