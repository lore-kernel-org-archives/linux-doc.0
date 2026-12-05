Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506986;
	b=dz+B+cDbDE3wDbq6Kdpj6nA7ENkOczRN0zhJ3nm9cpBKrq2ZlsZ35nA8qwsa9JGchTS6
	 B/2BhhudOkk+3FZk0tCkFewG7bLxGRiivakJn2R1vD+cOeGMYWqK0Z8GDt+YVXS1PXsgT
	 Z3yf4egXDZxyhduKYgEzn6ZGKzU8a77PDsWFnD1FPosdZ6sybdYBvRMJzVz86Q2jUv/AT
	 V/wCRz9nMTaai7jBv70r+m8vfn1xGFO+3WlQ+q3BAIVN47mrduHjvY+kS2q3Kdm68s2BF
	 5be4qeYYMpd6WevOywnqCBwooSmIU6iu74CCEqk52VUZYGG7nEXKlp1eNRDWwKO/u1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=VJDrDXWPunYVA94/50f79Lh9N4YE5Avc/4bYBCJLSWng+g9+Q98N3p1mu5EniyzB45yR
	 MZrrh1EZumlzfijtzQtXsBqBelFeYPn64xYBBxquWPB8+7pJVVL4XfOck5ztq9ebZYJw/
	 lpQV27WPO6xWa72vezpFfGWrcv6+0ixMclY1uiJvKMD47K9esnBSjVszfwndB7bh3f76N
	 i0Nlo7Uaj/HY7d3HpAtz6ZKOqvNbV1kiiRzyc8lKcYYH2IbLtEaCNVF4sCcpEJOL+PWfH
	 2/h/sUljaM0Kul1i0iZsWs4WJwNJAZrW5z7OMDaJw0H48ytawXzc2YNL83bbQlrcVEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A802606A335
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A802606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2311691a12.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=lzEwPNS8v/nMkWOOw44h3d+BfiBmBP3CbfTtg+fRqpnTJmlG9GT1zrdroUtgUynyaz
         vMe9ZWL5fVCrus/5HnfOyQjYzfPKZJPYp2Ru2rTU6CWJvLNp5hC+YlnPzcNXa1yuP03T
         tJJZsAc8+EzYhpp11b9sZJeqUYLgL/WLU/V+ojrOfLp35AMEBZTRE8U7coCPsiTDwX4F
         rL6sJaWpVPniWxIiNHbU5Tom8CQsYf9weCFX8MM4l4qPCGNY75oeAbS/ZSKG+mfgfoiD
         EOm1Jq06NuEHgngCZbkBsUNAxAnBUs1yXltvs65Yv5AB56k03ZUk30qey935ds6X3ECV
         ZsTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=DVEF2LCBWby5gQo3NVf+69QwzwluA7H1Wwc2Tz5ef7Y=;
        b=kHqVe/PbWZ81AQAz0exx5mC1u2B9RjaGnoqyrsCVuG1TYPuKQjDSPnlHKH85jxiitG
         W/a1zc2gzAZtWJMvjQ6xZfrPgLovHuyVH8St0F8/esyti9dYEcGuxBlHSThPDnzSHo+a
         YM9116647f4S8AkTd1Ts2EO0HvP5KGQTlbAylwdroQT9M1SSyiEsv+JMBLWpUnq7in/H
         WXy7bn8RkkL79KP9n0AI4wGHq+r/z3oZoDv76viGg80vepFUWgMpqfi7sj2cWQrozG6K
         Y82YAAduC2rKYB04HhjmG/TqTC1ERL0NRMg5Iepeqj3AeBoy6JIZMlPz+SITy+i7b70s
         y4Ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=1xMlVjOmycD5hvI/j66usbf9EbzIKaOZHO9dR0tGuaw2OZ3igGW8iVrbK/sE6UlTPP
         jJVVcAFz8E3WCLCbkZXssimFIxVRlWmKQ1voifLyuNvNFCogcXw2xg8CjkXmGsXTLaNv
         DzKI/ucxf7RxE4XGPu8Xqi2V2ssDc8ER5/xe6vJLY1k2rFOhGg/tlneHiMA79nRWPB+E
         6NxQLQJ1MROmq85VRTRq4olLMshc/3Pa89++uEJ1o5q/BYUEt6CvUB+jeb1x8JUCRi1u
         jjDf25fWmp2G3tsoVxrtRQCy9rsFY5pSMPxK/FnSm8oKvQPhwO2opPx7bcLHSIcjWPvk
         hDzA==
X-Forwarded-Encrypted: i=1; AL+hErE2zuaMB3kruJt0y5sOK39BnI5mhcyY8B2tJcbN9KbzbrXR4DF8TWu5QpFuiaAIo4hv9CMxvEuQ6nM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/Tj9DBB27b2Me7gGgrCwa6TWFiw1NArw3xwwohFXdByci4et3
	zJ8w1rLbQRcpnvgOChQVix0PyOZQD6MEiwyLk2/0s2trWYrlN4w3znkA31YEcfziZ3vr3KiWFuy
	8/+Cl0dh18/uQm57NZCTBzyMgoQpHXaU=
X-Gm-Gg: AZFdTZcnj6fug+sqCL8PxXmZROLfAG7JBa4nTxmwm223Gx/oLaIUqh6jASxRC+fM9J9
	XutR+XjgUE3ifCDmNRvQ4PXzMrDdfUXERaJnQasiFwb8FS7wG7MLL7MnPoK0wOs+2XY9juO6+hB
	tyFHH2ytn/Fz2PLeeLbyr/DyA3UfWhD+GBqHvwqfU0NPzrXR8pvfvnUaMFXxA71tudCHrktCpYv
	siTDI/xbx981eAFwTnDy2QFmu+TK095Cc05yNf8SFqT9vVXIPQ5WBPXGVufffj/jfbWwcPr0l3R
	d/ryveiGLTtisA06Gu3DJkNSTTDCzRVw7+Fl/DD5lGXWsC2PAeeZdqtF+vW6/FAUhkL3IU4B4Vh
	A1NE8e91z+BiKhfK4ks8aqe5IQp4BGSjyWrAm4gdPXH6M8ZTRtZfQZz95a7SBpu5zQHTvhA==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
