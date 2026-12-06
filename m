Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566353;
	b=CD1XAVZLJzl7knlfUV21dhadqdQI0qzDY6xCbclbm2OMaMGGHrBRp0p5ceICzi2834RY
	 0uLL3RVxLoGJ1qh5bNveVwk9UocQHC3ZzQ3fvKNSW1Qw1+nefdhuxdvSlREH91PpKYyaW
	 iGjpbD8APHmqHpqfyFNCmNeBZebpA+x+PkRnptXOA748gP6k7HvlO8ElPYg9cqpgJ41qE
	 MKrnfzTqLr/sTae7FgtMx2AM77s3JDaHlqj4J5RxS9GISEXn0fZcVuSVNYXaZmmVbIe3Q
	 AF6JGeL/ws4v5i5w3jbIhjdRv4Mc7A/7ijswq1OSN+D01tUQEegq83SZpnGSziLUcXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=ff4mt6JxKj+OeS5MVsIUHaJwgGJUf0hkjh3Jcf0Pari3cPv5OSDsODPJnQVaUsMDXrfc
	 e0WKFDy1o8PH87ujCm4dh0wWYlSK+fFcQNa6LEdhr38Ip0iJVnV8b5uJdozn5wuS2mWqU
	 pruBauHSdtXqCCYQcbgHiYAC4TwwWLSuMHkh8VMyApnACo2iM+UrcrNsi5P8k8bANRwqS
	 dO3ndkd/SePOZD4D3ucnFjzgCl3NKb4GkXBEBqa+pzBIoDdOCO/z0cLYsIgJbgzY7YgHB
	 MLCNYI+r6Z1dW8OLhwEu83ScWrp85o6fLo4oZ3esNi78/RNtx9c1ULupdjYFVRy5RZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4529D606A680
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4529D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3212416a12.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=Zb0+cd3yZ6ymoxtQqFc5drRwRNomOV4g0OBxu7otC7uINy2cuG3T0OhpTp7u0FLsp6
         ffoNKgJCbLXKKneFo8N7GYXZkDi7lQMOcZyZtnfPQ6ek7Q6Kb6OofM6ONcQzOETOQv6h
         MA0GHvBsxuWMzIR8Dw+ruCgGaea/SRmfHpa7dy6FZVlghdEq2WF2COmw1+6Irh5rkfot
         pE25jr2rAiHzxI29C/0SQLR89rHcb8Ppsayrh40p+f2nYaaD2qtzY5e2TAJe4IxT82Ky
         3NYNTS4bxhe0jUQ13+2VWHKBeZKwyvp3IrCC5Dq4akhZApR2HaiST2y5H0d9GpdJWty0
         Xbpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=+EjQqeZrbJiUChCHZB9p5MrhsKl5tHDWZ3c+gcqGXS8=;
        b=U3fuyfuBnGW31DtAU55+tdsTkh3Z+ElzeaoAbkMVe4uIEtOBpa2m5JqdTEmY/vdDff
         FSkt2xkWi8d8R9/3D7dkUTf+wpZggpdoh3kMijzbVZOmE4X9rZujGnDNXVLZQE8f8Pd1
         yqO61nIcGhtKzVR8UKYxynGHtygVe5DAE7Nh2+igbVv50a+0yRzgcdU4sLIWIAVzwLx8
         9hvtYAVcn/vLGCpnay/tpG9Qz52gUNe5cQZf5ZTfZiEjMFFBxREcWBV8BkNMHUWmzLm9
         RGtCg/e/zjLkbstRrkdHlvw+O/HVeKSBC7rOTugINtQc/1WWn94VUOeanL3AJVZiKqsR
         Kaew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=N5ApuNiNIKKU0+lpYg0MSzZ1FkjH7IrgaCBae1+WKq9vCudRaq/+tWsVoAZYHRymiP
         HTFTG9OPQjvP6dnfA5LY/5JKFHDQ30dkqk2uJI4T/ZQtlt3Z3vKoy835wGIncr714set
         J5NjU4HdPa52YQe1to8t4lYGhHpW/on0GVPxR8FEqQPkVXsymmNEUO6SnGqzbo/wbSJZ
         g9wRu9TwAkuAwlDo4Q67e91bF3pH55RkAAbrX4q9fx6bYWFwNOpQ1DXnurEONpzZ7Gqs
         rZ+ft/nbnipzR6GtHlgzWcGm/y9eSKkaMjQPsQf1BmbwHBPnHBNvJZSmyXuHClfwWRSV
         MRYQ==
X-Forwarded-Encrypted: i=1; AL+hErEZSLLFVaIaUU9YzCNvfOlB5rt25+fR7k6lYqFjpUCVvF54WtX+OrgDOGvuqKRnwgb/OBmWTsE1Uk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLDoHGYgIemU1zzYdAvmGbS1L+dfJQzvr9JxXgmpb4Dwiqk9xd
	/dh1YzoLoa+ceWm+9SuFktnapP0DHmMNlGUbOOHcyOg0TKx0Vj8IV8DjOkqW94V3t/F4DasARPQ
	qUT1X4PJicgyV/2cwS2Qlro1spSAPVmo=
X-Gm-Gg: AZFdTZdQtbDdER4N+CoaXzUO6iHO3+IKa47mUufD06BwBDBp+64qkHVu6vkZNFcWNM2
	pcrbvm7cQkPT13wylvbabxeDwdYi3cQzugfPVHq6tAcpbZmOMZDticZv/IUEZyjhp5eElwKwjLA
	pbJXDXuLaFkR4wrOa0kA2y7okQJT26Y3ob4Z17SECdNYueaZaHThLVdTU1Ew9LmnhuoMt9H2Kus
	POaevkrzlX53/sakEf0TSQxz3QQmO08LMHnmFYmPDBqo+d6qmhLmRdK91tmO4/1F0NkGrVw1ZVG
	ief0RXO7AJepREZTOnwv7gufHDHZcM9/TgGaXxT9LpvVxXIfOTe9Bmq4RdSKeTinYUVG+7L6ET3
	gRZ2XfXj7sbjbMRC4LgCpT5oSbvVQ/zQdAGQEGVpz7Av64lqrE575mUSErdfV2b+lCDEIGA==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
