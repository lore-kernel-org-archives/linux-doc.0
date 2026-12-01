Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=1/dxs8JxbSqML5A9lo9a6EWwmITILbbLdqlmMu5mDKJZHHE+2bf19lT1M/sS73vsQ9QF
	 6kKR9ExbLpONyoRNwXPKxjqmz/J8CkrT0Nd/rxU4pLIt2fEF5pbAg7qH+XaX8NqesC+tr
	 BZmDAKb8WS1GlJWd4A7EY1GQkFmqeA60qjK9gN1rmcMt0KbnX9KfxDB5L4KYqKqSoD4xx
	 djAT6qzVMZU+Cn7teI1CAeNJUFBnGA5RBJLillkClv55rS18rhyHDksRBT1616qeAez7J
	 HfCct//I/WEM6WjzKgQNWyhHOsMkSZ9T83B5KtTm9QPtAw1okiVN/hChp3OZLNGhn3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=lP5/zPdR5nfTlo1iDWYBQQpr7ZOvyvwx9dfRaQQ5RJzPqSmEef3TOHY70HPU6h4M3HeF
	 r0zPFWlaLOPXbCN3fy5DkRHaE5FF8dq8ZooQ5oy72mpeK4dF6lulMhZrzGcRRtnDnhnzF
	 yblO4UlmE6o/1M/R7ctOUSfe16bYsdO9+7hSdrigh8dQoc3UcRkfrFmNI4eiwCD45jwiv
	 NQOxMvUIdh4aXUYUmuVSgYmUbd9vgCOHYEDRoj7jkYjmt+GT9nqIAwyfioCouWyUePHSI
	 Jsu6ZcSzNxJZUrN1n+sDC+itXySucLydycmHh13733nl5k12RfGilgCpPd/9iy2K1cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B56B606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B56B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so1263610366b.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=SL4WadVt9Yg/Ujw0K1JlCqaZD3XM5mtJhzVdQUhdsUGYvsOwzQ4OcNhem70U+ioU5B
         FhHfwJLChiyUnbOMhkdCFutoYq9eoYLwf3SHQVegMy50mSEgDHJdSU44wktTx4JMNz0v
         Umcl3LuaaoUaZ1vNQa9uEkHdyf4nNhNnoiTow98YuzVa8PWgyAfmRimjME1Ytxs0ox5S
         Kwaw/lvrtuvyQOHV8inRGABp0vC1l7x6PAvyHXuOxQHQzpX8P+UuLBqab/neXGKE4aLE
         LkNiqT+kL2d51BkxY0z9EHdDTfFA2CGgTw5fkxyHibmt0NGlsKmHQARD+qkv4h08dfW2
         I3Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=YeV4EdCcfajkYqQ1UFa9oOs9dWZ/oF95Y3mj9xn0hOw=;
        b=WQO6xGUG2v2wHrVImK33crg5LPa0+bAwBR6QOrptjAvUEKDuwv47pgbpK1X7+eaLpF
         H3poseZ4XAyUcp4xkDVlN29JG8pXLcmu9pKtQBYfsKJzNChLV1pgjoFzdQckRn8bAMsj
         yXSU6FDteKVjULnkXKd0tiPEeNJJonsyzKmdBNWqEbVGC1JGK21WEWb9Hn8HlNmUMthO
         0OfPqiiFPcMco5zzBzdzSFAJAa+cbBBxYV4vvcj4OZnCT2grRuX1KahMIUKUCOAabwnh
         JyrrylHEpMsJLaRheh++syIS3ZoAWy/MZUwPgawSgPIg/fBvyJxjjuSLK9chGppKe3Z+
         Xh5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=RsvKxLW+fFcPIIib+uBd0PIrNjRvH2B2cZpYW/be9s7VuzJPXDH86CeMHlhvkNIFC3
         4fmG55Jo0O0wOCtBmghkgLpRl4m5tZqEdWIvjDhIH1LfX/xm2g5MZWxfO2LAoqvHtQZo
         W2YJycYku0XzzuyEmo9Qn7X20xt/03efr9/HNtEGbm2AN7ASL3IeuCWCUjk40gjadOmU
         hPb8iUm8pCLH3S3WXGfENdCqRx0BZ0bspjEmsEeKa4zvJbtfz77kB591Qt7ZC57rqqc3
         nPLyq1DgHeuTHSW5lNNZPSc5W6hR4JGHGjg6x3LhvAdH3aOU0Jy9MIaQLDW52xwfccSC
         zqiA==
X-Forwarded-Encrypted: i=1; AL+hErHaWnMscBN2q2D/EHxImxHIW2okOug4h+rKxjJ9eq61/G8of5dwItw4rrqIIfXreq7UTO/blDYHH0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5euVXbzslebCFY37hZxrJvVTN/l74sA/9mzSkqS7nvvp1WB6f
	st/mN3zkibqcuVIeQumkyNtDYWrepio8Lw9bWAj4uEN+QCEe8dUs9437OBkhtbU2sgjQLmHikFf
	1BAxcfSaR6oVu/hF80C+ax47LSoAqIFY=
X-Gm-Gg: AZFdTZddL3IhYjO6Jb+GianmD82zAkeBgvjkHN4eXDFRS/7pJ81SUu/5fr3/mPi4NDT
	cB3zJm6G6ipanSsPsj92uSw2NC3Mg1mUviw6HcziY/qZT49Q7olqNSf8kJ85S6edSzRpRZgveAb
	+WtUboDoYLEa/ajcF69MWd/3HXTR64q9nhoR9X+6xPBF4UGeGG7iW8wt7WxZ/2/5i3zUWO/xPVv
	NtMWH1th6qFgrhbyihZt2c3bic/zgoyOlf85tgelZGZozJpGCzaIbEsNe/9k3YOGzGEAowMN3h/
	uVWOfDd7LlNp7uvH9NvA6DT9Zn1sYEZsc39gswnk+IGNvN17YB/lt4g0S6B23pN678j7thdsyKK
	OBXbRRJ93KrXruRBcTkXmS//5dm56elVP/PloyEfTH/SNSqqynyjbFMUMwDUPkgH12rcjgyMjHg
	6xLXOmAwPZoX0IBbQ=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
