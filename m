Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262057;
	b=49EHKScFG1Lc5pK8t1lwP9rGDhQAnBfP9cMzw95WXb5+Ugrm4Kl5nUKyVAH9z2y6tzwS
	 JSqe1dcjhiHlbLoZc+saCF1Fmo745FE81nZyNJeWdbabzshLuxLLfMHQHKYvt7loEvEiC
	 UsYcq3FZcwBwI44RV8tT9PEFj0oaDicP6tNOm4bnuoEPzDikypMfwgN4nOCmeQUCh69dp
	 f3ha4wUnzTEZKYTJC7qYGz6n8o6dNdWW3K+8N+TpFefwOIOGJy5LXrvk9ItQ0XBf0Z5s0
	 qthIYwxEct8ZgzeUmwv+QvS/KbGZtbrfESEvsOTihfN5cxbyl3d86e5b+6VhbjAj+Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
	b=ICCHqdhDJGD8Sogp82+sTbUcdEDNFgw28kqvjHZ30VUdE7Q2gz7wX+L8bXqjv/PT0iY6
	 CFdHtFtwpFPC727ei9rV8YY/1hYhrRxnOz/AfS/hWLqtqD0MV6HPDIj7m1/7arCbkUmHG
	 vMuK6Ko0WdDa/lIKGhwDYTjNEEHGmN9pYX4bE9EAGhkRPrmFgSE19XGjCeyYPoTKgYEb0
	 08bB6z7qk+yBj9ruwi15rnTy9ZBGYl7/5rH7vOaxGIgZq7hDx7hx6xFpJKIM/Vrp4RXWl
	 3uaSe5IjbsCNGADENqkVfDRRV/5JlqoI212/t8/Zg0bFMgRpOlRn/g+ARNA1bwSFTiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F73606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 01:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-194d0c31715so3184c88.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 17:40:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796262056; cv=none;
        d=google.com; s=arc-20260327;
        b=SCpTE1SBwzejUIHx9dudN1MA2SzpfB3Ya1Ms4ZmJrr5CMH7MveEY4EUoGCwCSk649F
         Zis+PiOui67hIxyn5LTg+yfRy2GRn0Gq3/ZLWLUoqomErB5w+oGOW5dZ2Ew/KlQjbcdf
         ZyaqULSQ4wbIuBw/XxJNlNN8r1l3SmdjQJvgXLVQ/0rwyCbvhUKkOMyBSRE2pX4cWGmJ
         BBQX+keTvun7kqGDQTfip+6P+H0rw8sdSxlb5Kt1CWVPSPZudPD1RiK9Poq1gBYwBPHh
         q7AB9gP/tofQN8PF82ayuXK5YZiqQMyf9bBSPUtSdTrgrn328xp9uYYazOKmikF5Ld0q
         Enjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        fh=PNlmZ5eUNqA7RKHsbxXrek2rX9ZG6v5MQiiFlzmbh6Y=;
        b=paAUkgIvLd7lC3Tl/QrKTu8nyN4Tsb+GftGm0pvM8AnjPEQs5NPq/9RyfxONtLBjBE
         Ler34ScWunxxV73Q1i2IQk79eiu/f1OwjoIfw1JOx02fKqEbsoR9uo6519ecaCGgsmyQ
         5DvCBmKSF0pr7ZRoZoTaW0hnm7RQ8BHxHVfhSDmrB1PRAf6ipjGhkBaVTJQ3UxrBMu+q
         Sbz9uKHLYwMCSoGVVUMsrtxyrAvU5JRrn9fdOMoQ2459gW0fDNcAWDrj/R946n/RaeoZ
         wVY0SZyvcs1hr5y+LE3KdH4mAC/F4UvLAJyA/fGaxzzyjazIhaD0BL3gKIn26JX6hieX
         kJOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796262056; x=1796866856; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=REwJdNLpUSSYf5m0HtJFySqmVj7rd/xqgP8lXEFCOCBK17xwx2YVelWSWOd1YV38Th
         yRK7Gnv5h6h+39Y0kG1kMU8VtFB33WZuGLHrJPA0WTVCjemMpUl5jMSkUyjMl0vXw4et
         9lOSry0kv6Nbvgd1DL//ixtaMSxa/3cY9KTaQCUUo765W7NhJw/LxP+pzhY38sLjlEzV
         Z6OyVsocwWbOG4thH2NYxWtev56yVkrBDuP0hcztX/4sdNOETYPBFTi9YXmH2+6P1d0r
         MEFwewzzfla3n5A+8cKqS7uq4aJJ9W+HBQ74t2jRoHYt18068kuGul/WkIeXAMr0xqFf
         LsJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262056; x=1796866856;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=oXztu/IM5dPeeDZrWSbqRoFeBhwcisEqDAOW+GXBz6floysRSS6at39h6ZHUsv9+RA
         2I9mO1CQxU9i+n54/WGaXjXP1lkgTvJtiUJPOeTeI2STwn8bfV4DTsZ0aUWB3OTR3N1n
         Rd71Gi9INom53eTvgCZsk+n5qPImHYO5rtkdwixz6fuMtC3g2r4CPosuGqYNUShLzQFD
         0R8ki+ZGmZR/uhK97OL4hOoKtEwMdv6a1U5IfLD1hiiAG9CGImNC99Lu3Mnt8Hgl7byK
         oAAnLvB12i05vejyAZIg7bO5LdRuLDPn0k/WKRdXw0olOYKjMTvX2lkWqnMoFAnWVUsG
         YyEQ==
X-Forwarded-Encrypted: i=1; AL+hErG6qEQYhJbFBgVX6nQSwjEN/0zrWgyZtYQMbjnYkLo0hwiW5XGlTGqSpqPGP8Ux435Z+k4Fj4RjWWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ex3p7qRfJng1ZCOFps+8pSplXKqJz3X8U2mgKuZRssnXxJDX0
	1Qh4fw/vddqC0augpXlmCYJQMHrjNVBnYQj+M/JON8gaJbrb4Kjg1ahcrw+f2ckjumhvuW3+dWm
	0LCWUO1HTrZaA8KKba3JinpCV9Aoy+7oYANNxmlk=
X-Gm-Gg: AZFdTZft7cFGScABvRHuZHJiRTlTRLH4hk2A2rlD8kO8di8BClPqsUbIny5ZiMSpH4B
	aWMqfE9ocBcTMNHNx4WYm2cn5tfFqAloX48V+mCJXKONFbhjdajVMsV6CZyo97HgcsjQl4zfxAF
	qMz5n3ccyDV3f0J4Xvegtk258BtHWHpNqXDCgfJ7qiFQkaQYhBWNGA1oUHJqt4/wOStcCINHSxS
	eMDU2QWB1JFtum55f/MLYu1Y7g57zIg/mycTa5vtlyVMndX0z5iQaY4J+PSOK8bnpHTu7+mDyEq
	/wWXOlUJiT2KyB74Y+XzRhKjgWyyASlvm5H7FgO+3qC8pQBuYyctVy1i4jh9vMXlovmXmrsj6zJ
	7P4eixbqJbAsUraOam/09WRCqtC0GePpA5PEp+piN6MiskUEIbbf2OZs5vr6yRcIwA24VcDKg0g
	qIAFkEX5YTVUMIHncfNoPZjj+XUkf8+FYuHVIASm3JFmeBwmrOyrg=
X-Received: by 2002:a05:7023:e42:20b0:143:89a6:9e9d with SMTP id
 a92af1059eb24-1b5cfbc264dmr134016c88.5.1796262055052; Wed, 02 Dec 2026
 17:40:55 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124020814.1679635-1-jrhilke@google.com> <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
In-Reply-To: <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
From: Josh Hilke <jrhilke@google.com>
Date: Wed, 2 Dec 2026 17:40:40 -0800
X-Gm-Features: Aa3M54oTrvZut7IPEXBA1NrqykNMkLT3H0-8aqEFPtBvBLpMKSjsccZCNFO5mwc
Message-ID: <CAAdrzjuhXwrs0NTFexN9KvicKKLtHuvK=+rpFYbLtGT6y-8Fiw@mail.gmail.com>
Subject: Re: [PATCH] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>, Josh Hilke <jrhilke@google.com>, 
	Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 25, 2026 at 4:12 PM David Matlack <dmatlack@google.com> wrote:
>
> memcpy_start() is supposed to kick off @count memcpy operations, i.e.
> @count DMA reads of @src and @count DMA writes to @dst. This only reads
> @src once. Please do @count writes from @src as well. e.g. keep the
> first write and the wait for it, and then queue the other @count - 1
> writes along with the @count reads. Once the first write completes, the
> blocks already hold @src, and the other writes store the same data, so
> the reads see @src no matter what order the controller runs them in.
>
> Note that max_memcpy_count will need to account for the extra commands
> (2 * @count - 1 in flight instead of @count).
>
> One possible concern with this is SSD wear. memcpy_storm would write
> around max_memcpy_count * max_memcpy_size (several GiB) per run on a real
> SSD, for each IOMMU mode. That's probably fine on datacenter drives, but
> I'm curious what you think.

I'll update the driver to do @count writes in v2.

SSD wear will only be an issue someone's running vfio_pci_driver_test
in a continuous integration loop. It shouldn't be a problem for
occasional manual runs.

- Josh Hilke
