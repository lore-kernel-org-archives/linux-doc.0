Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054034;
	b=0+6wIbbrWEkaC5dHXNaLv7MJVFL9UW39wwQXZov52AVzSCM8cxNXEtE3GZUiB/ZISXTu
	 eHJO+aQ5PzBDi8BifGJmalYb1/R4GdXLFxJD3nXuPn+ogczc59k75ggg2NYklrTkC4erM
	 a3SfHXHOjLeDXWRJzBRPs9zdTZOQM5eAyjZEndMnZpEOXzJFYX6BZv+dnUkfwOXIjN/Z1
	 s64SOv6sZhHMYJEwJTkvQhrkdDcflMyVUwzYEU3eR7uZ4CJ+XIavUPWWMry2fy/nFNiZY
	 PRC7dEXpMsntmT4fRGb/D2qTe9nALsbQdkmiAzZ7l4xQWWxN4wVVJ2qs9pgTLsdb/oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
	b=0hxaEK95mda511V2fPeUUOat0EaUbiBJkxJu/+BQDi902Q6hKPmCvyq2lodIgwf2oPTb
	 KS5emGA4HHGLDWh22Ph4xTab/FTce7W80StoVyxc/H0a0eAX/pXk9IV8Fu/5byjbetSxc
	 ZCqzONDgBo8vNTzrbhH/yTVEidnhi5+JFRvUrLjZasYPxJ8d6SMQEZNOxJq7557oFKY3Y
	 MtyTzK4/Tw4ZeER01HYvQ8otX8dyX0fMyeJDoWYA3ZhfF//kZu5j+BNA33NAkn0USZD9Z
	 HrbJWh2PzQcQPGXw2JixtZ0VgvEUYA15W6y3jFvUIiEMQsfZ+beAOItHWM31XQAylYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIDQFfvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C59606A32A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 15:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C59606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIDQFfvR
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so16717955a12.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 07:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054032; cv=none;
        d=google.com; s=arc-20260327;
        b=PNaLqPHAImTsvvA4aqpBRg+TOZFPYxql+dEDaQG23nWqlIpIIgau3i3/QPLnGa0VZ5
         7uHFzKIYQKoKXkY6HJEINXOAhROXn5puosqQfA5PdKwK7lhNKIWpMuvrVeZcPFvUfxgx
         AqB75IXNZ/Z+3aGGl+gdgTDslwxqOLHZfyzU5zpW62UcmR/kbREc0S6PfZ8XrT0B9i8s
         dXl8pl4MiXspVHtU8clqCFNPqglv2678wBBHYQN4icWl/uEWCcDKWeT9vLm5tRSiMD9D
         RkyfD2obor8mvjFDRqXvOS7VjZuNxF1U5pz8+Cr9Ll/zKc2fHTmDDscpGC8r6Z8rtW5e
         b5SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
        fh=kP4QJDEPML+b7HcoXIAIjTVSbz1WSFg4VG3ZVdIY9E0=;
        b=ArsXRiKALhp32XXSuW6oatYkkeJZvQGoilcPMElcU4gXAgl9ultRpYb7KocEYHTkV7
         TT2RPSdVj0eeKJdvFUw4zZDuhiHUo0Ooygt/w8ob6f+BmXbGdI7CVWOiUfDFUUjM0DC6
         jpdjAK+nnkLkD7pHz6+3bxsQytg/C7726jJcSbdU9TXzW+XGGkzHsvULvZ/dbdnm3YUY
         kVvZNv73/HKRTVu5HLKKK0wVff98HCzSLftrEnpsMaMacNwM6Q9IGsPp+b7/VNdmVLNy
         zP+2i0jTyvcE5TpA43cX/2oyQI6yaJUFKp5+0eaSbGXDlICtGT6JB8vWEDO+N+vmOmmS
         mM0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054032; x=1796658832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
        b=zIDQFfvRh/0b71CLfZ5Ocsll2OKXTRl+F4p9kveBpQITRRnablNcGuQt3qNiZorozo
         EhM5uiFtvYQT5PhVkDqlc3ZqjOdaA9dY72XDDxBF3OwVS6OahtLXoWECW7BZp6oq39bq
         8S64QOq97G5hCjn6UT2CWF4zseR7coroEVvgefD4bq+3MZK5HUKq1zYXtB1Zi3ypGlol
         1xQqon9APloQKa3MsdJC7ooLGbpaQWs0JmGFOQGxwSKS15+1InTlRx+XR7aw7aogkNqn
         A2knGDtc4t3S/KQ+hebcZJZioatGLzuNTjif1GoUipuJlROGMSG/SYflWHjWXL25sw90
         kfPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054032; x=1796658832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
        b=EzuA7YW9j0FCimzRyf4eO5Pg7a69oHiFYYJ0Vr8z8Zlq/QGGlkV0waFgi7wulACtQK
         ObrFwOQ4xzcfP8HJPKBkq+x+eTAmeZT1O/4UepxGOXvrtGQNL7eak64m7kuxjRLdeEEl
         JgO0I2wBs/RCEo7V61+yCp9q1H7rdlExpJaJwqjLcJwXXjkEOcm/5HBO14NkdKpOpUZm
         zx3JP0bFbaFUSO2Y5/VT1W5JG7VjvUErUrnbil1RQGjNT5VMAVJcCembZSHruiMnuSgP
         NdSHMsCGvHAdwegq3Z5lDo1MthXlSzpQLU9SnEOgNqwkQvTfrdRBmNzrIMKqWVfcGdgY
         cZmQ==
X-Forwarded-Encrypted: i=1; AL+hErFf0dMvdjm6uOAeuwC3OawC7PAPKEV5v/A+60rYUO2ojN7R0s2BpUKnybE93mht0MC++WjX9EQptSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mvbk8lishkRhqTQ9WZtz+ZEKiLLDatzFTRgyOxh5B/YcCSB6L
	yQEI13Sim/EFbyoLtPZEA0KNb+BVZE+miiyBsMQRyFuQCN0lWc6HhqODMIZxaXMKipbVBDixtA9
	DgHoS+W9WIvvtwVLYQljbqChe3oiTd6E=
X-Gm-Gg: AZFdTZdyhEfuJpvnSTnPmMfnBAaj4Pku9066wcSRd03XBjZlE38pWtDwobtUtiyT5Sk
	2RUAiwUMjuYMjQzXQAdYkuhC/W5TE87seTWB3ZtsfO8OBlX7OMlWztmdmZmLvSSAqVJzivehBLv
	Whlc65+fviixLYiWAsDR7V6lQZywILssmiflMBLtUnuwIXzUk7diRTWj6J+xmL2y1RM8zi2DHns
	bZGdt5JmvjdgQhp9CS5qWmXfDkmkSbPHXL3+V34eRmNHWM5ZiImr428FxnQStc/5JClMzXhvh3Z
	m61cy1wPWVY3Ge2ZmY0p1ufhr+1NCaBliJRxSnZDG7RumUX0ZVYcC9JlU1E3/Ftzv2qw28rrnNy
	80mKyFqRvwktjsMwEnlXI0uRO/Ph1S/A0C1hyWtITpB72p7ZBnA0d+YGLaFTBkMO7xQihFA==
X-Received: by 2002:a05:6402:5d96:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6ba37d1839emr16781739a12.15.1796054031740; Mon, 30 Nov 2026
 07:53:51 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
In-Reply-To: <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:53:39 +0100
X-Gm-Features: Aa3M54rS4dwQyuMK2_zGmINahDrH_9YdmbACJxlFshig9z_SRPMuOSXLI6jz84I
Message-ID: <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Mon, Nov 30, 2026 at 12:28=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
> On Mon Nov 30, 2026 at 12:23 PM CET, koraynilay wrote:
> > On Mon Nov 30, 2026 at 1:00 AM CET, Amir Goldstein wrote:
> >> On Sun, Nov 29, 2026 at 10:44=E2=80=AFPM koraynilay <koray.fra@gmail.c=
om> wrote:
> >>>
> >>> On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
> >>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail=
.com> wrote:
> >>> >>
> >>> >> Add read-write and read-only masks to the fileattr API to let
> >>> >> filesystems advertise their support for specific xflags, like
> >>> >> statx.stx_attributes_mask, and to let userspace specify only which
> >>> >> xflags it wants to change without needing a RMW cycle.
> >>> >>
> >>> >> The masks have the following semantics:
> >>> >> - read-write mask:
> >>> >>   * for filesystems: advertise which xflags they support changing
> >>> >>   * for userspace:   specify which xflags it wants to modify
> >>> >> - read-only mask:
> >>> >>   * for filesystems: advertise which xflags they support only read=
ing
> >>> >>   * for userspace:   ignored
> >>> >>
> >>> >> And they should be filled according to the following:
> >>> >> - GET:
> >>> >>   each filesystem that wants to implement this new API fills the m=
asks
> >>> >>   according to its supported read-write and read-only xflags,
> >>> >>   then:
> >>> >>   * for boolean xflags: it fills fsx_xflags with the current on-di=
sk value;
> >>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and=
 the
> >>> >>     xflag value in the struct field;
> >>> >> - SET:
> >>> >>   userspace fills the rw_mask with the bits of the xflags it wants=
 to
> >>> >>   change, then:
> >>> >>   * for boolean xflags: it provides the xflag value as a bit in fa=
_xflags;
> >>> >>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and =
then
> >>> >>     provides the value in the struct field; if the xflag bit is se=
t to 0
> >>> >>     instead, this informs the kernel to unset/clear that value.
> >>> >>
> >>> >> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to st=
ruct
> >>> >> file_attr, both __u64 to match fa_xflags' size, and bump
> >>> >> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
> >>> >>
> >>> >> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> >>> >> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use m=
asks,
> >>> >> otherwise normal RMW semantics are used.
> >>> >>
> >>> >> Add equivalent masks and a has_masks selector to struct file_kattr=
, set
> >>> >> according to AT_FILEATTR_MASKS, so we can know when a user of this=
 API
> >>> >> (userspace or filesystem) supports them.
> >>> >>
> >>> >> If AT_FILEATTR_MASKS is not specified:
> >>> >> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and str=
ip new
> >>> >>   xflags added in or after VER1, so older programs doing RMW don't=
 pass
> >>> >>   them back on SET;
> >>> >> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask o=
r
> >>> >>   fa_xflags_ro_mask is non-zero; if they're zero, convert the inpu=
t as
> >>> >>   necessary for masks filesystem or do normal RMW for non-masks
> >>> >>   filesystems.
> >>> >>
> >>> >> If AT_FILEATTR_MASKS is specified:
> >>> >> - on GET: if the filesystem supports masks, they will be filled,
> >>> >>   otherwise they will be zero, either way return the full struct;
> >>> >> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op af=
ter
> >>> >>   permission and support checks; if it's non-zero, convert the inp=
ut as
> >>> >>   necessary for non-masks filesystems or pass the input directly t=
o the
> >>> >>   filesystem if it supports masks.
> >>> >>
> >>> >> To make both non-masks and masks programs interact correctly with =
both
> >>> >> non-masks and masks filesystems, add:
> >>> >> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
> >>> >>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
> >>> >>   vice-versa, returning only the converted bitmask;
> >>> >> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
> >>> >>   between non-masks read-modify-write API and masks API.
> >>> >>
> >>> >> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow users=
pace
> >>> >> to set the Project ID using file_[gs]etattr() by leveraging the ne=
w
> >>> >> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
> >>> >> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
> >>> >> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp=
 both
> >>> >> the {fa,fsx}_xflags fields and the masks.
> >>> >>
> >>> >> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
> >>> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>> >>
> >>> >> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.=
5
> >>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >>> >> ---
> >> ...
> >>> >> +/*
> >>> >> + * Convert RMW input format without masks, coming from userspace,=
 to input
> >>> >> + * format with masks, for filesystems that already support masks.
> >>> >> + */
> >>> >
> >>> > Sorry I am not fond of this terminology as well
> >>> > It's not like the new API cannot be used RMW style.
> >>> > I suggest to stick with plain boring converter names like
> >>> > fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
> >>> > comment below.
> >>>
> >>> I really don't like v0_to_v1 or similar, because it's not informative=
 on
> >>> what it's doing IMO.
> >>>
> >>
> >> Fair enough.
> >>
> >>> > It's not like the new API cannot be used RMW style.
> >>>
> >>> If the new API is used RMW style, it will still have masks tho, so if
> >>> userspace does a read-modify-write cycle using masks, the semantics o=
f
> >>> the action would change from "I read the old file, I'll change only w=
hat
> >>> I want, then I'll persist the changes" to "I read the old file; now I
> >>> want to write all the flags and each needs to have this value".
> >>>
> >>> In my mind at least.
> >>>
> >>
> >> I could not understand why _set_rmw_to_mask() is a good
> >> representation of what it is doing.
> >>
> >> Please see this code for example and say if it reads better:
> >>
> >>         if (fa->use_masks && !old_ma->accepts_masks)
> >>                 return fileattr_set_apply_masks(fa, old_ma);
> >>
> >>         if (!fa->use_masks && old_ma->accepts_masks)
> >>                 return fileattr_set_derive_masks(fa, old_ma);
> >>
> >
> > You mean mask_to_rmw =3D apply_masks and rmw_to_mask =3D derive_masks r=
ight?

Right. you can only apply masks if you have them
but you can derive the masks from other bits if you don't.

> >
> > Considering it wasn't as immediate to me which corresponded to which,
> > I'm not sure ahah.
> > Once I understood which is which though (since the ifs are also inverte=
d
> > I think) I can see why you thought of apply (derive is more explicit).
>
> And I forgot to give another possible example:
>
> fileattr_set_to_masks();
> fileattr_set_from_masks();
>
> which is not the best but it's clear enough I think.

Fine by me. _masks was always the clear part.
It's the _rmw part that I had a problem with.
Let's see:

     if (!fs_has_masks)
                return fileattr_set_from_masks(fa, old_ma);

     if (fs_has_masks)
               return fileattr_set_to_masks(fa, old_ma);

Right? not the best, but fine by me.

>
> > btw my current code uses get_only_mask, so it's more explicit that
> > filesystem that fully switch to masks keep that as false:
> >
> > @@ -389,15 +391,17 @@ static int fileattr_set_mask_to_rmw(struct file_k=
attr *fa,
> >  static int fileattr_set_convert(struct file_kattr *fa,
> >                               const struct file_kattr *old_ma)
> >  {
> > +     bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_mask=
s;
> > +
> >       if (fa->has_masks) {
> > -             if (!old_ma->has_masks)
> > +             if (!fs_has_masks)
> >                       return fileattr_set_mask_to_rmw(fa, old_ma);
> >
> >               /* Both have masks, pass the request through. */
> >               return 0;
> >       }
> >
> > -     if (old_ma->has_masks)
> > +     if (fs_has_masks)
> >               return fileattr_set_rmw_to_mask(fa, old_ma);
> >
> >       fa->fsx_xflags_rw_mask =3D 0;
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 9a8de4190133..1c24de0ded1c 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -64,7 +64,13 @@ struct file_kattr {
> >       /* selectors: */
> >       bool    flags_valid:1;
> >       bool    fsx_valid:1;
> > -     bool    has_masks:1;
> > +     bool    has_masks:1;    /* struct has valid masks */
> > +     bool    use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but fo=
r
> > +                                in-kernel calls (set, only in) */
> > +     bool    get_only_masks:1;/* Temporary. Filesystem doesn't actuall=
y

If we want to be more honest I would say Transitional: ...

> > +                                 support masks yet, but wants to suppo=
rt
> > +                                 read-only / get-only xflags like
> > +                                 MAYSHAREEXTENT or BTIME */

First of all, documenting future flags here is a bit questionable
but I think you can skip the example.

Also, it is not really about read-only xflags, those exist already
it's about the xflags_ro_mask, so maybe
"Transitional: filesystem doesn't support xflags_rw_mask for set
but does support xflags_ro_mask for get"?


> >>> >> +/* Flags only for fa_ fields */
> >>> >> +#define FS_FILE_ATTR_XFLAGS_MASK \
> >>> >> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
> >>> >
> >>> > I think these two similarly named constants will be confusing
> >>> > for coders and reviewers and the special-casing of PROJID is
> >>> > a pain for documentation.
> >>> >
> >>> > How about FS_XFLAGS_VER[01]_MASK?
> >>> > Do not define FS_XFLAGS_MASK so each macro
> >>> > user will need to be converted to use the correct macro.
> >>> >
> >>> > Using alias FS_XFLAGS_LATEST_MASK could read nicely
> >>> > in some common helpers, e.g.:
> >>> >
> >>> >         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
> >>> >         return 0;
> >>> >
> >>> > explicit VER1 could read nicer in other helpers, e.g.
> >>> >
> >>> >         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAG=
S_VER0_MASK;
> >>>
> >>> Hmm, I don't think I like this approach too much, since right now my
> >>> thinking for FS_XFLAGS_MASK is
> >>>
> >>> "mask of only the already existing xflags + any xflag being added fro=
m
> >>> the FS_*_FL counterpart"
> >>>
> >>> while FS_FILE_ATTR_XFLAGS_MASK is
> >>>
> >>> "FS_XFLAGS_MASK + all the future xflags that will be added (like
> >>> MAYSHARE and BTIME)"
> >>
> >> Ok, but "only the already existing xflags" is a cyclic definition
> >> or it depends on a specific point in time or uapi version/flavor.
> >> How can this documentation avoid from going stale?
> >> I am open to seeing what you come up with.
> >
> > Oh that is just my interpretation, with "currently" I meant right now,
> > november 2026, not also in the future.
> >
> >>
> >> I suggest FS_XFLAGS_FSXATTR_MASK for the flags supported via the
> >> old ioctl api and v0 and FS_XFLAGS_FILE_ATTR_MASK for the flags suppor=
ted
> >> (now and future) via the latest syscall api.
> >
> > Oh yes that's a good idea, tho it would also need to be documented that
> > it can be expanded with FS_*_FL counterparts.
> >

Sure. If we manage to document the macros in a clear manner
then all is good.

> >>>
> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK, m=
y
> >>> concern is that it may break programs, even tho fsx_xflags is already
> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for extendin=
g
> >>> file_get/setattr()")).
> >>>
> >>
> >> I am too concerned that this would break programs.
> >
> > Hmm, I'll ask the robot a bit about solutions to this, but...
> > what about adding an exception for PROJID that it must never be set in
> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >

I don't think this is the answer. Let's see what the bot has to offer.

Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
FS_XFLAGS_FSXATTR_MASK?
Is there more to it than that?

Thanks,
Amir.
