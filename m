Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076154;
	b=ERu9rcyMLXlORdEDJtIPei3BGiPrsyWQo2Oo8fOOqhciwinoaxU4rhGFXQiN6aNOe1Ld
	 1/8mNj3vkUVUkKV11Qgpr9WdmLold/mN+wkzHloBhxcpyWLIBRD7bM+V4xfpiIfnBcHC+
	 VpUF2DUJD43SngD93UugGIzPo2wx6XKZx3KgUb8sBZT6nD11W3S6JbOELNLZmOpyZg0OA
	 zN1CZLIb5q9Cy62xEfcFsVZGXxR1bwNZdyhdsCFo365XR4woYdNVLe17CstqnSjyNwKod
	 uXqYCFwveKI2AO8UXN+Id+uPWbWugqhaaCImQfFpwWEw8hNhj+OdYjYpw6+Iy6v2atQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
	b=MZk0s5O4Gz/GiUGdHq5RJcnnwNYMQ6MNGKiySqfVF7msf44MeqTt8ICYuTryE9Xi0HyT
	 VCFrPL3Sfh0+BdtEmB5NoYoFLd9GTExeYUDwIpbaWDBO0eVEBbaL80HIV2N4FXGRFYbhj
	 GqmSqEsDCpvKscG5M8EdH1Jiu7ZDJFVyA3juk+AqreQPxYGvIMyw1RQstt1aMlbd7JYKI
	 Vs3OM9sWe7i6ZO8G7EKWIVLQcYvdZF1CIH0mm7p2HZQ3PEmBCaUev9C2+mgo3UXMHL/aB
	 2xV467tT3IJHB15JRACDMZLRkfjqJXkkFFNjm01xEjfkQWmtvnQzjZjt8JJY8ufkp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBEA606A329
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBEA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6011194f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076152; x=1796680952; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=WxYV+r5Akh1UgFcPEPH3AJe87Kk5EBKZZf0mZrZ54AxDyIAThcHOBGrRgI0DKPZFio
         yLJ+pjt1VO36RsUInUXZqMa8CYlpYAqiSyJMWq3osb3VnCja1psi46QpfWVv1uB9tA3y
         ZCb9HABhSY8cVbz/WZKMbk/H9OYjL/gMI8Dy0goV4yuGENep+Bnmr5TFDIssoFPWhKPn
         b5HBuSqfNnRArg7DCV0CREtZtV8GXsA7726vPJujxyreGWpkoeZNItUgAToojkc6YI8y
         HFZ6L7za97t8bozwQE/rxeCrYZBQRn1BJQS6jrA88Fw1Pck/StGHhWyiASKZ2hr7fBm/
         TzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076152; x=1796680952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=ZDsDdb+/43mvP7+OmuRrwZ6O503NY9IRmcY9Mva8QkQLdslSbhUHhBFHfCFa3bePfx
         CkHaUQ7ucUiIbwyXoSQrZtulRHwt/J9Zw7hdEDcuszbrJa9H0M60I2seGGtvNu96x8mZ
         9p0d4LzIU1HEriVXWdfAoBoXXXyqax1uTKPV1ueWRfDaHj5Qq88x/s05w2YAIjwNEScF
         c+VHHjTqk6EChDFghy8UPxRycpUtHAU/w6uGJBM2Cb1wXn/WsyuDdZo5qtJ/Hxw3OY7D
         THnL8rmNLiUxV/qoC6Bo9QIqZTWWNXMmoUzIkuQddzZ9YRdAFDBm9IRZmiGyDyQH62rG
         n0xA==
X-Forwarded-Encrypted: i=1; AL+hErEhGGUCGMe8v41vx1J+SXWdkEYaM9yySuzGnMcjbw3S4EqJKuwqIXOEfmug8BRMATkpavPh4qQ+86k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ccEw2eDBbfVfQJ6J90tgCzW/wASmQ65InvsaYbESe2yBpayJW
	8CnJzWUEJ8gwAl8RoFtq5CziujZ+1W0osC+jhPZArG70J43oIa0m6qyV
X-Gm-Gg: AZFdTZc4TbfvTBSZMFIkG4QzqvC3r8rBK29/dBsbIgMQhUgMUxw8DWm4VHC3Pdtg+1j
	XWqeV0kVSFApLrskt4GoQ3ptmlRtR0HHB3gNqR0CNH0LAo/zZI8KSFmnoxPLFHKmdeOtIhgWGfM
	fR4Ht5E6tzLjPcTOWWB1ESJB4ByOzIRSMogb5sTSsCMFB8n4RsZ+fg16Fz4iaVNAlBIizp0mItR
	kB74WD+m6dY7+SLQi8jAIO4SKzo31IcXWPM2cTKhvfyPsdq1YQWwbVmPTQDJE/zlMByyMJvc8j2
	N8iV17r19aPwd6FrFZyN4yRAnD9n6yUVu/92D2sAcIxW1yk0jzk4ut4sVnH7FRIHlNHfVuOWeNA
	/iivgqZk2qglE54RKLS3NiEap28aXxFK4QJt2SPc76V4dYE+q/ZEidNkP84HpPAQ+ALBOVbyLrW
	ux3FxqMJPEO4MFyiyCZbWNPGbnFviEvVQyea+SVwqW4Pkxr+5lreCJWOQSpQJqSQlAZp8+4gSg+
	GKSfcAl56OinpFnM2cWQH67JWQjAz4KER+RuconPPkgpdM/k3X9KtbziFkyQffcFJ7OLq/CVvYK
	Ybuswq3OJSLVK8KWxdx0YGuitg==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4b76a638a20mr45411239f8f.20.1796076152234;
        Mon, 30 Nov 2026 14:02:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67690706f8f.48.2026.11.30.14.02.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:31 -0800 (PST)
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
 boundary=c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 23:02:27 +0100
Message-Id: <DN8VUVEJQ98V.76UKE5S7N78E@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
 <20261130194435.61572-1-lauri.gates@gmail.com>
In-Reply-To: <20261130194435.61572-1-lauri.gates@gmail.com>

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 8:44 PM CET, Lauri Gates wrote:
> On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
>> Hi, can you try with this diff and setting both get_only_masks and
>> has_masks to true in ocfs2's code?
>
> Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
> flags again, so the may-share series can drop its VFS patch.
>
> One case broke: on a reflinked ocfs2 file, file_setattr() with
> AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
> NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
> old_ma->fsx_xflags, which then include the read-only may-share bit. That
> bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
> where fileattr_has_fsx() rejects the request.
>
> Could you fold something like this into v4?
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>  	/* RMW filesystems expect to not have any globally read-only flag. */
>  	new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
> +	new_xflags &=3D FS_XFLAGS_MASK | FS_XFLAG_PROJID;
> =20
>  	new_flags =3D xflags_to_flags(new_xflags);
>
> PROJID stays because the code below reads it before stripping it.

Right, that can even be folded in the previous line when using the new
FS_XFLAGS_FSXATTR_RW_MASK (or FS_XFLAGS_NOMASK_RW) by just clamping
new_flags to that macro.

We could actually also remove PROJID there, since the if below checks it
against fa->fsx_xflags and not new_flags, but semantically it's not the
best.

> With that line added, all my checks pass on xfs, ocfs2, overlayfs
> metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
> rw_mask returning -EINVAL as in your tree), the may-share series
> without its VFS patch; x86_64 under QEMU.

Thanks,
koraynilay

>
> Thanks,
> Lauri



--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3ycwAKCRDmj22qf5IG
XCDwAQCawhmQb9wokKU2YhXgBRuRWN6CMAo6ZWyio553HzU5DgEA3127OOeNtVXi
Vq461+7bbvacx+20C/0RHLM5icY06Ac=
=2lYE
-----END PGP SIGNATURE-----

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54--
