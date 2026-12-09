Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802104;
	b=beG8yybdqE0brSWZAlbHEb160zIfz+j7sgS7XuTMV0vu8T0RdYtow2dnviDk6mPRp4LT
	 QKBJTCEgNi/2stsSzLD8qO4JxNt4URFU2DmC/k4ILTg6Ik/1SBEyrb4iNZ6mBEng8/iLv
	 xNYVo02WV22192eXbME/cvf4B2HPGnfXzCD0p9GkmmKjsUj0S+SjnxgMlSehHKsTSg5lO
	 gaveBYF6/w9WSbQqbDq3xzS3+9sF4yluos1/Bpx58RUDgoVP9q173zZZsVCraLezfCOiI
	 eRq0+Q6vRJ+FAB4UuLMwpyHib/1G0xu4wHhDdtZpU4lxs8jlM6TFP3rXcALFrYazSFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
	b=vcmCGq8R/Sn/Yc2OSKXr/CBm+24DCwRpHaiwYg3bs2BNs3AJh6qGQuemxLGTLuO7GM1y
	 dQ9wBu5ksqavyVl4/NQH7zIM3mfr9C93pfepTEysCOHynro5jdLOlJl7aW2Go7l0eORpO
	 ywJ86vPYZfw7feVJ/7gPYpYCzCFDF5EYHuiDaPzAdim0N9NYKW5crj/qfLPD5wbEmkjR0
	 laEFDgOW2b3I73vQI1vWlzBApirgw+2mHXYAPKnSSGLaJdTNAfE+vfczMHaBPDnsA9lAx
	 rs9SFa4/KNU+FQnAPAhx9ctbiVg6tI2KxKyyZ6Xxs7Awj2QgB8uOlcK038FVdAsF2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T5QXYQpw;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97F8606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 07:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T5QXYQpw
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d07494b0so17951667b3.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 23:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796802103; x=1797406903; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
        b=T5QXYQpwF8AnvcmNsjILvlMjwjOwJ6Q/YzneoU+PSZrFZG1BW149mHrBj1+xokEQqL
         wnjqYplvj0xzPQLKx7TaVULQAO3Grox3TNNkdeHmu0gTUWU4o/P3zl0vSFynSgUNVX/p
         k9tMhSYtsPNSkReKdU4x45zwtM+CycGk75sZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802103; x=1797406903;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
        b=2Yw0qHPki6vh6g7z/qeIN/6iNOfiky9YPQT/9wA7TUgdAOe7OvghMO6g5cfFQ/o/qq
         mXEP02EE6GgphHHogc0MZ/2LvBnx2TOkxRt5wa24cZzICi2YTIYcm+1GCmh4+J9Ttp/b
         wVbt8ySauSLkNbKSaynDjfpikX4WWlqNb+6WoghLz0AVQJQ8Xw+oBF5pE0jISTPn7o+V
         1qh7dJOCExuqrEIaURBvl3hNev7wOAy/lw9yVUDl4JewQEpKgL9wxIyc9dPGdwwqJWXc
         OlluXn+QNEG+WOzkxGkih1sdc9ShQFC7LjodqCGpNgpsHdk3rcLFZI8teSJ/Dyor1Zdp
         pblw==
X-Forwarded-Encrypted: i=1; AL+hErH/JgoetS5CSmoDyTQDkyOAZt2zosmjxmVz560MV2KkGrAwoVu9MtKMm0gC7+MIagYPv/1gN9uRaBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KIg5hsNcmZoHimaDuBXu64acsgNKQWwB8XWlvCxw8jrAaCntm
	uY347HTm51Qyl17eQWXUDjx0Lkb9VTGlOCMHRgzm7BMUSXpmNndN1D8YQa5fkBYXYLI=
X-Gm-Gg: AZFdTZe13uXvlcLd4qxDTH6BHGV5hJU7gNW0mWkey21qwnEW3QOmrhRWMSaXnEbL8Ab
	B3ic1PwpqASsi0QzJJd/SjQY6llS19MDTG03bNLHK9H7TIiDjHjtynXe0ECD9VAx22VLlMlVZVH
	1+/M0crAtR915uFaSbHRLwsE02nXWXSyNCOp+f0u3LW5NoDNGgvAzH+dx0mf93HOp4dKSxFUBk8
	LqesXXP4/Z8Vd0x9zkoB6m+310PLofJsnqxg/UpsxK0p+sR6Sjqy62QBldfgRMMAcTppBArhcUH
	zq6h93d2agTP12XH89kjx7hgM0hwcc6jzli+y0GBUNnzfgw+EBez4THdMzrFpR6wun/D5AmiH30
	C3QYFErhMREgVZBULoN+ZeOiKem1eFDvubA2A9nKbEXq+1Q27ZBC7aeqMtkSNgT2YJBf3VWxTJ1
	V2muWjT8uBhI+oL90cj8t6fa1siBPMK1dvfGVZUU0ruwA9rCrkrYaIi+z8jIEv9v7D9ZsZB/SgU
	sbqbKzuBr1L47u3J0Ayyc6tQkcNrQQckKFW4I/HNpfuMyuI0i2+d8xeHP9LlkzP6/j6ECIuzhFY
	fLiMrkjpK/IErg43WdvGgGmX7Aw8AMgTWqD+vYrQuOcihNqL/Nbv6U5Law8Ve+SJgK7/bSFvtc6
	1im4IMc2E9mNWy2v9H3HkqaqWq+XNFluAZEDQyPi74TIDbSSx50TwwTSbV3gm+cll7DrceH7825
	MMFe6mlFIFv7sNS1bUxu9N1YADGkDhvNrsZe3i/6JSZIByJqonuilb6rDP0tRHXTt1FnFP/Wl1Y
	7hVKoFk20QvnBAtCrA=
X-Received: by 2002:a05:690c:fca:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b724e0397fmr26221957b3.14.1796802102849;
        Tue, 08 Dec 2026 23:41:42 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ed8b1sm6704347b3.38.2026.12.08.23.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:41:41 -0800 (PST)
Date: Wed, 09 Dec 2026 02:41:37 -0500
From: Chris Down <chris@chrisdown.name>
To: Andrea Righi <arighi@nvidia.com>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, rostedt@goodmis.org, tj@kernel.org,
 konstantin@linuxfoundation.org, ljs@kernel.org,
 laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <axj6dhTYcwJt1NvX@gpd4>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
 <axj6dhTYcwJt1NvX@gpd4>
Message-ID: <axkGMTSEjFALAj1i@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andrea,

Andrea Righi writes:
>> +   If an earlier report or fix exists, stop here and tell the user about it.
>> +   If the archives could not be searched, say so explicitly.
>
>This seems to tell the agent to stop from writing a fix even when the
>earlier report has no pending fix. How about rephrasing it this way?
>
> If an earlier report exists, share it with the user. Check whether a
> pending or merged patch addresses the bug in the affected tree. If so,
> link to the patch, explain what was verified, and skip writing a
> duplicate. Otherwise, write a fix and verify it. If the archives could
> not be searched, say so explicitly.

It temporarily stops it, but that's on purpose, no? Or that is, it stops
and tells the user, so the user is the one who decides whether to go ahead.

My worry with the rewording is that "share it with the user" followed by
"Otherwise, write a fix" reads as that the agent should leave a note in the
output on the way to the next step. But more than likely the user will not
see that in the vast swathes of text flying by.
