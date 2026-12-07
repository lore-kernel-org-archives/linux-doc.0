Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612962;
	b=2FTNu+dMCb/ONK+LqEUpxU2AQgzqPmxfTykZuxCljCK3tDdviDHugLmg5PD8+XYsTI0N
	 XlxzZ6ak2S9yM5oh1H2BwO6H4NwENPfOUvxiDBlV0QY+AVHk8sP3hzVc10ExZJVerjZJe
	 XHrxWkm5ySMIjdCbgK2aPXvwGSy0YK/hi24HUaI4al0No6aCrNPG5aJTQ8xIFI0o/UbPO
	 ECsZcesrXF5lj4yZAVN1CQwgUBSeTzCSwe4Nujt8WJKAA014B+Zm2Iv/vI9ZDY2qag7/k
	 c83s7vxw0GnvJX6b2phn7Sitb+FM+IpV+7K9C+5Xe+cxiJiovWlU2Cw+P/SsQN/6VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
	b=nVfkLoAiyIK2SMkcWOFc8nBim8nNsFZf2t0ffaNhiy2ZsJURz1ijVjiyQNTkHdf7y3+/
	 QDAz3DyTqoSZ/4YPK5cYybt8b4U+ds2g7T2U/DclZYzO1twnbXiyumOKiWb/BUzmcR/Bx
	 6DM6xdFXvxJ2jdoe/U0dio62XSuZLXDwVMHsWc43H8DUelxEJXnaYhoDr4yEHWWRHVGDD
	 NOOVO5G0TitEX0XdLSdbB4W4YdW7upwWzMAJOWLxo1gGPw3kjQzKD0fzvviC+3QjnoFBE
	 xK1YAPM6yWltrVMbroMdygLNY70thqlTskCinIzCl8Wc0I4XvP6f7/PR+QvnE6T/qvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBt3CW3N;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFDE606A332
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 03:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBFDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBt3CW3N
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so1618307b3.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 19:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612961; x=1797217761; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=UBt3CW3NYFiNDUPughBkeLiuphNKTlKSeYdVkQKmIGbL/V3eqyM+6F79feJ8BnKPJa
         QLgqzYXYOAdrUDJSUCef6XPswbQI05PwjwqbAuZkPCSwxG8/3Cpekj0j2alip8yApqWU
         f8fvS0wQ74RCHnD4EhEw0vHrwkT/d5vyRgegk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612961; x=1797217761;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=PALL10D/8myRLHp4dYww2qnBI214IXnpZ7A/xjCBsgDV/xZLNnclvK7VJR8SLCTnh1
         Uw8Y6pMMFtOr2rtUVgw8WmwCPths3l5Z1Z6Q8kMjM0e40FzA7BruygVccOnfJRhaVONB
         NnwE9/1rdlyyQccHXQTNlllCl5Jdta8fEKJMiSFWKIixrfRR8Ma85SF1ak1k5SJp/J2Z
         JNf2KJHBbsImG+Fxpn7yjwJ3Mj1OZbyn5m2mpyvmUp0rbxYKbBb3rs+bn5qJa82lp9zX
         lSRfg+po4C/O8+AXeGpGES2I57+85j1fDbx/2qzXQWvZXsBpB9o7EwP8OyXOUTnHb9ea
         cjUQ==
X-Forwarded-Encrypted: i=1; AL+hErEeI7fDHbBDwXoA2Yy5j60kZMW7AWeCAFCjqPu+XnJGBjUNVUeA0ioldqURJfp7+OrNbgWPab5DN6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoYduxLOSKRGpi4EJVNPmmGuh4Lbq76jcfew5q5st9xO5wKBjQ
	XBn3kbJUF7z7vbKtHgvUYx8J6XerlK4zHPxFWnT6cWKMTeMf2dj2MP9R3Whb0gMB4cA=
X-Gm-Gg: AZFdTZe876B1o3EMXnH1PCBcCgohK8AmEhY6J5rPKn5T80KkDji0aLuWlvx1t3j3XtY
	GXSQVnWNZqYTQSCKyIwERS5G3N+NrJ3O+ffJ2/lcGeRfck5nmHa19yvYzTv79/LHqrrcFnFiYiK
	0/JLLIcGoRTGTcJ/8nMq/QwaX53g7xrlwPbrsAsZBrdjMC4uQA2Omqs86Nufle22wpAyjlZ5j2I
	rfe+R284OuDf96NWbi65J4fGnLVM+zWkm5hvUVogRz9gHRSlA1vDqu/rXIplLMSaElLUVWVoIXw
	hELWa6MxV8uQzGcl8KGMV8HRaGAHd8/M4CjHzNN44mo/4J/3Mp2ECy02IsNYE/48jiuR/sfDA0E
	32l2r1mvYmW+TPARzTVzCiipm7JGlxSnO2VEX2dcgxLoSF+iCqPLKj+luUrt1Fn6fIagT4vNLeR
	LkUvlJPNQykNOavd6my76086fz5Wgyu0Z0wOTiWWjy2qGgzldS4wlDddbbYOnjhs09b1IT4fzpf
	7+iJsq6asd56uUuQ8otjYmyDmLH3rC+vOZIWFAHZAYQD8ijvnHVn5FZpD8gMZOP+bIuITRcnL9l
	pczZNmBHoj3UBFGN0zo3joesbk0/7UoG1SZp/wAtJbWEPg5as/fP7kr2tNMz6JiOQT9cSbRWYHo
	ZDm6fOk8Yye8KaP5FdpFshrgZWbmjyEmMCywBRfOKkKLFUygH6a+OkNMCZVLlKRkmX6RBo1WPAk
	FxBJXczt5H/Ae41/XS46ITOv9fF7qULg5+tFycbNZJUGWxbeEJTNXFiJ7Ol24aLXBOOF4hlLvGr
	12+NNfj9n28z495nkX/u4w=
X-Received: by 2002:a05:690c:442:b0:8b4:f1a7:4190 with SMTP id 00721157ae682-8b660dd2e3amr33272647b3.104.1796612960970;
        Sun, 06 Dec 2026 19:09:20 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm40568167b3.8.2026.12.06.19.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:19 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:16 -0800
Message-ID: <c44f2a374ab682b8f4488b3c0a33c383f783f344.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/6] mm/slab: Enable SLAB_FREELIST_HARDENED by default
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

SLAB_FREELIST_HARDENED obfuscates the free pointers stored in free
objects, and catches naive double frees and frees to the wrong cache.
Most distros already enable it, and with sheaves its cost is small,
since the per-cpu fast paths don't touch freelists. Measurements also
show this quite clearly [1][2].

So let's just enable it by default. SLAB_BUCKETS defaults to
SLAB_FREELIST_HARDENED, so it's now enabled by default too.

SLUB_TINY doesn't rule SLAB_FREELIST_HARDENED out any more, but configs
which set SLUB_TINY are still aimed at the smallest systems, so keep it
off by default for those.

Link: https://lore.kernel.org/all/auITixAJMfLtfa7i@chrisdown.name/ [1]
Link: https://lore.kernel.org/all/179312451613.474906.1475329637924619088@kernel.org/ [2]
Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ec91a4cc6c83..c4e62ed40b13 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -208,6 +208,7 @@ config SLAB_FREELIST_RANDOM
 
 config SLAB_FREELIST_HARDENED
 	bool "Harden slab freelist metadata"
+	default y if !SLUB_TINY
 	help
 	  Many kernel heap attacks try to target slab cache metadata and
 	  other infrastructure. This options makes minor performance
-- 
2.56.1

