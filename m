Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629565;
	b=KAI9gj6tRDoVxO+IbuvJgxWdF4ykG7BasDt2bTXJba5wk+piGpbaEZaFd1U0jWfnK5AD
	 0pIsUo0wEM9kjZTMYMBt/cQEzBSBMHfpnNn5ifUaiiOPNfQgz9DULlL1jgUCH/z2oWrDj
	 vRzzUgxasy2U1lV+WW9yfeUaGRJ/V07+O7LvBa0vrZOPxPE9AHR+c8O0LC20TtojKthJH
	 YR7DzP0zqVCih5XB2VZllsz/RgOPs0HH1j3I+Eud+e241KngnzIm/MpnLLsQTF03H4P6b
	 hd0YQsL0cKyHQ5vPewE+2KdkXsK0qxNuAexJ1hzq/jpoBjBsdsQ5lBP0OMa/RGsjmKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=NMlrjKfBUYi1SeJt+0IKiOMxGeqbqam6cX6p7wAY//orISAmzsNwWGrKxJAqneQppBXj
	 AQWF/iQ/xcFkIHtcIDLNS4h4/Bfh7fp90IGTc6Hy8Ud23GovVtoVMafb0AWDlnkEhAdQp
	 67L5iA8HYVRrXNli32HC/q5wbzmCdsd0++12B8bkwizAR9+FYYN9WlNFzSFBUqQHs4Mqw
	 82LYWE1pkx9+1mHaOmJmHIYDN9SUeJhwYU1DjiXm337wFTxeWNmkbjQY2NcSqh7UWGF8u
	 47haQBkhJrkO08yo2u7AiWI1nZXI5OhYqDddA9OX6uYAgnv8ROK395R81Swjt+6idPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=O5yS2juj;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF31606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 21:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF31606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=O5yS2juj
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2756536a12.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 13:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629564; x=1798234364; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=O5yS2juj2NXKnaeqMlNrFJ0OEkqAK5eW/dM+U1N2qdCrG5M/XX5btOBc7XXG8K/38H
         DXR1t64g0BAL5o3piLG/Zs6VbpBTAU+kuIl2BAx7dddVpmALmmWiei6CElqfNybI1mp4
         GS/MdEr70V/5Hg8zey4dSnG0NkKHqFeR8XLeI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629564; x=1798234364;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=f8OD9dxBxwLYYTYknZhuZcrtjeZlDhthCNZRjH+Lc45R3fNX7VoRyWHLGEvcAzWs8J
         +Ul29xjiRdskC68hp71owt5jhgThVWtgWwRjB00EeP3Kiuro7apmjiYfCu5663VldJpI
         Zv2gXYVQrk0JWK3y1PcrayM+Kgh8u1LEgOvm//PjLB3IPQxs92u+WGbb+HEdsu0U8yfZ
         d3Z5lyyHFL8nD6AULJuep9SiNWgAv/u62ZRSTuU6QMjJ2xCp9a4FAvfDCc3Mv6vMuGYK
         AqwBvYCs6g8C8SLUqJdNVsB7qW4TOudoagMeRqz1TFkGKiOvOTxri/qJ17GGSI0FW8ST
         xiAA==
X-Forwarded-Encrypted: i=1; AL+hErF+aUCvtkpzDXtt/HcosfTdV+fnYRVgnWi8DAHwUMZrZepmV1+a1rZuPEqJ/vsO40fN0NwPTHgT9S0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8sM6ZVoDWdy7DSMw9kc2hAGtXFVCmi1wwjDAAzLpuZL68cAgh
	CCGePu8mXxNeeoLwi6APpKc1cQO4U+nJnXWE8hgTQ6Pj5p51fL98B7LPUxSBZhP5XHLh4b79p/Y
	KUy9mBhLTJA==
X-Gm-Gg: AZFdTZcdYGFVrAUkr/Io4B4lW/Nc75BU4VsfNmwkKAit6jJFgNMY1kbIV7Xd5I5JIxw
	vVAMUSfnh8UbscStGZARGqVOelPiLK/tLEcY1N3wXmTDxKyGQwg/0DOotDnlns/TG6J0Lxk6JiJ
	n48Pf/xNTEO1SLUfHei68wC6zRZKrcOuOLM+4CoUoLzLrsQ7OmXXtVr6ZDMRxeyPZ7i+vsU2gCl
	sytfpmAodCDduAMyd9zgHcyglXCbNKkaWFFnpkWEuh1RUgpYNEjnYvUXGQCexytC3mYocHkDyJQ
	PAIiaXNK7xutXxgT3GJm3Og3KRWNiInf4d5sTeT5Ebl92kfMW4/YxpO/8vsmdjXRU9+OTRNsRoJ
	eck8lKkE5vJa8j0vCrdEr2gg0E6kqKj5KvFjaTUjH28wk34wEa3RBAwJMtcThZbHoDpOLtzyNu/
	PGs9VjP5nArdEoju2KetF17rZkJjLIn4aDHNOuj45Z1TEi5O7vDaFJYq1m+uNjQuBTh617zdIqJ
	wzpHw/qgYEy3SXO6BorfYMoaFYBN5uYJziTr/NHSnS9zMi+ywtKWPb//CNURQQZDi7RZ2Y6aZOv
	xkS7LyIS0tEdacybREt5qIbz4MmKG7I1soBELJu13CEdZtp3nXKlx8d5wjgUWpd9wFoO+q+L+eb
	ZPIuc/bRhVRrhOhHRrJaNkgtT
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id 4fb4d7f45d1cf-6ccb0239747mr2288876a12.34.1797629563653;
        Fri, 18 Dec 2026 13:32:43 -0800 (PST)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com. [209.85.221.41])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b284bdsm4147994a12.18.2026.12.18.13.32.43
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:32:43 -0800 (PST)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1276566f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 13:32:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6U1lu7f7UjfPwlzwJ3mu74yd5TwrnW5U/9mcruphlxtFmGprx4Lj/AvygxBXnAXyjXvRl8AkP2wc=@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
