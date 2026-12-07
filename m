Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612963;
	b=wRAUg9yzfJtrmSgZymR8eJ852K/Gum7fAllBPl1iRPkh4KDrIyfLe4HIkoAaUQSCVi8W
	 LWDbLDKPg0kmWNcl8sMYmv0Kkee2AlO5VTKao/Mij1QWC9cA84lws/P0LivbsRP6B0Rwv
	 8Enbjd+9bX3qWzGtofH/TLdXhBfBm/38DJ7JWlh8hkVVJZCSNUKZBzUdPHIm4Zz8/UjHz
	 4WOb3uDwiWGjOxQl+LzpWUxvCAek/t5Atye28LalgoC/d25Q51/XOkTo+hW0SSRSkuQFu
	 LPC62RE4KJjoPortTcHXE/CwkKZCHDKxiaknQi/Ae6FdJHxgusFb8VsNem70se8t7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
	b=JQfY6SsUmP6MlePNn5AjFC7rVQActqYTYLU62OJUfh+AtWG6Qadc7VmoFLAEo+K+luuw
	 uYbtfHrihrPSVbYjPAuVWKOvv4D/TRhcqY0pW/zwE0GRMSPszJJsgyZ7lstQep/3hMV6N
	 khNL9EjErWF5FtAF4D0Hntg6XfhEK1N350HJr9CmWZciZJYzIsPYPVtkOHMaOBJ4JK6dJ
	 4n2afJ+xbbb4y2evfdH8G2WNMFebpuBMTtYPBRIeH42b6YocypBPdFPaE7TcUviEhQ4kF
	 ARbL2eyTHa9DZKGLHAlJ/5UlGUX7Wvs2oKeu3k4Ufof+IOpDsO8xWG34qgwfQqDbA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbvxA2r7;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E02E606A326
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 03:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E02E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbvxA2r7
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67990a45e02so2644327d50.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 19:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612962; x=1797217762; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=TbvxA2r7JQNV5HrwZeR8/Wh+1bG9WwKkYKdvDkHcKSlGg2JrLJJv6Xn+5ECde8ifzG
         burOWxN8viB014A1Slk2C1VAupOJr1wprVxvyddsg6Sp3VNUAVlYqKQUZTEmWQLaU4QC
         Fnos5y674Gl1gXNK/ZfHlToGBQZhcvudRf2uY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612962; x=1797217762;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=mTXrMonRtoApe5uX39fpFrSvsJcTefznxhhGoRHUqFxt2I9wpAUdr+YOzxWv4jbEZO
         12IbA7sTUYttWJ8TX7jq0H+ik6YmdRR7bsl6MgIU7QXz6/xMCKf4FBIyWOJxksP3I3x5
         r6RiwkeQCcufBh+WWMOfj63Pt3UHDw3dS2Z9lQ77QCIylj4atcTgcBgdnY74sKeuuj+x
         To4fwBhykMIkwOOC59G8dIaWV327b2lvs0SiRGi3p8h/W6ftaTHWYll6E9mgqXHSeUO4
         c5KKOUTtwo68CxM9XUtTZx0o63k8O0hwpXpJ9SiDpVdloX4DQtszgVqDbiuoflNXbVdR
         mLRg==
X-Forwarded-Encrypted: i=1; AL+hErEk56dWFIpWyp3ah/fh89RM7uxerPk0WPmcD7nnRq+o1JB7Q+HpH2PBZsLfpTW70/9p5NResWkUi+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn4zo9Yj6VyZIRHYS82Rq4D10Ezz069r3Q4KuV7EAOZ7GqOGW5
	Wb/+V+W5Q6Xiu0vA/JhSgf2xX7obxHelT+/l7nlmDfwoVipnZym9TuRjD3eiXE1KryI=
X-Gm-Gg: AZFdTZcX8SmMD9aHIe8z+1p8kW3MaETSoO3e3/Kdr69FFRUUSdJ1uw6JOoFWaaFgEnl
	4etkiKa3xhDV/jLhxb077FFtaMpKii8pbCFUCEAQVMaD+xzt2iTGTG6t5+leUM0AInoKYWlEVKA
	lsGJRC8VeJxAMkT2wqQXXvwdOHWL+WMPrZ6O9rxCCiPld5KGAfA5jf5fKwoiGraMdMkt1Zi9IHH
	P7one8ovTTi1uVvr8iRxUt0HQtRtvpGVUooGAHfErC9c4bf2DeYWEV/SIe2XEF9FXKpDkc7iDLZ
	CotzVp3hDRm47ZtkiANNMNsN1XQO62BHM3F6XNbWftAKOhsYdoK5TI4euGpV1rX+yy8jx1GdVvt
	oB7Eamern37CKLFP0XI9KAoNO4bQ2cmNAmFIf7XUUZSwEEDORZqqZVMsu+yiPuUPnRyvwyc+Dw1
	eqz5TXXlZIKCp4SFedhk2uSWRErVtAcidWuCRpJicF+B7LQ7VslJX3g1/I5viUCfrBMlK/D0yB+
	yq/BT5UATCQfzhCWSFcmaJ0tpLEB2P9cC/D1lktG4sUtesle5CIHzeqxiLtQ5KuFhgIIGy8zmq8
	yl+Qqb9/gdNoxIF3xV/oyYJ2Kh02tdUySvYLwm6/6U+Ly8DNTvs3+j7grxbLj7nIpt5C0oRMnyD
	Rhim+Cz5yVuAgNnzQDi1nsPz7mh3QVRAbfWuLfoMeOXtHIMwZOs9XQ+WPK+emdcw302o3fmpxWV
	v8+oc8IoMApFhNcqH44KPnqAdLFztWKr3zuAcAaeQB9gFMr8SWw6lt1J6+qDyJATsYeRxLg61fH
	jbe8N/08aHMA5vuwEffbpw=
X-Received: by 2002:a05:690e:1181:b0:679:9e0b:dc48 with SMTP id 956f58d0204a3-67f72486d6cmr4965256d50.102.1796612962231;
        Sun, 06 Dec 2026 19:09:22 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm3973072d50.5.2026.12.06.19.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:21 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:19 -0800
Message-ID: <093ab99af0cd962d11d55a003de935ebfefccc36.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/6] mm/slab: Enable SLAB_FREELIST_RANDOM by default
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

SLAB_FREELIST_RANDOM randomises the order in which the objects in a new
slab are handed out. Like SLAB_FREELIST_HARDENED, most distros already
enable it, and its cost is only paid when a new slab is set up.

With it on, the same system level benchmarks didn't change measurably.
Allocating from new slabs does get slower, by up to about 30% per object
in a microbenchmark which does little else.

So let's enable it by default too. SHUFFLE_PAGE_ALLOCATOR defaults to
SLAB_FREELIST_RANDOM && ACPI_NUMA, so it's now built in by default on
those systems, but page shuffling itself stays off unless it's enabled
with page_alloc.shuffle.

As with SLAB_FREELIST_HARDENED, keep it off by default for configs which
set SLUB_TINY.

Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index c4e62ed40b13..dee16cb0e238 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -201,6 +201,7 @@ config SLAB_MERGE_DEFAULT
 
 config SLAB_FREELIST_RANDOM
 	bool "Randomize slab freelist"
+	default y if !SLUB_TINY
 	help
 	  Randomizes the freelist order used on creating new pages. This
 	  security feature reduces the predictability of the kernel slab
-- 
2.56.1

