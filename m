Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014058;
	b=f0adoeqeGlgJkgjcPUfysgrHAVifxhupLx4LAlv0RIOfeB5T65uVkJmcERfI9+z6257F
	 YQxGeiHBXRDILaZRJUf6I1Zf/Z7WjzpNw0tMOgkiGV1gdE4KokDB5AN+Hh7Bbsh/sAY/u
	 CvgN/7l30cKDU2bMfeY0sbnRfs5+DjfE69f/+HjVdK7DXF4WQzIL2lMXzi2J+8zFIupq2
	 AlZFrDlrYbI0GmQC5zeOYEKKoIeqoxWTtSU7iFXb2QtuKhxgsCDBuWYlqPLnGWmgrxC0T
	 P7eTbNUM0pz3zwSkznhxDAUoyn5M2XpavS6JpmnEHbIo3aDuguMewSqu9J8IzKXFEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
	b=Z9crO/Bc948hcokZg/rxR1ZJDHe+FWm2z3P1oVStH5xU8iS6uDxWDApMmGHre1RAOsrV
	 AIP/cmGNJ1Zsri5uqMNnIg2l3eCAe+yv1F9N1WeR4AQk9kUWH1+uLCdJoLgwr25I/m3Yq
	 39GoDW9boCpZtrWDsBJgUkoyrfXo5Kcda6A1Hv3q1f5NFWyy3yQ+pdwXrPskEbGyX/htl
	 lwyWQ10MOLt4/1WG3ofH2Qlx8/V61tFE8w6R8bvzJtxAIcE6Aeyy8yzeHCrnQGf8NqsWz
	 vRtx+S08ZJeD/y6xu8PQiUmyKUyZgisHNdOTrzPmxty5fF9p6TXRZ5l5Z9xyIkN0bwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="v/6VOyJn";
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC735606A336
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC735606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v/6VOyJn
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so9503557b3.2
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014057; x=1797618857; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=v/6VOyJnPMKf1RjjYEzptzf5OKGL0RD1yeIrqRjKlXKrLSH0a8cCKMAgYWTBnfVWTl
         MH1KxBN0eDLwvHkJImQcG0eLP/jLdUpJJoxR18OKLdU2FRXtNf80MhdfHeBr93XWuOyy
         OocDCRzU+IDvDMErE/6rEJin5yZtEpITKNTMI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014057; x=1797618857;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=FyCFPENTfQOjQzjktGCVkKKhg6oqmY+1DwoURKOmq36lla5imSyIYPL0femOXA4i67
         NgmDOpXSdBWggh62HKIThUjLENzxu6z1cRQAYXqUY25+pFM1uOAP5yxnUulboXze3+iP
         tSRmcCdBkt89PVqXMO8ukUEFo+A7uWT6HCxoFTCjgrzfn1yNXXxHHeu9BGYG/kfvfpuU
         stzzHVueAgR84V3bcTiD0574gpopq9UUPur4W6/nZ0aiBokdQ7LHW61QzIWR8glOlktF
         rV7tjIwt0IdAo9aLwOwtLthhMz3G5enjTwidXy1pZvsJL92B3NGMaVFLekYKy4iLqFhA
         w+Cw==
X-Forwarded-Encrypted: i=1; AL+hErGBBGyDLIK/x5Mh13AzouuHnat4Wh5oM09Oys5kwS+/Yz6PTvwHI+xpIaVyrCf14obLP+AtPJLRY7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+LhcyRWSxaQToPYsTsPJSG/fvYSgwKNV6Dokvem6Axn/UToum
	iT0L6cgiMUUlCT6Vk7e2Fd307Fmix+nvnRWJ9ayupbuZo/rLMbFNC+UuVIDaLqxGmSg=
X-Gm-Gg: AZFdTZfx8a3fcelHTbL0utjiO+NhGgOYvjum2hVNWR9a2CRl4gYLilDyRy5uCvUPDpK
	8wUXrIi71jjbxZmDN6jFqo0HEYzE25TC4MSNAd2xi5sUojsZYZvVgbkqtHqCUWMbNdlb4BA8sO1
	jFvY14Qf5xnEn6hje1dY++jYVrTn68b0EWKRXMPyxzqFHB4R0qg1g7pa7YYvZ60CbIRGAvD/NSr
	ZCesUKyp4kHUj+ncyOSaDLg/aq84BoyaFhdmylaU4oThOQ92GmbhJnr2TP1WGZBq100bvVLWW57
	tazBkTCqTDiHlgE167o9v0DY8Mp40ejcJYHdTVRvwQhpaG1acy5K0pK8J1RAwsR0kGhtTwAZXuv
	SKFTAeLXXz0NJPy99VEAyRprmT0UftYs6YqPP0/5JNUe6fqGsoC0DfJI1EzTWPQSHhbM0cnvg4C
	kFp9CE0VN5/3jfgO2xzS4MZ9AyIG8hOHMIhNK5OF+lczCK/bGy0WIkE2EVHe+2mCLdIhgLp09sv
	SccxyU+TJe4TQUCL9+Q0TyD9Zfn48u9D3YjGPMBRCYZvepe9PBrngwDifUyJH+EfHIAYaUOlmwh
	mp9O7jCgGxBUKMnBkMRWr2e/wx1LzavYYgzCgh4/SeH0TYflS3XplXyNs8VGPvMqTnDF6pcoHD5
	ImCsKzZmkZ6cIJrweF1nWwYzF/7A9qd1zgjLTKbV/nFkcZi/CJgRpx/lzaI6xZV2WK1qGQ+jZqu
	5jQjbJf8ItjU4f/LI+DZkHt4FWUtuC0KeonjK2Q6Xd6bzvDbao+JaOrMoBYwFatWilsTOBD7d+c
	XwmBXRZeKr2BBKpvCc=
X-Received: by 2002:a05:690c:ec7:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b75ea9953emr21353627b3.28.1797014056744;
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb959a9sm13793167b3.20.2026.12.11.10.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:14 -0500
Message-ID: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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

Document the N flag in /proc/consoles, and while there, fix the example
output and the description of p, as John asked.

v2:

- Take the example from a boot without an early console, so ttyS0 keeps
  its p flag (John, Petr)
- Add a patch rewording the description of p (John, Randy)

v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name

Chris Down (2):
  docs: filesystems: proc: Document the nbcon flag in /proc/consoles
  docs: filesystems: proc: Clarify the p flag in /proc/consoles

 Documentation/filesystems/proc.rst | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

