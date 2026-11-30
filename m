Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052308;
	b=NAQfqiNYZ3LvqvWn+792ucBO4gdKKp49YSko6Sl3EWaJIKKX0ogVWGFQJvQFD05MZHTo
	 3cYnX7w19qn4WfFWT/msqQPkNH1OzIetzLCH5d89KVjfNC2lRganHghlTo9wk1k7uL4Tn
	 Fzlzi3F+X+RQ7N8XaHsHg5rI3zu+UYv3cK8HDPMAvWxl4hhJ0zcXw2dzU2rhpcLlVv1XO
	 BPwny2cbI+qgt1U6tZHVZadQ7NnnkWjFs8hAHi8IXoTCfsvkMr48VP38J8C+2UwXKOIYv
	 QJVir2xeREhzZo8de9aDrRvhHNFWqO/m2bP1xHrtUscj6fVmRjW4gWHtSgN7s46wdlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=n26JsxJg4yZreR6wGQDr+zwA1ZWdzKCyoCyBUKQ/fR3UjFO+3yOBRQu720zILx5vZM9U
	 /hWAlmyoXcK9f18g1nmbW61i4I8Dl4d4wyhXEJ0cGFbBBh5IgQUGllNJTITzIoOvPjTBl
	 tfRzmcokK4B/6fvhqKtfyxnDshp7YM/GWxno79dFUvtsNHAwNcoy6bL+CkC/H9EA+kZJ3
	 pSKv4EDw7ktAMwKjtMILZfUId5rV02qyHupH7E8fkRXCob5lSn+CxIU5H6a9BjCw8X8Hs
	 kOyZVc1+zmwVjSbReVLTs5TWutROrjahEQfV0PvM3h0sYPzSBIbgKJnCr8W202O9UAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF4F606A320
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF4F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b88b74e54eso12887344a12.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=kkpiploK8pFR/o/a8/8mEBFUpZFvpKKWzvk8LbHDPPlrMB51Th7rYpcpEg+GdCDRyK
         JORyMrlmqDy/x3Cewhn2kOT3dfW7k3mj0b2ezl0JQTV93ycNJgkwpW6nguixxyxkmUWk
         l+ceF0d8Ah/RfiiQ+QA0YY6jS6+wsoiPWYO7uGV8jzSRJt856Eih2Oj3tKFU3R8dej0x
         IrSFWpcwuFlk+u6vpcPqe8ZSV0Fn+06w0q7I8GtBZ+ZhIeBqZl8ZDESTP8Qu4ZvWm9BT
         Q1lmz4haR+GSNhwkVFf5W/XMSx1crg+8Fqa2MS8yX73hq0zwxUzg+zkfj4kVh/L2T3xv
         KA+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=1t0V8Ypws7+goooTJ5zw8jrP86Fv+kwtcBEw7W4UaQA=;
        b=TUnbQUOe1ETpzo9NSUeEYWnze8+18Jx09KAAat3sMzF0M1dtU5fdZwSMHVeV0v//pZ
         92/en/9GqsiurfaJqfEmKznhTHvaPzLjRgE6hd+sgyCMIM8IThf+2E4wwBERvG/0cIT1
         hoRQ9CqpLCq1dlQ/EtBEn+gkV8tvWmdF0l4wbNreSijJ4ra8171W3kPFvRw2Fc4uSFiA
         IKqPLLsM4vOr1mPT2HYITZGN/8if5Ab7FCZ2/TYR6HMaz6FdiKpXiYB0XvnCQxSFMvys
         6xlvyS+O4mh/HbKAKsljTEudGgBg5WeO37siMt0+vqlI4RsnRmP5o7v7gmKSaJd9Sytd
         uYuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=Y/OYA/GCnetSHK2l84oVhxYzCObFaxRs1XW9DSFtgm+FdaPwlrOz1rxfrx0GpEckuZ
         T3weYDxDva+uzW7vUfAxP7BMwBrgxHcvmWt3g/RzCctUCR/hZw7zqTDRuWEAGhHkl8fJ
         1+geqAoMVjBJ8pimMJMQtoDEmO4VcJKEvZHTEKikW5d0WvH370rVTQrr2pyECaen8pF4
         dSsNU42GWmdlyrchGO+Wx+hcmyXrxiDwtIIXdyP82Stidn02ReANWBTEEabAJzjA60Nl
         JfFlydjd2WLiVwC4Rny9L66u/AEyjG4HzsrahjmGN/uDl0HXnGCnVANn15v0Bhfs1LNq
         mKLA==
X-Forwarded-Encrypted: i=1; AL+hErGjxyFneBI+QF3Ss035TnEGI2KUcP1eWs9PyW2Uz1JDIVcBWb9FGTYRsITEduHwHoie9yLn8So6x8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MrpL2/Cn3CI9xraszvMTEZZbpPfZqM4qs+yBaqniJoHZIOkfj
	akz0Pw04IL6N33rjDgyi1rzjbTMyui7Sw8M3tyBQNpvpHalGrLBMp1ViJdOLjHt9kIKFdVfg/O7
	Y/Fqw9A1xWt1OMzQ5xsyMa195atgPp2A=
X-Gm-Gg: AZFdTZcNt7K5AFpih4TUEnG7eymFaptn2zrZxV3Ln2QePMeKgXrRUZ0gN2wyvAYnZ5J
	+i7DhiRK5qYSqNKCLliPSk38f8rLoC0ORupIQRmKSXIeO5vtRA39g9/1WXqHp4nBv+YqubooLks
	43hfiHx9T3KUQUKhHt0HktfF2dygUlSOfU77MLfcGchPNl/h9Ajakus3veSiebGdBnPlY0akoCd
	8hkevZSh7mi+HJ2TmmR02LOER3uIyssm/xDGh83xUUBnOYufR/3K0CWf9tyZdzfg8k+V4usylZh
	w/Gw5XBUW38Bw0+5sVjYVlT++G5rDm1UzbPGsD9WTWH9esdpNOPzcfXM3oTdc8gwXM7R/CoDtaw
	KJ3DkKazOC5lX8zrkzCyfdosBTQxZzHAA09yBm63OjRYW/jChDbBsG13ATm84f2ykhuTZaOkHaG
	Yy
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
