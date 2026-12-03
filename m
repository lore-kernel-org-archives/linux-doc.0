Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334837;
	b=YQx0r2CsNSuwjQkNvgWb6tMqL0AijznaqZrDeosmgJkUwz1Ijdg4C7Q2Jt4Esh/TsPxB
	 R0bc1yHms9gyyorRETUbraX1wqTtFHOIwEI5536NBhn5McURkokqTXnJAwlQud7FQ9+y+
	 jQcKrAxLC5UwgdFBssufM05LOCiyLXo0skfrJy9+o/D9ZeaG8rOO2WWTmFJDv2XX5qPJt
	 Wa/QwHn+li92qrISM16H1CMbmnWn9iO57VXG2yDUMiZYjYeBNRjx0wf47cfSsVIp5+knJ
	 LFDx1zhJivbQGlaLX2HtGKluAQtgHQ8Lt8ZHzfBfUoET+cxuZx7snBcTWKZaoHYdWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=op5cUWqsUldsmax2Zv6OT6uSFDWafSeK9hUoCEaq3jM=;
	b=SExz80ITiEDMDnnMnX4MeIYCPKzVhEjopOqbe8kb9iAp8002VK7C3IVB8mDSEAFQQI4V
	 5tAAYfZiRXOxjNBQqp/LSdOTQVQLvQR/puq0byaZjs/AVLJUFcMJ9R9NTbnmlv+f6fFwe
	 HbSDDLhqNbqg3fkEd9iMpvc1haOgvGd91PcI1sQxZhMYpjIrjwJdqmxiSzw+IxdVBzfN7
	 XwoERDXsK2kqWukMTPiqSR3lInKKJGNqi41kclU6ZTvlGXhyiljK6hlMvjw6yDAoU4bll
	 jtIHDtehnfvEWG31d1nv8h9EvFe01AhECCuaZXlfNBj/w/LPOCaW9i2xBveD3x2ytuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ov1M1KN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4313606A332
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 21:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4313606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ov1M1KN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so177830f8f.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 13:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796334835; x=1796939635; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op5cUWqsUldsmax2Zv6OT6uSFDWafSeK9hUoCEaq3jM=;
        b=0Ov1M1KNi0LA+PUKKfGVK0WF41ZZQviK26mdFXrstl5vYo1Ka8AcJi8zLtaG3ROawO
         o7viMgzgxA1jdPs8XIfaHinfBTxemSr8ZpjFC5KYNH47aDBBBbtFXlbDQfzCnIfQBu9D
         sqoDjhRnzkhAca5g0bytZ0Tn3/J9p6zKJjB3C/eOoYKSLprcfaPXzChPH9pw4gl8lWfQ
         UTDf18qMQ4X2fZ/KrnXS8ZYeRN5+pr7MOjDQ1ntrKrexMK1hvoln/spepSuxgPzCtxh2
         AUDQFtnP5Dnwh+Kfo4v1KsaU7lX+UWsu05TP4pC23FgOIFyoLzBd4E/lGVhS2cnfMBmd
         DyAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334835; x=1796939635;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=op5cUWqsUldsmax2Zv6OT6uSFDWafSeK9hUoCEaq3jM=;
        b=UdHIqneYD6zoIUF0cBfqVcG2de0WB/EP/A8ua0ASilM3E21ne8Q+imkoE4ON5pN109
         rHzfWV6yRYKfdi0QHf1PzxZTFSQ6kAx/J+0YLrN9o6yvyQBKcbK+Kq0PKYpfSVPYzlIS
         a428nq+J5EMxir1w5Az2IlvPIwG2X/FP6YGY1t+Zh8bjyLc3WVnRRtbBvtI0YyuqKX13
         zGE5v1YxthwoEmjE/U8pzVLN5AF6cC+J2Asv49202YyBGFrwaPT4NshK3fnBTRRojfTC
         IBOzs9E4TKPaDbjOIqarlrXuVcCUVwbt91wOUSBgaZ3aNcqgD9YVzukdhj7Yxlq7heTB
         t3dA==
X-Forwarded-Encrypted: i=1; AL+hErFPmMsCqOlUrxVc3grHkNOGhD78KS2BrUhHwKIlq72+B4p8fZHcmZbIcIxEj1lP0x/SpnqaIggTzX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2+s/sTT8S0+sU+kpAdllIKZPLncqSr4K6uBzqAk/FuLjaZUw5
	ieqTZfbRpH8YTZEnpfr+nTPXukXZchQ+89dE0wct29ASg3DNuk+/Vfo7
X-Gm-Gg: AZFdTZfs3iNNx33SNsz36JqiGKqyKvwrDcDRMNnvyDbYlM0jl02U52QgmZj34pMT4xY
	bZhRDnsannawWHiTJk189kEWHaeTVv364y5HPSYBn2Z8XfEmMYP5qP3j74TJJWGmoVinZGka18g
	yK/Mdd+OloyHtV9esnSqEWqVadXIwSnCkkGAmCZKeTWqmUyLn+BM1BVUrYdJ/HJ9NpCqaxhHfK3
	fdkEsf/AScqiyn8VGyLr3YsOmahqZeB7fJItLnbXlizjMqyH/tmFG4HRTfhxg8R7Box4C1TTg9P
	NTkmXFEGK4LvxbLYECT0BRJRoIS120PDo9qn4scPbtDesfh43a09ZN59nahWQwupN+yDDGkZvG6
	cdKIm6kKS/VcPJmXLqNiSXveiTd1t5kCD5siBlVTczzbd2rP3hf3lhusQM1A9pjhs5gLGSe5QGR
	Qw5Mlxe1pfQxuHHeXRzpvZiagE87WI+CrQbIwSKDdZaXP0LWQxXjnFvAoWdiD94gR0b2YzEJfzh
	lRYQKxyms4g/D83JPUB4S3wV4tPbvw4Ejwbvw45UMzjO158ATB+IYm6vVaS5ARH2tzruPXnXFyw
	gHE20i1cRl/SAf9TiswP7mX+gA==
X-Received: by 2002:a05:6000:29c8:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4d1e909b455mr200605f8f.25.1796334835079;
        Thu, 03 Dec 2026 13:53:55 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm1501508f8f.19.2026.12.03.13.53.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 13:53:54 -0800 (PST)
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
 boundary=1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 22:53:50 +0100
Message-Id: <DNBFJWNK4Z1W.1VKSECCWXD9YI@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in
 file_getattr()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-5-koray.fra@gmail.com>
 <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
In-Reply-To: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>

--1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 4:59 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
>> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
>> advertise them too, in preparation for upgrading fs/ntfs to the masks
>> API ([1] and newer versions).
>>
>> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
>> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
>> following the FS_XFLAG_CASEFOLD example.
>>
>> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
>> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
>> FSX_COMMON, following the FS_XFLAG_VERITY example.
>>
>> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.co=
m/ [1]
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           |  8 ++++++++
>>  include/linux/fileattr.h | 18 +++++++++++++-----
>>  include/uapi/linux/fs.h  |  2 ++
>>  3 files changed, 23 insertions(+), 5 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 3b3e84226f71..5e8979e2bb44 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 =
xflags)
>>                 fa->flags |=3D FS_VERITY_FL;
>>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>>                 fa->flags |=3D FS_CASEFOLD_FL;
>> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
>> +               fa->flags |=3D FS_COMPR_FL;
>> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
>> +               fa->flags |=3D FS_ENCRYPT_FL;
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_xflags);
>>
>> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>>         if (fa->flags & FS_CASEFOLD_FL)
>>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
>> +       if (fa->flags & FS_COMPR_FL)
>> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
>> +       if (fa->flags & FS_ENCRYPT_FL)
>> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 4db19556981a..898511c04f3f 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -8,21 +8,29 @@
>>  #define FILE_ATTR_SIZE_VER1 40
>>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>>
>> -/* Flags shared betwen flags/xflags */
>> +/*
>> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>> + * flavor. They must NOT include flags that are read-write via one API =
flavor
>> + * and read-only in another (e.g. CASEFOLD, COMPR).
>> + */
>
> This comment ...
>
>>  #define FS_COMMON_FL \
>>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
>> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>>
>>  #define FSX_COMMON \
>>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>>
>> -/* Read-only inode flags */
>> +/*
>> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
>> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
>> + */
>
> ... and this one are very nice explanatory comments
>
> THIS patch does not change their meaning it only follows it
> for adding the respective flags.

Yes, that makes sense.

> Would you consider adding those comments in patch 2 which
> changes the macro names and adds an explanatory comment to
> FS_XFLAGS_MASK?

Changed:
https://github.com/koraynilay/linux/commit/a39a0f05594c501324a2b5c1bfae4037=
ec56f479 (2/7)
https://github.com/koraynilay/linux/commit/f11560e0e73663d0b8c01a188ae6242f=
48a8711b (4/7)

> In either case, feel free to add
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
koraynilay

> Thanks,
> Amir.



--1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHk7gAKCRDmj22qf5IG
XFzuAQC2j0R8ruXID3IUxzsqdoXje1LdPoBNr/QTDen8XKsRCQEAjXUOfSRdlPn4
tzBdoY9bzl61rFpg/qk2c9q0SNhFWQA=
=dQ5T
-----END PGP SIGNATURE-----

--1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f--
