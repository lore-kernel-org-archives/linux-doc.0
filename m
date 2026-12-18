Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=v9398jtTjL51p7DbT7NZ8XObkTY0zu+Y7OGZ3JFat2VI4IaPvWnRfvIjDSOnmFWNJo6o
	 7IBMW0G7/x4+d9be2R6W4V6+TshSMUZ16Cy9vc4icgIY16SypEgRjNei1thI3nb4mjudW
	 9fJdopewzdsPrblGp9q4F90dlRIP+M/v031p28YTtV2yAh/rGWgA2cV1nPfW7Ay0iRe6e
	 QYI/z5AwHFsKr1Q6uJMaox5if+qEwWkK0c6GS3wk3RT1++TEB447hyKcaJwItHko4oQN5
	 4K0dUwTD/aoO+9LEGCfgiD1+QcWJ+d06txVAxG1LFm3e8GiJ8+eDWbiNhgXqeeAKnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=13xTLhAf4AfdvI+K37sUKIiEfnmg9z5hD5/izX2J2wKDDovKu/yh6jYS2k6g1rdPUV93
	 HO8yw4qeOZKWC/lm7/mQoFip4PJ1pQEqAkP2BbN9uVT6se8OsR9BNdV2U3iqGrxysBm87
	 WfAkkS93n3WSUkaBno1fGs0roo/l/JFcH/azUJJAJAkZsQEsGGola+Ff7nIt2LL5WtyiE
	 j3M4ENTVOSZc99BL7tLp5ONvtFxgmmsuN6/LuyRBt1Ig/1z0WITFx3zZzj0sCJd+qrqrY
	 wC3+mmHgRo5tcZSkcWRbkAmry64DF45RGLskvuEiT9G9251bxiBMlXlhK4yy9auc88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M4vqcoF3;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F82D606A692
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F82D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=M4vqcoF3
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566eb60272so404066866b.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 13:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628342; x=1798233142; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=M4vqcoF3GKNLKXlsc3XPGNICCrljFR/0NPBglSTDOJ5xJGD30UZLTA6ABvludtd7tr
         lce5JHK2SRPew+jPp1hytZ6YFrZN8oeVTmEs0t4Ab94LvTCVrcU31Uo5oHTEKgDWdtwn
         Tn4lheUyVKbFN7WsLTV33P4c9ALEEhgVdDQHg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628342; x=1798233142;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=QlBaJ4AUrN2IzFZ92jDe/QYFV4qw36euL99z0e6YjU9So6+g0G7UywPG8mKUb/yxRx
         AB48hI8MWLvM7K5qRVr/fBPNInDzUHDZVViFwhPnmD6D2N8UeHA6VBNrEvelXgg4lTwn
         F4JGKBMcPIkjmZpF0gtCpRS+r/29LWLfpONHordRSEFiH7Su/7lw3001fBSENSVRxTTI
         6RKPolQz1FARmckSu0yQTybTVNJoi6ChORi+ykpDu04EStjgAH2gzQviM7+gzukiSYIO
         sSnrZIs1mZPUXaLB7izfaDK6+TsI4tavXpIQUtMHbHIX+k9vc0xJ1Vq2pQDB0OehEVMC
         FSvw==
X-Forwarded-Encrypted: i=1; AL+hErFC+Q+ReIkTOl0HmUnnrSrSZr45SJOU7MIgZHf8ewVCReCD69vGtAA6OXc50iFPDw76DPtjjuReIE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGEYLe6mnlI0qpeL1nT+rzhceeHUTY+IiuqhQIY21Z/DQAYc81
	IYaYj5WsrJ8bvNe+KM0ParFUxp4gUyYbtmo27PZKtvdg53imfieOjno7TZqhPgfazCZf09L7BLU
	xHXwrTMM=
X-Gm-Gg: AZFdTZeLvWcSgx+DiqxDcV8eCsR0TDmfkiam0dN3dXv6zX/iIsXcRcqquuUszgAI0dh
	nLWxQk0gewe7uMVAc55RolpN1g3dxlIfHjMHujIsBOuDaOLiLsj5hnpBZNdhB01t7pA8vY9To+A
	e6M8JtGDzz+zKLzk0vhXZoXGSNx6UrIeForupJ5wjcST244FcDKmwUT2kcf5dYRRG9UP2lxUCq/
	DPeP4rIznMf4pvJ8dq4jONzTYY9UWIu564Fl+drs6KBpcfHc5WLaqj65KPr073KGz7Xt9mWm+69
	emtfgUKFGCXcWButnH+aB8l9IO5sQoh1D2LSLHw+1sLzHRhfYC8i3I2OISgPslbMoPh1JcCLN4m
	hOQkrWWiDyiL4VG3sWHuFsuoLFFUZZL79mhqbbo6p8LVj8Cav5k+BhR9VkMZXukcTcuRfxKZB2s
	u61cz+MmFJpFhSp8ePxEi7pRyo3iTRXUuNc9PfvmRwIU4j+o/AxsN2jP8OkzcHazhI8RHeI8l/5
	N3Y67XYQl+FN4Mxhpx0Ob+TA8pSvzo+WkH+DljJSUIoYK+z80XhRcGlYdR9XF3SrByI2HC3RgBT
	3NtmGagVNMq1bwipxzH8n5yJ6jkHItKmiFeNBpFyvUsaIxfmw6UdD+x8+rxd3sW8KlIPwgFqHR7
	zCkgr2L4G94wrMbC/6yc1ikOn4A==
X-Received: by 2002:a17:907:c651:10b0:c56:c3c0:ed8 with SMTP id a640c23a62f3a-c56c3c010famr188609566b.13.1797628341711;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm65312666b.32.2026.12.18.13.12.20
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559e9bf774so339598666b.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkLpB+z88d7SvqQBylglrlDcIiOHoK9EkUqz8FgtzSn9CJIHmFTeqI4idYA805EO/9hl8aj2noIaY=@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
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
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
