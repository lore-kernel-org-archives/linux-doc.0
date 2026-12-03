Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=ojmA+zoNN6p3akpW2KyiEuXlCMTY0f7ZwjxEScIVPaMm+0osEmZpIiJUtO9MFAELbZyD
	 GBJPNR5Y329BYBHnJ5jpeY3azG2fHR8Ari2HyIaVcNH+pkqtiLUMRnaFUdA7kn3FItnqp
	 UKMmQ62Yoi8mBUWm6XnumjA6l6OmUvIE1qsfTRO7ijCjhXPFQODwivAd0x/mzNDc1x1wc
	 lzDp3E5ySmirwk1XB2I4709s9VQHa+3bdlHkF7zOXRDOZDDFhvqKBUv2qLPyxvnCn+pYa
	 4OUu1jCql7xubzK8Zx+or8IrU/ux41BygvcIygId4d1R302zNq8Bid1QYm7YgNwEoBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=196sGlrb/i93BrtiP18FbSm1ol1L+KFyDBXTTQfBqbSUTWacg4yj85fvb4PIPQm5sn5j
	 SAK2QjpoJwAYNXN76Rg4HEaoh1uhQ0wc5oqp3pCgolcYbSOzPfWVZKDv2eR3xy/SAXkTS
	 5FjeI9LDQ5uLmBq/wd1Ud7RFu1QXH9n68NsJNhxtYJobZTozqc+RJdIPOCuD1tVcfUtp8
	 tLC5HwAG+2Q2e/YAJx7Ttern/TQ68Zru2GsgGUqiwAp03ZxYjwQ97Xm6FYhYTa0o2/TB+
	 /sjFjxjvCnMeCjB5YHcjEbeHvAsWnxImgVeE1BUhOBaFtfXVTqKinERV8rKt5tjgDEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECECD606A335
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECECD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so544878a12.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=kDaooEsuzm3zRE5obcl80KORz4Zeljx6Wfl3J3OtrUEW6thZopf+ILZ6lSmz4c1YqN
         rhYLu+FMWhy3HblRGxeQzotmLQT9pqMlz4rzXL3RClOqT+HlUyG2ZNO7XiDeRrADH3Qw
         I6hH5THFqSuEM8Po//jrkOJsIFllZTeMSVVsXKKYxiGio0OmQVd4oSgppOcQcqfmYxvc
         4oHNsb7T9WhIAO4HFjsUbOJhTJYz3wYyK+G+BU0HKET/EMtmSrGaP53ID4T6eWjJ7fXl
         cnuckov0sc8g+vy2+1pXFzKLlLbA2GFSI72QmOCMKGjMR6kGi2EnrChq6y1IqUObbxa6
         Q5CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=saAbWdJDk/2eUJ2FE304pe2XrtGlAfboXRQZRFaiia0=;
        b=mfaDOUnF43Z2Hnh7P7WIkE4+y1LCqMVtWiR7AOPv5zhxlRzngRh72gjexe3SH3y7C0
         gUy3tfOaquCyow97lp1sClt4novRNAekXyD4ATHCGBrLPBY6bIheYe0SiY52hf2lINcd
         meNxAY6AkqxZ54Ilb79eVlUbUo4Y5HsRYgU0KKPQwlkCj9fFn9G9UCxn6UBeI4U3WAbZ
         e4i4hTOU1du1v/aMtNEyk2VCXPNeVeNks1q6n0c637zehVqp0r3ndrl75s7BH12hxPDX
         ZfF8zkg2vk4xWvjWFyD1QRfFbwarR0scQIcpg2yn/8cMlj/p94sozKzvKAtUT9XocrqZ
         KMSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=hJZU07uoUjxhJSiLtF6buk97gV8VHpXQOy2Bnlnw1wecS1EXaYns1V6JugsCC5TByS
         x7SJMGkBAkHu0uD1x0rcl9S+5dO1ngbKACVM1o1oI96uA5oVjDmxAbU/rDOzknMBaYXw
         7geBxguCEiOemFZ7D7mP0v+OFiLx9+EZ6jmzgemfn/qQYu5Mg22301CnZAZwoJrHjbCG
         Gl2bps/xBgT+diQ0DE+X6qVhvEiQHK1oCV199UClcQ2TD1H6BndOJhPO1cR/TQd2NKUz
         /eZUAqAT+RqFRbD0uP/iv0zECXKy7+uJtfELSuxE96svqloUkXYRsZBPN3s0SSRKWucG
         85lw==
X-Forwarded-Encrypted: i=1; AL+hErFUbxJvbKqp6sHtN4EY0zHPgIW3UZ3Jn7z4IsadNcrXFzJFJ0iwbNVqtnAaszabR9cFGd6OE92SWn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ne1toMFw82FrcTO+Sk8Ngcz/BFC0Q/se1/BtpVHB71QpRVQCY
	JB0j5F1HkD6H43J/uB4eSe+wu+yR5UyNVZ/7WcHRPldPT8ka/5lg7IX9GwGgcVJXJvHv+C169yy
	5+d6gYsYTrwni1wk260bBbKTIoPCgeAA=
X-Gm-Gg: AZFdTZdvIM1I7lvrHJaRwdcivICGliexCF9hTbR3yxXFp2TbqWMxXfMCZh0kFcxQUoq
	k5HN22BcteLuB09hSIfdJ3q5mNVqgEO5MzPt6+Q/YzOxH5h1vPpuKaUD7DUQvUxwaEO0AAjZ9nD
	ELr1YmWnIUa4YYMe2iYWZohBn54fe28RlkeQXiGlTa7zz/2vqqREjN2JcICIfhdmh6OIcrsEjUc
	cGhVkQwEWhMpbOFnBV+mtxnJGPueQtn5ZIZGVyzR38xzajHkvo+nfvP1OLa96D1p2b7D2W/EiX0
	NkEK1Vt6C/BBqz3A0AWUYxfDnHRhH4KikKCYIWTLdFi8ABtdVgEac6rPXIhakIk9LDTfvjTEPpM
	tksZDre4CW6p+Q3pyAGD1bHSrqwTgsJB/AnmVHrZyKCzB7SPLsspVB8pAOJE4/OpvSfoFPg==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
