Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=w+lRPr8LF7Lpye8902XF6IjhkblJFn0T7coFUWlWbdqbObDT5AxKorgMnniC8i9TgdAW
	 CrmDhWkdRzKlohDhYXuOmJL6sqmaD16ZoJaQyWvxA1GGbQhv8c8nyXjT7D6B/u7yURTav
	 MkHKMrc5pIiOtRlPF4oPVuOIHtUpxToe721bHFfquMgyZOquywdw8Zgv7Cvv8HgartKv/
	 Kj5difDt8xM5F6FM9+Cy4LFIqlzAsJfSx5AFBwurSixuqvkr2THUq3xnOMsloj2UbxaVB
	 zDdC6sUsX8Tv9SrRauQEHuq0wkFowwGgob+9qlDhKIQm9bTrE5fAugnwr444rXd+5AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=DSMUUSxAJWwvuT2Zfbvdyr7ZypR7a3pm7JdvvPTedNoMJFdCv2zP00iS6oPQAgtzS1J/
	 c3y7zPfhXYEw+9TPs9wL4aoRbKkPjiVRuGP6erKt5KZSchjBez5WthE8wRbblO0bRdjLw
	 SKSAOTQ85L41R7RRShfx8TRCrCFleIo8q82BE1RryBFNS3V447UK7XfnwCrcQy8CpRFJd
	 CMURASv7eRyxW5Zxe8fjScaOFkcgEJz0gYhA/k/N2KlnbKGntjYciMs7cURc8iLan5ILE
	 3bYJcGDAszW+YLUavCz6tx6TDxOJNTjeN4I9kK2J1rOu9JD2Uzub2Dbrv8SHUGdbzwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCFE606A335
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCFE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2281906a12.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=hyatKGmIcjeTP4qy2LFo2U392T2kETdgqWw91zhYfludw6j0AZhzOd6+bwLZVy2gln
         1DYngftsc9KvuverM+b00WT/8FV98y7nzL7SnY88IWr50TGhtu5F5zYikoMXH9IV688V
         YFBj+xKpaBXbC6TwuISz1JM8a4q6iiN0RitGJxVn4kvtR4OO9ZJXC5ie/NHF8Voe0sOG
         HUTl6f94TopRJ/aE1qCrynaaUVPpSt9aVM92JzcktPgUUgVnFaX8qsIZ2qUD6hHPsVfM
         di04nvnn1YJ52KBT6wvllSUgpHbrXnkFMPQ2xltxA72A2SmqbOih1e3VSOmZU2rA4HW+
         ECgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=gW26MuquQPzY6Lp04eo3CDb1wDW4v4labp6l3+Vk8ek=;
        b=ohu4zzximvrLE6yf47EE/mX1b0Muywv5JZP25AE7Z7ST3EyNNRM+mXw/fqdDVpZkLp
         lP+f+MZ3c6188W0C2IrGnw4K4oOBCt00tKxkonSjBeII51lnhbsrJLRVFJbMmcluCwbh
         sm3m8eJ1IfHoQhiTsy4xa6tUohh/Lyy7zuYQtenGawMOjWzAFoSWBPjLWvPeQGgHsAfM
         ohfR4u5JFK7yszsY7+na2vwqSikeOJG5NhxpoHKBCJHBgby+4BFIOo0SMZI/kScf0pYu
         fawkK0NEOHIYiOXdm8Zxo4bRN2zTfCjQVy4H+2/sut3OP8DNKW+ZjA+/i/Szp/lNQ9Dy
         1nMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=103CaybT83Y2x3AGK/3m/m3faJwH2m001CAzSH0trHieNlseUr0h1PaGecHI4Pkqzi
         DK6F+C9FSGPk+/AMcemRpAsAVWCKua2QNKyV3Gg0G0zAqusFyWAnKSUdF+auO7bchIPu
         TTqqJROvbj5BggneRil5PvaoH2X3XCAtEb5lZjmnNPCjfezGrHH7arIxwHdSEBtvE6vJ
         R10tTogeQFii/wo4NSbphweb+FZS9uEqDLP6UxYkU7UbrNOr9yu0Jl3+X5PVaQq9c9qX
         SqIW1C+faXM0zmLkajIhbI/1lEZdynL+oWsNmUtGmPF0MeZOxBAGGvfJrQUPzLKf7RbX
         ol4w==
X-Forwarded-Encrypted: i=1; AL+hErE2QCxOcVcN0GJ6GT9pSGg1xAT0+NXc+iciv9jc7+9L4QQMMdL0zble9CsJlUahirZHzxOTXIy6Q+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uECwbqMy9C/FCxYMcjEueT41vodLd2lIXyfIDejkB9GwiKqAjh9
	47AvKiUhPgKOXe4og7aZ2rFVYn2+BsTKzrOOA28zY+OvuFDhMaU+51q+v2b2oKgM8SCSbsNXd9T
	GHPxKGmt47Qqd4aLBUUwWOGYcnwdS2rk=
X-Gm-Gg: AZFdTZciheVO0ODDM0KmgpS8A49jcGTZ594Q5MNfGoYjUG8QY66c58CwnUh5GdcUALl
	y5LBBuo6zyihBQraCenSbyuRcaBv/Ou+/CCyLGJ7Ac/zTnw4h/CyLTNy/k5QoZhF/x5zCK40Vtd
	fcMphFLN9gr7dKePw7wsAT5Yc10AEy8KiTnRx2HMjidFCVqn+2LqDHrn13RuR9t2JA+wTEXeUZx
	MbLMKMOLRSYQCtesYy1vborICOminaIpjsss6Igy/BCVx6xAz+Qf7S4NxTWxBSW6k3bOP7f4x6k
	+1ZxIZLwT1n/T/zi/SfLfpOyfjSOso8c8RwOsNzm4yi9kCLZIkfB8ULKJJTjipNWMuB/mKXGoWN
	zO/j4p6KjSJQKOCP7uc5yzW2OGEwgaJfrZVEu5u6o26ZugNEGHckNXs5sEODeBhxG/9bNtw==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
