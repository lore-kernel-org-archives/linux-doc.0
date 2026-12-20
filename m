Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802911;
	b=KfWednMeAqkHd0+hQbMBXo9YiwjQZdEBWaErFf9w56b1oSkUIgRfaO5MjNXJ97ATk5XI
	 xq08z/LFlTPl80TIRCSkbIL4O/IexyQW1TVL2ooOF+zGbJgoHdnGYLxRTzQfdFyqOXei8
	 pzFk4xtpM6lkoa/I+ujXnxfqrWQZ6KYhrND898ejGbZiGV2d3riQyYLbfDfyqh1CxTX9d
	 tStr6HUC8nuaF+yzV1oocw5HOrxzAI6sATxRu5sLQIMd2B4H1Ecg8FkR9p8AYccoTz97u
	 dahfDoDXuWmE4lBzqyaKyQb7oYqdRcS6PHgzWy7CEFein33+1vBTGl1fSbmm11/B7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
	b=SfQtqT4olpEQFEQOaSKcFDlwvJCPSw/yzL3Xm4huV28dhtRmSeZYDXUNnFGjmxzzXXe9
	 idYgo9R8ssQsgzIMM3f3wZwprppbyGGbuVuHSh6o+uwO9JqO6ESZuY5xIt/05sILfyNo6
	 s5BUEMFedaOV2UYvysln5Zj6p+3+S/uj+8OFJ3k7ZxOQLKP1AyuzH4I5+z0SFwwf6HI3+
	 cfzHEJpQafrP4ZxIlsVuxSUgmaRWJkFXtXBvz2tzouoRAEs67rZZjUCoMk2FuRkIu+4BV
	 2YkwpVsKTVp3gqS/QcIeoIdIZazcTw8afn7zH9Tm12sWucqowUIfPPfhKG6ebkGtYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N3jV0VzC;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDA3606A332
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 21:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDA3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N3jV0VzC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso30366905e9.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 13:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802909; x=1798407709; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=N3jV0VzCacEsM48HsPa4xKqwT/D8/ncD4BWaDxANy6kfcdbfqt0vdq4zXQdJiBpbH+
         dkA5kGh0Zd77GNvvE0m3rN99FfATrD1hMrPPXwWHcMbbQBi2dIa6/NSS/ENDkiJE2ZiI
         FR9y2NJnHAkyO8NXQWqDOwHdnbxOjlZMteC0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802909; x=1798407709;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=XcNGBhTy1TWETvqYNto3rYsl2oJhRFdW9XyRJgVIgehWyebGyLGbvXucHKiXy/35++
         rXQY58FfUiQTnXT9IMCrNFzXIprJYY8g1TtkVX943lW65o0Bsczig3iItGnlwrEhSvqQ
         hLTg7aoiuvS8yDN4jkQlsCOsnUliw5VrzQ3tGcY9eVf0B5MsC/EzrDb9boJtZVATU2Xe
         tTOEf3U3dzL/zIO58Ara9ZC91GKHpE0Q/wmVNx22Vh72hNaXzAiu3a2XL5GlDrYDNTOo
         3L86jU+BgqZ9kuU36FRLJmtLUzqutz0m8p8ueiLXTuV67nMfhmuAi6iCjLjZb4fcmEV7
         zPvA==
X-Forwarded-Encrypted: i=1; AL+hErEqqX7Xxa6mHFgrvit/IKUZk6dYGFkcjq1gJHeTSO0431M/YwrRB0dGw8D4E0bUNHieCEwBP/xSvbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiAAV+Q6DqCEESfo9hINEdWAQi3Wa5dGfJGzV8KPeeXri0oy2q
	91xLWIwPs2G0ul1yy7Ny60ZTkT5FOhI+N4hYGqilVPd9GGyGav80DnOX187AEWXz8Os=
X-Gm-Gg: AZFdTZcFxs8qFVNUM/p1ZKmmP+EJa+B9Lg1ir7x+JAzVHWd4b1nJrFcQAC9tbaXoPez
	aA58UXotfbx3bFGkkucttfFD+lMf5hHkGX5SnUzqqiuNqpoS4kppGpxnMogBb7OhDkKwRGOnA8t
	LBgK3FuJ7dZiWOoJvi6pNw0214BYEuH0lp6cyYhzsNJk+ov0D+uYCV2Xh+qk4sCzbRtDp054D0C
	jHN3Kn17xbUYIk1QaiqPzbOuhdXa3ADzFYVTG4SKpO24tdCMvBwkzrsmpmNZxcLPziZDyah23iM
	di9SV1NxEU8pJqlG2u/ajx4fWLKoyf4aEgbHXAtSLGQj2kC9aTBj2mA0wHCCa1Zr4xuXFYpWRao
	a5W3IRgiu/ySzhactU3vJf5usZ70jT4bpjrJMUFEB5hip2q6mFOIPNdY9VB8xkAZnTruD46P2+7
	mbnTlSkMvMAxGqKiSl4JgI8CUN5CPp5v838uvwlbVmI8OEExF9p1HEtoSPXd8skG8E/q219hzDW
	B7gzn2GnusbLDT83bQq8tJXNtQy2H60yh7+Um40H/VK5I92k9MIu6RyVbRaKuSizAzyHUhb2mK9
	c4dn80MIvig8bCIKOP8CTh8wuzE+QPM2dCq2IL5at+58+YAVkWbI2VhgPHtGhq/zS9XUVhU06X3
	2DZ8LnwR5DdGBoUwiSaqZ4Uyr8LtIV/BUnB//ST1X2qXIVNLwG7jYK8BuEI2JyTzyKRfaOF1OPO
	jz9CF4VY6LftcYn6u3/q86fpEh0Pw0MV5tGfaZFMvkCM87I8zNTGSz+/NVFjn142TgJm684SXOW
	F9Ql7kc/5wQf1SS6PMFfm8tL9AL7xyvwLtExZxwgqs=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr67571855e9.7.1797802909153;
        Sun, 20 Dec 2026 13:41:49 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm13326307f8f.9.2026.12.20.13.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:47 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:45 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLmfxB3vpBwNEU@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <awyHcLHeKAYz-8-0@kernel.org>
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
In-Reply-To: <awyHcLHeKAYz-8-0@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I wonder if we want to link this from /sys/kernel/liveupdate or that would
>be too much?

Pasha would prefer /sys/kernel/liveupdate/ as well, so I'll put it there.

>> +What:		/sys/class/misc/liveupdate/incoming/sessions
>> +What:		/sys/class/misc/liveupdate/incoming/files
>
>For instance, I suspect that 'sessions' and 'files' would grow new attrs,
>so maybe it's worth giving each a directory?

Sure, v3 will give each a directory inside incoming/.

Thanks!

Chris
