Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966145;
	b=AT4/8Uhbxj46A+W/6X6QTfLX6U0ZVZwfJfoziU2rneXhHJX9F/q5WjdByNlx4V+Kb7KH
	 SusDuSAU2VODhKDxgHzAzsba6DEzlT2vLX5wZpjGwdRXSidD19Y1pN1jnh03RbfuEqXb+
	 kjB86JXG4wagGIExqwiJUSlQd4fMUf2Rbz127QETelAYz5awN5xjSYWYksscUwBi//bZv
	 SS2HvX6DUi592/KysQHdPmyiFy1ZTm2xlhfKaBw29iNDDlZNzLL7yaZ9MnjSQhnprOcqo
	 V4sVtP9tYNt/24o7zcY5ffFH0dyiOSxzZeXm3vje0VmLVrwNZMwLpWhge6IJdtJ/6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
	b=0yPWespkmIJgGGqkneqduPf5Ir5dpooG1xU9fW3e/ucJSDOqaeGcVIm1sqOTrjqX5V/2
	 agqVw9VJRR05mB8oQNhgztvyOtEDqMPl07Zw/WJWgpZqkn/Ctw/0/JpWyQsn6CMGw6tux
	 y9NVnA3uPn+hqVQeSK3Dtwoz8fi04zkxem8dUoURGZayFStZxk4v2ikTEgKxlowFxJrlZ
	 E8ik1OQ4muThRedvDjPMAnVY7k4Esb9cltdUcDYXgEGaPK0j2Dgf5wrEMdBlP6HPmO5RT
	 Z9TTArRXmwt2wjDGFjL0bCnRM5Qd6IS8P35yrgshNVl4CqDidQ9oGo2biZ1ualZwdBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBgbEdgq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C72606A684
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C72606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBgbEdgq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff4679153so802216f8f.2
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966143; x=1798570943; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=oBgbEdgq+hy4nPpTdzB0pQ1wnBIY3ik0YvFrj9MQ+8deem1ih2h+mbhiyEZtnTqn8D
         jDn73d+aE20Dua4SR/M13e4DoOkfgxjLc8HLGdXWMvCh6qyuTkYG+pc22FCFc0qd1J+i
         hLetkJX+q4MhSESxt1NGLHUQkMxnXEvocEVmg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966143; x=1798570943;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=TVIPTHA9rLwJf+AsbwF9ckffL2zBFeMg/TCYl4OkjyYYFlrxCjKgdeidYe89f7dacC
         1XUDTeBNGjS17xSY5rqpoh5R9ZVhAabukcC2sCbH0OepM1qYgrU93L5QLWLXP5PCOcVb
         l6rutJ2DlsftgFRWOggRBLOH0A82U2oOJqv0HheIThHU8Q560qhBz2vefZZ0Hp4AiGLC
         ImAhmeOXNhfo9y4NSV2B7rJGZBSR3E2iMSDH7RLsbkrQiDQ8dsoR1RcSEAxfrols3b9A
         cGbUwWCtj1jm/7RQsbSwXVYviXTBvaeh/J6QQNFOyevIM2PGIS8iCgulBbD9+27cwaPC
         /5kg==
X-Forwarded-Encrypted: i=1; AL+hErGVCE0BaA8WY2k3E7yNdasC/9q3AsLRY1nAU6GimE7+Nw9ssYtdhUQIfSNLZJRsq5ad8wOTD5c7MCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIw7y+DqR9/skKcsDPFPc0q8Zf2NY38yuSx8NYuMMg1zmrcEsf
	XDVDws0z8Bv4pv7543NNy8eeD4waznsL1Ix276zwA+iXHgvu1EESudjRJWDJKLavFA8=
X-Gm-Gg: AZFdTZeWl4rIPRzEgxxqXOitJyyHHOlfZIP1ANgdUp11b+nedq02JtaNkwAS+SIjHGp
	P9EKSuNtJwf5Uycm36KzTIVJjdnkzsfJwUxrAbAvookrnMmZO4ELu5P4iZqEFhzjacj54ntKmWc
	bFYeyriUD2ErYHpPph/oVqUfERDA9mDeMNTcDsVyt8/Ewk4UVuhxcgf82NEKZBOBc2FCMFZSlj0
	ShYiV/VYbmqbrnAS1ZcubbJiVzeuaLJ5MoIlNZjpGWdvxi5TwcWFXOndEvCADe+xvTNVJfE/8xA
	QSwKM8dluUhi3Oj7viLZBIvLuNkvt4R379FZakwtYIcJ8uwTJ0qY/AgNHNg6pL22V0LnTsfaoZ7
	ixX1bSquSNgeaCNM/NpAxY/fOCwvzUAZ/VNzC/l/abXkUQ1B/vmxaIjjBetTN4N5Q+z0TH99Z2k
	Bn6bNFEjUGlCnUCWKUy3ljVXO1Nor7T0WVbIVx0kkRkzRbU4nbihF2Z4cxZIqhfPvRuqE1mECqy
	RYDVHMvueU4O65wtzqYtAIdEqQw21mdmJq0Luqho4IpGgfdjpRnLEqFCtFKvHZR6KSCp+09BL/6
	PYMa4X1/fdikWFS2DqQSeTj4JuZtmKZHo0M6TBszY3CsTi8Jds54ImrHZqswGJSAqt0VXgBSlja
	ASkwubxyVtejg1gYCC9AYtTNJp/5iqE+zBFxHp/bAFCjvBPfcO59+JpCBrTRVfM5mi1xbG9yxS9
	NCa0q7lDnYY+dxTVC1EUNm45i8Gu9Mii2WJT0A+OGw2riM/qgBz6K4L/zmHV3NIXg7SlktM9v2W
	jHmoazfAy69
X-Received: by 2002:a05:6000:268a:b0:4f1:3e58:85bf with SMTP id ffacd0b85a97d-4f13e5889ffmr598880f8f.3.1797966143018;
        Tue, 22 Dec 2026 11:02:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm26495880f8f.20.2026.12.22.11.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:21 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:20 +0000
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
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is preserved
 and restored
Message-ID: <ayrJPIDSlTV9A3l-@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.12098689162788791039.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.12098689162788791039.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I would clarify that restored_size includes memory restored and freed,
>and that both are 0 if the handover failed before reserving memory.

Will do.

>Move this right after memblock_reserve() succeeds, since a failure in
>memblock_reserved_mark_noinit() leaves the range reserved in memblock.

Good point, I'll move it in v4.

Thanks for all of the reviews!

Chris
