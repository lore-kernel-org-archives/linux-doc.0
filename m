Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966138;
	b=YSMdnxYCrr4UuGWxRGwWN4Kjnxj05i/BCgPoRrUCi/CxQt3AgCyrV0KcOkppTih0niq8
	 IVuz1xfnrx0sWw49Gi3SR/ugWxTd1l5a30fMUh4IjuAgR68RV41eGJvhkdX62oN6d4Lej
	 gT1pt00bAzqpmZnhRoDaNh3CA4AEL7SKgAoqDAs3XHw1gpv2NahV2Tm7ywwreioVqFIGC
	 wG2jUnV7XBKMzt6RtDQqxnSC7zY/4IwZ1lqP/LrVovlkS+VmaVHIvv2S1WcNTMDsZxHa9
	 APMRJZ356pi77aQrcCUCER6pGhWx71XpybSwALmpwSTDqk6IMMVqJi13dWEmPr16JbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
	b=zwdW2ev1NUQ2WbgMrXTQx8snvd3VdDDcGUVyeIGeiWIggZu+83HkOSMEqYryuZ/VOkSO
	 RTSkU2W6a46XXF+N1XhiDMayexwMIY5RJL6HwkrxRZ5JFGNXJfoeRdD9M4/Q+sQxwrVAs
	 Jxd3/9BZRg2J6jQn3FaTRKJqxJUhFHWxv/CNmNk6mRb5MymPxSIpIzz830GhuXWzLwlJN
	 xFa/KahsxPpGQbtqr65ieO0yroXF4y4BmdJXFSUGLK3gT1SoANZj3tvEOnwvdYFXj7+tn
	 iZPgyjDabkJdJ4hSdt3kR7M1GRwXoR8KSl/Kr5rrCoafvbtBFzxDzA3v/AXyzjnnTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oU8Lh5VN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3489606A336
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3489606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oU8Lh5VN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so8013215e9.3
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966136; x=1798570936; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=oU8Lh5VNFb+M8DxEGZJjIzI2UxtOrX+8w6MGZ/KO5TfMaNqPBQAs6W+8oJMjxBSbSc
         Z1FyASd0PP7iH43dGy/1XEX64UX7zAPRuoZx2ECx6zyQI+N6tjYtck3KxkWLv2k6W7Dj
         do55uig298sxoelRZ374AqQ74dwSKeFao1Tic=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966136; x=1798570936;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=iHvsy8dvlLhHX/YHjMPAnaZklAsHF78r721k9M8BsUYp6flFGJNETJ4FTRlShc4rN4
         yIWgJosU8gY0zrcB2dcetAkuUs2EV1dL8IRFnXBDlc6iUrZKh9A74V7jCS6OfURpNOBj
         4f3BJ8vx25/L36zbrT5ag19nBvP/FWRlThrOzumS+UVi038/pnZ2znhRyQQyLfVjb6Nn
         yufvFs01G/WH0HUokkKSUt90FyBxk1w93nR329Y3Fa7kM3l0KF3uLC82SHakxr3gmk6R
         TJuO44shooptaI5o9p9NXHykAsir3b/FaRQPGiDVItlQJBikqA3NpQ6QmYIWqUAdm7EB
         PTdg==
X-Forwarded-Encrypted: i=1; AL+hErE7BZWnARsiuI+Wo9yl1h4JuzC3DImW/IPNA845xTqSkwl8ITmCTAAiKzJdYV0ah3Imp+tw8X6H24A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGctrOWhxGMwmOZpH1XDow04D4cplJzP+A6EXxQO+o3kMPgfixp
	kyuwNp0UJMbpd5Y+LrdSFuuI+Ox7glsiAK5rKpnrDsOnWU6Z+XP1dZmTaA4MV0OEOgA=
X-Gm-Gg: AZFdTZevz9++nIqjdBdUi61W/Bb2li0fVZ0SE5rOn14G1qXsIajrADkRLCn2H54tD22
	FWGR2ZLvN9wAcfcXt+G6RivkQ9d3Z7dTTSvwtJ+9BumUwG5Fv3cEiYWeTOM9EIGS9/exJVxvNVk
	S4ybEq5FSAOGrq0s/3STFjzNJrxi6ZCYK8e7bGsyYpfUg5dqsWG8BKwycZTZ3/2KXfapIilOXPI
	1AWzOYSDm1Z1CgtUnFZKjfGMFn7MFuOqpzGNWqi+BR9L60VB8ICBUZVZOPYkMoXXLltSgMegXPG
	frjbrKvbrlQzo4RNRJOoKFJHHm9+kAaa+jVJ0MhD1H+187wGu6vhG78qub9elC0EDN43BUil6Z+
	7LvO7EcQrrDhOTn6MYVp4H20p3ij7aUbsNUs/XgfgehSGVb+txMQmmUAaGmT+raCxtsOHEM5Z6Q
	EzcnDc3jBTXg7/C8flghwt02WlJ4opnNm4JD/WX3XR7dMisq7pQW9uqsiwK+o877JBKV0rJCD44
	1EBf+vu293DrXblJNvwTNG6r0kFqePUew9T1CgGtnES3ASC+VfYQoJsGNbs0IuHMshsttmBIohL
	amQopR8rS3ztaARdt66bdUTxYIzq5CgZtI+cBsFf2Ct6Vkk3WxFBVXrLAe5kl0/dupKLL7Bu3/L
	1yfUw2/lfcLGUXQper/nqP/3+NUFe/dxf+fNEZQNFCFiBqW6jY0bpsZrv3l+W0Hlhcw92bhqd9S
	xfT5YuRxkvC646uGmhzWrQw8SwvIfWuGv8BkOK6FvaQqOv1ZcqoMBqeYbNW/Wd+NDy6hndDy/Cb
	+8+grGPXLe9
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr62272235e9.24.1797966136016;
        Tue, 22 Dec 2026 11:02:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm20843028f8f.58.2026.12.22.11.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:15 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
Message-ID: <ayrJNRpVkxj-yqwS@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.7543600994601118990.b4-review@b4>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894483.2551658.7543600994601118990.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>If we populate these in luo_session_setup_incoming() (see below), this
>simplifies to the number of sessions and files handed over by the
>previous kernel (as recorded in the incoming session metadata), with no
>partial-count caveat since both are fixed before sysfs is exposed.

Good idea, that's simpler, and the counts are there before the first
open too. I'll do that in v4.

>Please add: Each file is counted once, when its retrieve outcome is
>recorded or at session finish; lookups of unknown tokens are not
>counted.

Will do, and the includes too.

Thanks!

Chris
