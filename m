Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=E3Gh+cn29CzrPNgRbWzuDH4byhaZg3Q9ePtuBQiqL0ZkqOMMxpl1JobiwOsikTaT3A9h
	 XJLSBodUhjTeSmkoBlDRE44qiY4oFDynUUm6VhAzTZIvQqqKUdIyPq8QFy1adGFo58Ugr
	 3v7yELmtJR0uAukJSJeoxM8AN2ZFN5MvxkX4nv8Ja+zKaNdwWqayCuZluAXbc91r7YAL/
	 MOBUPX/TDHEjtEuiOQEit6P9wzkJ18Vm2JRZqFy0QZdhPY2cNs62b9csiS4JdPuZsDLxi
	 mAfj5sQC4z5Ii+WRWTlqT2ZjKCD17hXWEZk0EDLvis/MLIG213Tv5jk9DBFIPd+2SfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=T8cIUDbbAK0AmVFaTNs1aKcGaquJtePNuLNtG91hh637PXoCRpTY5d9g+Mrhjwzx8rbE
	 SbplZhqVvKV3PkrZINst9HmChKd4+cAHn9Uauefay+JUurDnsgo6MQbbtp1hiOgmlatvj
	 UUlUyCOX7rNApN4dscUxHbpbIfpm1m1gm9IekKQHPN2IsYzlDOGsvs0mNPpsB2JkLN9C1
	 dR0xzC0hmgy+FBtxKiNFeOk/h9iY6Wr5cDIrF3+mxK+fg7KRnGA6PV8QFR0DSsTtDjFZR
	 7Hf48QoqXurydrP73jPE+LfXLTEV3E7fC72eT52wjnQWIaJwJjx19lMR6tGlRIRdCtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B59606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5786592a12.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=j3XdxyYeEGlB0XqJAgN15mEbI+MlO1pWFgIHMf01EHL72VSoY3cRixW1hxr3Cara/A
         /4rLK2Jq70clmEoC+GNBSsw3gjKKtjgvfQFgt+mjqTbZPOTtAWsCtlVLbopMkZXqB7dw
         HTZVNtGgZEsFali1PZTnvuaD6G05osvimA83NVvlku/gDLNx0QJ8S/mp+Yr54qEvls76
         zbJtsyxNTjR4JjbChxv0xtCcg8+gEae0oW7VmnZ4Vl9wgH4hynha25ppFmGMIC/3ggXn
         GWjs1zJJJd7/kDs+C/NH5E9nIwsQac/6BdIh0W4ZCW4EJeAXsZ9YKj5PTVTPE0Rv8ugV
         ioUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=KhU6Y01IDMoZZYPj3iW5j+i7s6pdaHcp0iOakAu9WTU=;
        b=HhlY1xleOYQqclRxSTZNlkLqAdBP5nhlLcGuTUYdHP2/SSOFb3svJ2ni5zqAB5RRNC
         NPBiICUrxVGrDJeQyK9v5ORbF1aMMB8qh5k2fHxrQGXSzZLcofPk6nne5oyODD6ixdhG
         A18uxXJcTGrnucwL6ogMRHe50rOei9mEApYbNc1CIVWX7jEDRZFyxgc9ZKNfl/6tdPzi
         IXcAoxba6S9H5LH9XHpoEQ7jybe4ClLS+gGK0m52G1ciVbA+iLXoeMZWCPIFAmEBTORI
         4ia9+oeD2uDRYvv6y7CqS/utmDfpPVGC0OBBfvUMHGozz3c//e9VuOgbQmsnIIkR9QLx
         CDdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=osKTtnEqvsfHWpvAarR+ECICpyBJwymRS1uiJTRfU+oXiT8225tNhrPwSxEILjlTRx
         UN/I7eSwS1QqWUpg6xxVF8pgC8gr+fDUBydGtFcKLScF1BF+736aqg428GaqvfT49u6f
         tN+TxMOTBmUM5dqCB0loZXB1S7bUF1/J+9uc7ZufY4NZyPuxsUKo4ZKOBhfpcLmSP3Pi
         7XXsxr3Ciqnu3o//7qPCBvK2zJH8/Y6KMADgGxG9K9mq+6B5Me8APneg23WgXgX22Oaw
         qsBe/nnCWApkMtooQMf0VWflULRDn1R0lCWu/hNbUodTg11S1VLHv3h/emET7+PZxG1D
         sd2Q==
X-Forwarded-Encrypted: i=1; AL+hErGTooNsR36v/f4JPgoJqycZ2cpczMkD6PHBl4WF8fRI+GMHdo+onuJM0YZMkSnHl9UoGpFLQapw5OM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkokQ3/wQPq4YKbBtIwnT0mkW/seyLGQUdR7uLHbjCO5Ok7k2o
	3IWn7RqBWw/cizyLy/UzG1DMl26moZk8loDl3eBN1faOFsAygxl2vA9trdAjY3bDbrACw6KEg2k
	uPAEOV3TyeEw0eMaZu3LDIR84ZMi1q64=
X-Gm-Gg: AZFdTZdsAenE9gL/FO7aJx4lzC2yuzMJKtPsG7czL9AQRh3zA06Ct18bkLx4CZvfY7x
	7KBz045kkrfU/Z0yb5xn4O8gmKDzKMFuJ3s8bFSrmiobvGwDQEMgkM64MXpny7Wj95wUhORBcS0
	UQEr5GMI2YN1g2146Epj12uw/iwI4Z0NS9nBnJdrzfk9mogVzXA8R9G9aAjF9V7AuJBwtGWE+yL
	y40OXIiiiX7wg4Nw/KF6FA4TIyiOh3U+WM9fiOpX8yhpZosUgvCCdix8IM8DdN3TaUKwWnMpMFH
	jO+Lmjf6YbMtObqgmKfoAVE/gKmkEHOjVEE7zJ1TmENua3as7FEH7JdyafTX9Nc7U1Zy4r+N4S6
	dvDQLunAYec6f2uODz9J5J7UV/VpeYVrj+7t5xeoS0/87/2iXQbXmBSqCLjNPT/atiVKqGCA=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
