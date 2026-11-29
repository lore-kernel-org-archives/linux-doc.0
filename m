Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=W05syf1IhX01LEKDZzP65kS/WYLYuA7FkBjmWQcYScQJhqMIO0At5nxdatXVvaMMblHb
	 wTLu2T37UYt809TmjUj6iEyDn8GdcwgVah8dpyokUe6qCEhYaSOo5+4ElXaHI0s9VrFvT
	 XGuXkagVoSlGZETu42BqQ2bohkZCo3QRblm/SpV4tIe2Y/b4yR2PTjGM+p4TVnTxWHija
	 YJr1zvqZCwYFt1MFVoZQqekg+4PKiVs+q0qUc8RYK584eCSs+LcB6ZH0kVDkaWKCfJLHi
	 e/dkACekHfZUsEaUzPQXqwYqs9RpB2Pa2Ftd4TMS8INoWBW0TWKaPhezD3SJpV/yX0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=GdcyUjHx+MdEkI3kFnJw+Dv5J+D5tanrIOweaSQmrQvwxQZkHeNrExIGsjPaBIQri4G2
	 YQpP2wquIyr13pfbkC5pJsp7uCuj2VrQvSfg3K/9E7Yc1Yo0vj2on5R544D55imzkW1UC
	 /tJ4ujr+rD+GF/yixs06KB9o7yP7UKDHe2DuFD6EGSjyeIXE4gEM7PZByudirSJhf+fg6
	 WA8DwmzAW49uRgITDWTGfbF0NmMNbgKgB0/sVVYFgebrew1EG9rBND4X0TOsO+augmh6w
	 Svm9x2Gt+l7X8Od1+xOB2e6o75XkeaFrHr2lvsAA/7kq9YjN5v//lweQ738qr5+/oqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8784606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8784606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8457180f8f.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=s0HoyBHaorChJt8CZI3dS/c5vN26l0neITWJhWonFIKutLYeMpxvHGhW3Oe9ltfOo1
         Iw7a6N46Fv0iZrQk6Q/mP2CXY7TlKyWlH8QV4aDjSAEBqUJtXZwJX0UFB6PCHbG6yLbf
         qEtTCMG7n2whGWvvvTQWkrv/z75Ry2VT3y86BDGQG01fGayJ8F8JX3Li2vOm5JPzR0km
         nfscz5t+yNpiej3OSxyFuAEvHXDtj9Bh+Yb2bi5+2XI/4nJK7JkAjDme9vkFxAClkDzk
         XEo4L2KsipDMXkyVYNfhU0PfJ162LnrDCXCUSz+pvD1Aigg/SSDV/0uQmAeFqm6YO2yi
         jY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=OQxTWvZVp/F5iUqCZ2046SesdyKldP0iiq1Gm0EKzMEVdAD3pI7ljoMk7uTyy7uhnU
         43DSCGCYEXUuZgW2XyZ1ej6EEhrJREo3Nb/8QpWWf0iN/F0X4xjgQCjTdSZRX3X0W957
         Uk1j+btTIKbXSHvNp1UI6zfOg9V1r63p4R6p8xdE+fo4aRIR+wKXs6oYtYor2ZfvC8Ls
         Wc2WfUvABa0JVW802GarlJHEGWLRrGnhQRceG/+1m17MU5wXqCkjOJgyQE3LRzhdNn0k
         gKP9l/0vOEh/ECBE9DYZyrZ/VJcOK7HQ/Q39PFIxPWazrBLqPWQHzF7hukVU7MhsoCEx
         HzIQ==
X-Forwarded-Encrypted: i=1; AL+hErGxb9AHPXBOPxg+EuCCJXSRZUyefm7BE3RM5LVfNF7oDjqTbtG4mZ0/6iCL7BKGdcxG3KmMvAKewJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/SdacEwMarsrcif+C3bhatddJq9JbyTJj8GFNL5hC1k9rAz8d
	oCFaVMT9bnTE1WbJzZ+rdqqUcdLkv+hSthnRuVTfVDdOce4rEDIeWOsu
X-Gm-Gg: AZFdTZc5yq1VYfFTieJIX79b4E2Tmbnyzh0z1YUcrNyAV/IE9CJHvR4nyK40vAevFSj
	all+WTqc11rDEEBgakKdca4uv57RASC9qmcVRHEt5FAhWyemwy7n9rNim6liC5BmzxtOvpso2jD
	uvF5b3HyKZqPVXuLTCjRn4l/Y/whfSEWuv7sJY1TdrWOQLFDySpYjKJFCyvqW2KALXi+11BKLiv
	aVSFueZRbBwV78AituncZiTAC0UAB9UShwOSKJAOxb9H3x3XYOmVuG9HE6EmGTKNHc12iKofcII
	wkot0IfI8BQIL47XYhDPgKfJVB4ebEogZ5KoKv6MQYr6B0v3gPYg/AufFpGSrbuMCBNhx+CgQ/I
	XKG5h56zZ/pIhfcbqMQsVmVuxQ9SHRWMnU5Cur9i6WHZK+nfVrkIZpRgHXyjG439Gh+NlocHaKD
	zxcJyM4IfE2fcIkAXq8aXkVsuMXUCosK1NlY+6r6t5aZvFbA7NG0Ngil86cRSxgNNDaU73fhsPm
	oXk1oq46jlBzkhsvnNasNRJtY9FaPR4SWfrH7g6GZdgYOrp+82+n98qkKjIHL0UCcCZkwCZSVHS
	UtFWfiU35xSYNt/ZNIt93/tYSDLkj3IDEaaCqK3VCkf6AUA=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
