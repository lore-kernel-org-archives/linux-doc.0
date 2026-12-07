Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796641339;
	b=QwudQWZdc3BgoVVZvuFD1iVKhTI3K0c0tcjxkQppj6vAUDYUd4DEi3XGnCEO39hqC+o5
	 db+frOBCbFO9hEE5UgyeEK7mb5PQndE9zwZ1BB7uqa2Ovask/ImrlS1T6ckWgIZxuBlUN
	 Q+MNecGOeUpqbgfpuoko3y90iEXIkEBYiLvCzBET7d9JNJnODYTvA5jlual1DugNOeITN
	 c73An/YO+sg+w5itOP6H1pofsbseB70FcQfnzhzQ1zqtN+O98+D+/bKfJYRWijKIN/XEI
	 cfFwwhSKVbKpSKb1t7AAQzLp6udzCNr2XxfgVylnxPNVsjA+VG3fD32WNNpEaJMidbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
	b=UN8y/a1dohQsOvS6R2G/1wrOQylq04uswOj7Q/V/V5OOF1HU3+J8l/+LmsGRNL/CsNw8
	 PS9SvREcVEw6kcyCBY7XRRUwlmWb1ur2D5+Drxl1VzDXeZbR5AuVpN/RU4NEU3lZfgY8O
	 k835ySawIKYRvzzalu3n/Y9Ycpffu/TEbGzkTWjBZxNYZiJFjzX2dEwGOHDdc4TyBGhmF
	 1jbZ1x+3uWismeHXXPYVR9ArUSQpcAhc5qVICvxhGwMwwhdoYN7bRze2WWHKkcX94b5Jo
	 PRQzSIYM6d5ULo0Ymysm8b/UZKwU3di4qI2JZkXBEMyMKCvp0efTIYnbXv88gSPhDzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YgyzbiT5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642BC606A32D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 11:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 642BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YgyzbiT5
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-930c0f9c1b1so350013185a.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 03:02:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641337; cv=none;
        d=google.com; s=arc-20260327;
        b=gUEYpqP1cd+xcqSncyfXpJ5gJGa1r001lppKlzCZ9K3QdLOMLljg3Q5B8b1TlMU/kV
         2995EhIBe8d5CfWPanbxBgmRm5DLmgLa1Vf5y4tGm9ZLb0ia/7DHQSL8h/KAcYShFcHb
         J3smz4xP7aK6P/4dEWWdbP58+5Uck1hPvY//nmo+JwRsdhFp11PMHgNKX1BaK44sNx90
         qlfn1CMUiyMUvyEyDeS4/AOt71pOsdPeLH0AlIM++59AH+iFPawQ5fR6NBMhEUPpUFVq
         btjb5+uAJMLbAwnwRg4a4DTM1QWCPEi/82LVuzG1kl+ALE96m8WYyR1VxZEvghrSZwCy
         za+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        fh=KpRrWKbzlEZUath1pSztzHnKKxRfjOn8Ho+GQz4cA84=;
        b=nyYAzN4Rq9Hx3nC90aswRS2Oy2L1pEDkqx4aYqq4vJ+0z1lvfnixwZKf6T+UIM6CAY
         BDYAtFwwiQC2q1oItaNMH6LsjwegnJ+sz0q7Ady3Q5oYd2NbPI+T024Q0eakKqLfDuta
         Qji9DNKPDzcHG3SJJx+anUNVmSgjZi9X6xvI2xPQqTxk4H/amxqXI6H3EROK+Cqbm7WQ
         ioe7mDC7SWfUjO+Ouij7xyERleG5bH0QlCu4Ss03kTs/si1WHyfulOFct65DpDKGK4ml
         hxRIARHv7Nfpy53jJbNGQ0auz8vghlPieEZMRoCEI65CzGUrL6NZYvMJRXm17VcZMz90
         IITg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796641337; x=1797246137; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        b=YgyzbiT5diz/JNxYz75XTuoHlSZqnkybzcoJuW4N4N7jM5Vj8NJSQCLGM+7aWEByNK
         A05NJiXESDhs+sjz0xljeUJ+XsTgunfOho+5SU+VRRzyVUDhMRSiwhozQIoZ2FCXpIVr
         B6rzRLarNOn8HVjG1zpdVhwXnQVJEPtgfdmdo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641337; x=1797246137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLg8kyAOmYi3yDFa2g5Sqj5+9JhJWXl1Xzic4RbP3hg=;
        b=C50aiVtr5+xthg0BGDUNQSAZTt/KZWPTjaByqT31Br6hfYFGw1NbqGpOSxCvJUU1iC
         lazxuQt/NtVd+osyEayorxAfMIfqTN0ZQMEZU/7ommnoZKVDa3gRiTYh9rAujAHXeurL
         HOPpS/Kr6CdCBBYLlWN4GjP6fpbLiEsQ6aEvnqIDjWwdgMgYE2bG7fd4os+F3d9srxs7
         dWhNFbwcWrnfrqhyrqWCbHHa5C2YWAN59TkV1n3s/bQj81Z6wDFzvIT3L1PkVJ6jOpaW
         WBWvUXu7J7Dbi8RqNrKxkdDv7hsrJM9e+UrcwpPK7uWKPVPcavAaIYgD1qc0YpWXPeh6
         Hdkg==
X-Forwarded-Encrypted: i=1; AL+hErGsx5d0YV3HDLCkIdKFgJWGsU1pXk3X76y4Xz1nHlUcrIpf6+Zzd+r8lb6y7f3xkvJAaWAA+TV08Ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LU/mmEUvtWxaSJoJYJsjUlgaSOIfwffQTXrFVxaBmFiYlUcP/
	v4Ssz37xnsWr3z1tTcMyEzuirx5Qx14zGlnAndJxFqaCQbgWBVXmJUHenfcw4//Ezzs9r9ksVTH
	GAhxDH9S1CHmTG4Xk8eE3HPmuhZ95AerA978o8AGceA==
X-Gm-Gg: AZFdTZeeuzAtZeenYfDaKJpw1yVb7iu9EN8fAgB4H49FV1UVQ5TBi2XeqablnnSlCJ+
	oeUFBOU3ifYdeUh6OagnX90DGnhd14KHfxlIarV1w05OIkMfODhxilPRKd2foIjWCSgi7vxooen
	DWIipfr75uSJWw1Z/h0oRJLrkiiM0yaZ/0Q9A935dZs9Nu4X/1I1RLK46YLqbpfc67zDVbQXZqF
	R6QHGz9J8xc8Q1eR2cANkxQdxK8gd8Tj7FBUylh2fWcMpuyEblGYeq3vOluIRtgljkThJShyQsq
	lNTE28qG96RfBe4Xv7z36zB5CsM/BwGo0p+dTLa63RmxyZOcJcLgD3/jb7ufb2ojSGfbNySVieC
	zyYxGEQUK4mKrFCT17YMGDpJQ3hI3z4He/XhzU5Pmc16556dgF73eyg7THSFaObCI1QY16F+wV+
	WPJ7bN5KqJv6vSwA==
X-Received: by 2002:a05:620a:44d6:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-94a82f4365cmr1441886185a.71.1796641337104; Mon, 07 Dec 2026
 03:02:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Mon, 7 Dec 2026 12:02:05 +0100
X-Gm-Features: Aa3M54riGJxpDaxYuwbkDmxj8VFlyfxPu9jcs__MVDvZcCw2X2_-UaIBbLMkRsQ
Message-ID: <CAJfpegufBQJLKXgTMvU07jBxp8=KatmcYvF4uGWy-4kxTDOj6Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Jeff Layton <jlayton@kernel.org>, Amir Goldstein <amir73il@gmail.com>, linux-doc@vger.kernel.org, 
	fuse-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 11:17, Christian Brauner <brauner@kernel.org> wrote:

> So this adds fs.fuse.userns_mounts_disabled:
>
> 0: Mounting fuse from a non-initial user namespace is allowed. That's
>    today's behavior and stays the default.
>
> 1: Mounting fuse from a non-initial user namespace is refused. The
>    admin can switch back to 0.

Can't this be done today by "chmod o-rw /dev/fuse"?

Then it's possible to selectively allow approved fuse fs marking them
sgid-fuse.

> 2: Same as 1 but locked. Every write that would change the value fails
>    until reboot.

Not quite convinced this needs a separate kernel mechanism.

Thanks,
Miklos
