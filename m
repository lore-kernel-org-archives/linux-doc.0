Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870216;
	b=qHpZ7GbjAf2zqriyBhPvvWyJYfGUCPM3JVWPTtME6OtbxSiwk+1zCIUdowVn9nTOZOnq
	 d9gcI36aRZSUudhErvPvBkA04vvqAONIlJX3LrfbfltKxsElm2PHoilk3qH5iEe7nXklD
	 8nP68X+6GUFDhvCvyYEtm4wJXX1K5TWO5mdn2yXinmyHFILb+rUbBMYihxYDuh572emT7
	 iqiwFVJn8SdBpzxZvZPSDUFmNyyz+ku5KD708oB6Lao//rO3hLHA7HH4jJvzAZ2QmKslA
	 JKs1MJwC1vY7K8dGy8MIqjXKzZX6lvIYRieHr/CmfSugJn6gHeoTjY6VUmhBD4Ec2SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
	b=jxYWbpvlgg/Mrk4iDWJyQQMDa3vGCV7/f1ff7V40lCWxn/q7NZPotXxpOki06+fLhcE3
	 0yGpi4LCcAdDZhyyZe5FGzbrpkl4paNcuADw2kZSs2WRQL5nvP3lQ/lBoXlbffRmotVTD
	 Lao4ub5N0K44LmXisGlIVvFYTAfyYyVx1zPdBh+ptJz40AT6C5QzaIGZVUQEZRFgE7vy5
	 Itpckl5UxF/pxAE6KQxkRV7BLO1gKK/wQjpKNPT7vdaNF65AWP1osUVHnR30QndzOP1K7
	 eC/zqFPWZTi7wjow4c4ic+JRkpGCMrhS2ZBflUXzNCBdPspqgQDzHhpnoJLxi3s5laQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCApAAI0;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EAD606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78EAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCApAAI0
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso15686237b3.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 18:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796870215; x=1797475015; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=WCApAAI0tM1k6r88J5YDo7QvpguJyp2Eirls9qi9h4+NA1zOIHL65COwvVU9NIibNL
         Ufb7okqeCWK3m79I904CtvDSc7LN5nB8m6jB+b0sR1qjIheCipOXgH7dvMq6xbznXpU4
         VHbpXYAMqbjLx0btO61c68IsZ0HDwyqlqlJLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870215; x=1797475015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=hhbEMbGvmrXiz0JAZeVzjRNtN8pVsDwJIUcrzjxYgwAg+9pRQzu2h3N/jhKssV7nJQ
         jtoIlZEBr1gHjrv/apj9s+iIAADH70XIqZI0kKJPLACrFOnphZBcQ3xzjC5ldBZZSlDo
         NVSxhYQqDNMUwCEFfk8OGwYCx87O5YCbwxTiGcBOr9t5jKGe5e1w9NF+WCOK9iO2xXTs
         JCpmSclJUQFMprRHbRANUoUC3Npht1K8NVesb4yP8MIXKy0zW4LvQWlNxbvSFiG8CE89
         R0oPUyL3Q1t2icQf+m+4sv7pi8TAMyK7727l3qLI4FI1lSEwIsKCBZSfPVfM4MVuIAbn
         W4Yg==
X-Forwarded-Encrypted: i=1; AL+hErHFec4lsP1xCzyIy9+grmc5s9TDH4mif4srUr7RxZW1WlLshXEPej/WGbI8PMjXF7EB3HYuuyl5Aoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uRV0pFNrxkzCgj95TXF5dzOCeLNSWWB8rYcV8aydhP7u79ejO
	/0LC5DJ8EYz1pA8dC6jOZ23eYWBVOj0GhKhfT2JfS8wjm95X4C9NClnAVuhOO0sKgi0=
X-Gm-Gg: AZFdTZdYdvRKGQVO60ZXzBCmYV9A1ewMQasL7l3OBG2S35gpjXlem04rNfwTg1qPq9U
	hVjMsVq3opfH2vhcKG5Hj2t4u+GV3A4tk8SGTCgu64FNxga6YxFYWp2bQQ+IKGDnAW1u1SbE1U3
	lmIgUCv7SQe8yD2KJpSC4bspz2wD9VoX7lQA/0u/Hb094PE9PgMKQwE2qKUMEypuqBBm1xMlxI+
	mqFODzxbWbvTMcRniXUR43KhXJ6rYF14ILTlECfoxXVMC//lgTmRK23eGsZCvvqPK3xeL5Tu2Jv
	FS/WKodrqinaJYpJscvA+2EJZuq7xpXt25NrDg0GI4cvs4RXXnDvU9RwxDVYtAPZzlH6Oh0qNhS
	3O2UZOaEkloTTZh3y0ub1jQnABxHpD7kKByo9cHAVbDHEyaqGwmNIaQsmVoJy0Ls9FHotJ9YdlQ
	yb88Ov0VYAJo0UxM/dVHPoHZmKvnbzPGC+CybNJotClH2Y7BjsedyA6yrFqtNXSBuveKS6gOg0k
	U2ZkB71ptAIzIBKHUskV5hNeuag0bqC+OXYWibitSwYNiJnb325sf5oL9Ur99zyUt50vmZVUPdu
	FEWOnAwHUvqjH8o9ch9oRCdxInzjGC7hXwNmkf5oEEZqodPPtHnsl7Il38LtxIaoNx5ur1peu0Q
	eiOv4NK7Vq+lgKzkmF4ipVzblpT5Fqh7LZ1wZ1r1P72Xa02nZ6F/I4y4G8EdnmtPnqwa3tnCuuL
	DY27Mp7LhBYydhvzLDd2g4gRur0DH1DBI1XD1q9HMNBNXr1oCWvxitUBzpJurDFHSP7NUg1XsFy
	dunDaB/1TIrdlpMEPA=
X-Received: by 2002:a05:690c:92:b0:8b4:f787:a127 with SMTP id 00721157ae682-8b735bacbecmr22805297b3.69.1796870215534;
        Wed, 09 Dec 2026 18:36:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm18644637b3.37.2026.12.09.18.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:36:54 -0800 (PST)
Date: Wed, 09 Dec 2026 21:36:52 -0500
From: Chris Down <chris@chrisdown.name>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
Message-ID: <axoQRC56lORtFIO3@chrisdown.name>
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

Hi Avi,

This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
Could you rebase for v3?

Avi Kivity writes:
>+	for (i = 0; i < cnt; i++) {
>+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
>+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
>+
>+		release_cma_pageblocks(start, end);
>+	}

13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
to totalcma_pages, so this needs to take it back out.

>+	if (is_kho_boot()) {
>+		err = -EOPNOTSUPP;
>+		goto out_unlock;
>+	}

While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
any kexec reboot, this always fails.

d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
already fixes the zone->cma_pages part. It looks like skipping the chunks
that intersect a CMA area would cover the rest, no?

Thanks,

Chris
