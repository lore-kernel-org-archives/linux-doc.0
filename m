Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966142;
	b=FyJbkTietuSJYd1uiv6A/514YrDoc73mU0lTWJe1sPtp2GSmcr8uUBGn7zXEQJ+0mVip
	 Iba7jTq+EIwcEOOrvyVE1ckIZppcYuwSrR6aSnlD8ruVjvxLWkptYA5zGYeD7zofGRiKY
	 vCbI+hbcopD5jObUwF3qm9AHbltokKTonrgd311PBOjxhb8mavO+KUtiFIAz9ug43ERwQ
	 RmnbF/P5OsOKD07BBVuTyrXb9FP/b4KE41zZCQV9vpMgAPmRmCa4bsv0kSORkEjQ/9+l5
	 SxOl4blLLyR5+Ot3mBvDewRppRoFw2QZ2R5tbGmUgtLtKa1Cq4+UJe5cs02db2sZ8Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
	b=fIYqnRxJMMVLQ0dh7KCCaL+r7U4Pisfr/V+ffKBKEP5tGMTqOoGAj4+oFrbMGxVI4iMT
	 cV0CLBdWYzPJV/P2Ym/HTxy1GYuvKHqnQqMnJFm0vonbz9LmI/9OAL/wU8xBtSCpboQWJ
	 47hJ/VOgroC3r51tN95MWkx2HgXBX0a8BoNJtikL/OOQyI+7H5KQXOF9/PqwWXo7bG7be
	 E8WMJ+XfqKVaODJmY7MDX0i3rJanBW4jbltvSWhU03MdqxccQ7DKPol8WWQpVCVj5WXSQ
	 BEdgrTG05r7awWBc8RJFE4flBvun0HWuDPwe12WPBJvnh5F86MeJ9mYcVkw2pZ070LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IVJY9Flo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F05606A689
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F05606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IVJY9Flo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so8013715e9.3
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966140; x=1798570940; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=IVJY9FlopDQcQIN4uesFkqDsHRSCPXXXZMGrx19T5ifsRMqMoyF5oyJKeT5MUG62SP
         8suIqpkh9k6xPE6Khy8OMaUq6uGTfFGnU04z1nUFQ0iZ9MyEy7CBgmPZryM9/Ernhto2
         8SukInaw1bsBJyGeI1J2q7x82RZ12TywqPyTA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966140; x=1798570940;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=AVrAeMmjIASc5AW0O9RS+W6qZAMqtEJ628FDPI7qzJYLN/h5P6tTCCSvys7ch9YGRU
         XG+jKLavR75KGecN+XPm1yVkMeVu1h/qk3tUWht9hQazObssEYSc9Dv0poyO33LrCjFu
         8QI9RY+r+UIrVx3Kn1JAyBYv9q6FEud847gkgsKUOBdimSlU9qR0rC44Wk/sC8Med4jK
         wgWd2n9PIbUUaKYhJ1ssR328eG+Qy6FXCyOrP0QpY/sA9jObO9NV8WwPLZSS+Rm2fxmU
         dWaBzQgoNJ5lb6YeHxWFMOHVZdGS0LoC7wOVjLAKTNw9XE8E5vXf3EJSYFmT6GCyATo2
         UeEA==
X-Forwarded-Encrypted: i=1; AL+hErHwBTW99qJj1bIkw3Dto3H5arNQkKxcJGhG9ds3sAsEZAO7afKNrIOaA5L7klVmZCOG8wBq1ineiRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtrd8Puzote1paqlmWwujW4Jx0RGUcxvlSiIy93Xp2xhpkR0Oc
	oGYxDPlHHOgHV+NUR2gmGC5ztx98qlQgIlbk4gEOD3Snqxq0veDYS5KzFbs31v1xMzY=
X-Gm-Gg: AZFdTZccMu/zaga9nFadbDNe747PBkG8hFM/6dZqu1hPFZeRj/zv7NwAs8wg//up1nv
	m2T4hVMOb78uL9doYfD0O0GbP488F6pwmPYgRCapR8XptWLKiuPMt1IkUyZeV/6l3BUj7+fyK0O
	UD2m26022rx1b2xTSZQ5nbGlQhw/ZDL+w/tsQl9dwf3nZKe+O/7U8t17YHI+bKpr7C7FH8qOF/R
	9Yu6mYGKP5emV+zQSxMwbbOTL16zUbYefO56FHoVc4xqF+arN1KFQKxnKtzeoDsC/Gr/ssTOgxk
	J2+xJr5MjDUn/1QhSCp3QjGIq/O7uA3vksE52YlInM2bHpiXwqS96AADxaCg4JtwMeK9R7UiZgV
	3MckGckGaCVteS8a+5x9IHMtAogU7pM2VUttEDlMXyRSO+nTdCH+1kDb9xhQ0wDFQVoCHIFzvI/
	cT4eHKF0KNfdeWls68yCoO5x00bKMgFsIGL0Zb7R5lmzWc2GQ6kBvbosOwunj+Pa2mJhDr8Z1rI
	cVTkXU5QidWW8zWJ8o/2AGMKlURUAYb6JPwhpStaouoE0sZyjxXP2kVS9BwRKd75uL8lni5SQ2V
	twYteANS7WM/hno+OsHrdwXTaJTwR1xPt8piUUV6Mp5B7wj5a96MifONpNpe1AfGavOoXqa4qkm
	opMMyuSyWAeGvLMO9cUwC+y399xTajV6zMuSf2ZA8Nj4PJvRp+PxuDLxMwl9UXw6QK5+n+5cuyl
	o+wpYk8T9cqBsUFEssgNSDPtxt9KWuNjhNRlyo3BwLe+5kIiyKPjVgS4Sjw8JbLw42hBqbXq8pD
	jLIc469dSld
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58192185e9.13.1797966140419;
        Tue, 22 Dec 2026 11:02:20 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21550164f8f.38.2026.12.22.11.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:17 +0000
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
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <ayrJOT_-Dg1dhoeH@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.13591868302091065676.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.13591868302091065676.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Sounds like we are spilling some implementation details, perhaps:

Thanks! That certainly reads better.

>We also have: early_init_dt_check_kho() and add_kho() that can fail and
>leave state as "none", we should add a helper to set failed states there
>as well.

Good catch, I missed those. I'll add a helper for them in v4.

>I would call from kho_init().

Sounds good, I guess then it will nevertheless have to go before the
kho_enable check, since kho/incoming/ should still report the handover when
this kernel has KHO disabled, but that should work fine.

Thanks!

Chris
