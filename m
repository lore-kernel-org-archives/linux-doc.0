Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=Itu0deXEfc/+bMbh2V8Iv0536ZUO716KgKMovuqWI/gopyIxDTBIjCZd638bN+GSndWW
	 usnH4Rn2el1zu9ZQdUbMjyPwi0mFhpkn1M7iQfjSHTEljmEvMpOayMpkabZ+K5LxY6Ggv
	 AjJTRqpX7U4ZveaNTyOVo06PUZwXt68PBLAlQJfzstpjwejgTO3mBIeeDyX5+sO8XXIbl
	 fwQO6HfWfWTBmB3WqAVumFCk8KM6LZ3wo5/BgV99I7m9bazuMpGdPcrjEyt5Ofkk6MUWp
	 gSeL/m6gBQBG2dY9joPuQXIZqvBI51tQq8sdwlCt1dLXtl1912LHrDS7v2MR6doYF3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=2luELP4xFsvE/pjnPd6HLJoPEVI7TUHbDi/7lFFy5CH8sF9e6aVZDy3XkxRqIs14ZBIq
	 rqnRwLJp2hrqDbsQfedtZl6D4hcYIs0DVUSm3BqbwfOkaGWS8+ZGHBBozAWDgibw5/zq6
	 oeZf2IiT277i/p16FvKXIhnxCyiKeGcVg0NoFcqhhkdi/PdOVOka6/8sJP0Wl1apKGwoD
	 lpfEimJ21QwNHDi4QUTgt0LeA2fUULv9CqcZVgyHcGVR2D6k9KzjpSZgeBySHWQkaBmSN
	 gnnWSRZU+rOzciP1bPf9/tJu3cThLJC6SpWK0qI4C9SmO+zcMc2bzziXsSnXUhtSdrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BB7606A325
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BB7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1352278a12.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=OR5minNgQmnE+pgv5ak3oJRF9x50kKv55JvTiT/U/00zq2GeVJwJ92Bmr0mYAi0zZP
         UlAHKIQceblTjgD1ulJbYqag/H8n/qoMj4lm+3jcGw7wUGScxSos1jSs9YmCDLi8zcUY
         6w5DFzQ5XCU0LDeWpTMwzyyh0BKbgoiYTQJ6cf32NnTSetyrhjnnpn845+g2tUrfNc+i
         IGzuW0lz91U/nMOmpuo71WnVjh+B3aeXcT8QPPQAgmbx/Uyd1u2+b3BVYlvrGRXI+NNk
         a56lj4BCCdQr91OudNjDI6VT+xJciX1qW1oyDJNZWqLzxFhehojvqpeCyCWMUw35UQio
         2kfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=R6KgycZmUUFjZIdAYsfTW1qbTYdwk7biPmLio7MClY0=;
        b=RQGSxmqHGgo66oSHfib/O3HZBvOu1qCbfDaRxthJTmF3pMKXxZMrnBgFTQ8N6tGHu/
         UeNSXAQj+XTTbq92k76gM/fyeSmRHCwE3PnTI4XtHdLYUjEcZcZm+5XclRO3970oN3kJ
         R/5ECNVvUjZVjLz+q+8mm2zD3k3hWnE5U2pLOYHDOhCKirEf5GCqZO+kkvr317rEJJ73
         6YQdvuiP+cgEin96DjSxUm5WRzqTNh+tfVr3MsuWCgvX/nEYlieylT9wUzN1F8H4IvEB
         eULOdMfGrbOCgZAR2NQsrZ3F3ydjcvfj14M5MICEmcj8+HRGBBmaWiuB3rZeAtCdSQOa
         Ym0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=JgNmHIDo9XkcEtTQPVDz4ZUtGFychJ35y53pgyWF2KjYWRqbnBceKVAR8IZQWhgx7p
         xQHK4LKy25suLhVc7IxcBdO11YsYm4KMfLQCmzkZ0sRGnC2BFsHFnYS2y+EFgPcQml7/
         eEebCB4ri1FzCdSh5tNU8oyYmx9PHhriDLdC7nut2avwrls8EVH+630RilncvRZuwT1Q
         6roApX1EB1oPqsfkTHG1uqj7EYetkjaORATyZuvGik0Ox+gXxjxPEevKJB9LZgQ8egvp
         +pdGGxJB3+r0qIEv54U8O/M26IbfKMeT5q5k/yERCH8t3REXspu1k3mHxN0TC6zt04Zi
         ObRA==
X-Forwarded-Encrypted: i=1; AL+hErEDrOqHF7cYAk8ZP33XyoRkRQdeVKAuQzVFCXkhKmmP1BdyciNOEDBhQc3w7ehyHqtUsM07IbdbNmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNa5gYR7hD7ZK/ot6C71oveGNAztsTcrGzSCwEHEcuElFebMFZ
	PqcXCb+YLAxpwPfUMFNUEI29KyQyP5/JN2RJ5iS73BwE+6w8JLqsIoBy+YnxZPHRvmL1dsGP7/k
	tMcsn6C2pCgnULEj9bcc3/kXZ+dcsaDE=
X-Gm-Gg: AZFdTZfyKdVW/rPToNre02m4AvdNc5IzrNcaQCbAiFfrgSpPbq+zq7M4IF7c4RbuNH1
	4KsuAmtNTyXZBiNCWxFIcZPLdFN6KzWH7rMIJZhY/mEKVSQm2yJGxNfBuOQFTpvBEXhEHB7+yAj
	xeY2K+uPcdKr6cKCwOJ6A5cPASnvuMOMiBgRa5qR69/STnwX1JrsCnDhGDFSIjv/jpmkAIVx9nu
	x9o18nDJe9aP2rXbHmsf9u8QTBo/8aPQKifQMzptX3nGHFsRAS+wCJucoriGTnY+REAdP1uAETK
	lG6rLzbVf/5/3KEQ9mbPwPMUAy+6sf1HX2X7PRZKi9xv5XN9deKJe44RswhPbrGXc59ruZjbLMZ
	F8tHQx9uPHtVsalr5jIouv79vbIfRUn9MOhL6XbMaGhuAnee0TIWzAa/ph2patxX+Ny3YjA==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
