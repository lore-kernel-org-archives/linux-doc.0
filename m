Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654443;
	b=T+kQunkH68d3qmWL4yEkSlJu0Ho7Ioo3KKePuEEpoeikHIHtFENjSoRre/FY/m6gh5h1
	 JMiFhZSuUOd76z9e/D8+nTPNGkjvuq3tnFeEE0/OiPQgpI91OJX7cyqnbVg04Qdd5Nofu
	 xdtJm48ZjozYaKSSQ+GH/T2NtiY+6YA4A2xmA/IFsM55XJtqAL05SjjlKuXVslNyfnod0
	 7VDxjq2zazsq3uhB13yZVK7pSNml7u7CU1UFbFIvq1Oe+72UQ3TDWBExVLVsUyb2/2+tA
	 COfqUZocMcqh0b1InDXSY83VTrP4tvxt7OhAgqsP2s8BNvoq6Rr7/xvA/nJAiklgQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
	b=W7Y/SoqagVA1BQzrOfuBjvnild5FTYMP3WW5vAlGlFWwEHosi51bXHAJFArTAs4ZUPlC
	 CopPjrnfMhnqQvh+oIwRRbZGkGwQ1UAAjaZBW/0w1HHH75oBotbU9Ewt7/Q3XLWXM3Y5p
	 8YmtkB/gCK4BUBsjA4vmOYd054gEBbB24JzVGE+PtXu+1ICi5d1JTC08/4NyNbwOLzyRo
	 cLxY8xkhyC4gGQ+6ILx2IMeMrmrtdGUr8BWeZMTszXQxH4B4cSnejDWvIMXlZWjiOclGT
	 XwmP10u4eQdLcokhDzLFVPK9Tuzhyuzm3lnbWJ92LmSznaD+BzNQ9GzHkIiXlUGg/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+esxEV7;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162F9606A31F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 14:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+esxEV7
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3634580a12.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 06:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654442; x=1797259242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=g+esxEV7sRslI95qi5riE++0rg7EvZV/Fn63ell3h60b1hpep1CrEi7YJ7JXBYYl/T
         yadqKTM7CafNAyxOm3qPe6AKmP2RqHWuXQz9CICn8O0+fjTemtF6PK9OY/UVoEfmNFpw
         6LvRtMOj5Iz5ivhK2dkXX7g1aZMV5tm2P037qpGCTYtmbPM8OfudOiBweRhK86lFvOoH
         VR4DUYsWMARgIfvt+/PUMYIWhICIW5D6hNSdMIvJGYpTzmPKCVkLsflOrEWX4ennVK2X
         HKnsaDz3etdIGU1PkA8SOjozd1PoJKVaVDnll4cQARxQ1X4iRX75VzCFJEy3upzQz/NS
         qsiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654442; x=1797259242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=ESuA3T7HawmIh4fGv9bD/wmo0YCwwgDrgcRs1LdPWldu5uvAfQ/QxD8GUNf5sqbF+l
         NHcFgCHTfRuKXLaqgksjT8hcHfg9ARPACkGZckYCr+w3dC5cvIGD21oNceeRKqIjEzQh
         p+m4DY3fu/z3QmXUIVB5U5y65Y5miDtzI7qgEsgKlo9ejGtEFgRXyx5G6DARsFN0fG7a
         +EW3YaAVamaLoGD8AdeEiAYVIknmQ/7ZLcNcX/Kwb5Z9qgyo8LOdoTDgrxa0D9XE4qRK
         HwWOc9hTgWDnJEnXNzhftaZVCScTqKl7kDaCcs04RstwDNfVoMWJgRJ6duZ1gJ/fWXnT
         fKXg==
X-Forwarded-Encrypted: i=1; AL+hErFpaHbxGVvNTs9z4JRPYgnAxJNHZS42AF/6UUSomPARsGbpbivBrtC/A6OAbUK4juLs9y1TXJoCglQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J4cP9VZVqyfG/1Cx29UGcZ7MBzU77kU6Slkf3UEGImdEnOghU
	XuEXXgJfniXHlHi6EazstN4lGBu0f76Y8YwsKQIBuKaW7hYAYPHDFmjsDM11Bl8bbDz94gjHHuR
	cMAjXjjW6KOobn67E4ohKpSIwTw==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9684:b0:417:df56:5b7c with SMTP id adf61e73a8af0-417df565c68mr3864505637.16.1796654442213;
 Mon, 07 Dec 2026 06:40:42 -0800 (PST)
Date: Mon,  7 Dec 2026 14:40:35 +0000
In-Reply-To: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-2-suseendranb@google.com> <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144037.2079479-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
 honor memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

Thanks for testing this, catching Mike's 4 GiB fix in mm-new, and
carrying the pared-down flags fix in your series [1].

I'll drop this from v1 of the extmem series.

[1] https://lore.kernel.org/all/d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name/

Thanks,
Suseendran
