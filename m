Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865341;
	b=09FkwU+7VcTjpntBltoiAMTiFDF9XXoWbJ9HmQXclqog8BYctheUrIyVxHaUTd837ZK4
	 HnkMi5w+z9SPnpS91CMBiyAUuvARmCklGVN6Zb1q2rHSjx6KTU95WKt1S+QF83JAwM4e+
	 mXXkm02Lyga0UH05deVJx9HNAZUcIxGZKId8onM72Rj7tavr+B+qXc0Zth9Ry+tOjBiTg
	 jUno+PY3PmZPFXFsA4zPdT0GV9eavx5ruV1/qhXvMwHXY4Qye94GTY2YCH6eZpAmtJMFj
	 x/nIRLBPbVyaa4WpTCCIgNpy1/2vO/4FgKsO2Ul3MxgU+O/tYP3AZRiMlTvcnA4lXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
	b=WEIct4Fu3gCFfBDDUwe1GyjgrL3z2gSx2B9M7OEnK1pDu4ejE9zWADX0X4YRU6LvTVyX
	 MZDlIJCQq+ZR/wYanOtSCJpiWvdPUzpGLai71ifC3JDqSn8KhcLatAY22DHfCGr592meW
	 Z7Cwk3zWOkPqw3CDepUSVL2QG8a+P7LlZ8IvbKksHah04f1ORsvKIcJB8I/s7dgF0DVLd
	 0qDPKDIlQZJ/0Zb3iNvUS1jvADsLTycOfJKFFg00VCxZGFZpVixwP7M6uXtenaoHuIRX2
	 TCEE8w4VbJNguPI/TdsjEsI+mYC1w5Uro4tf1rgZBVB57yvP8uX+f6f8XTGtmOyuBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UhlXG4ep;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89375606A333
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89375606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UhlXG4ep
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so419930f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865340; x=1798470140; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=UhlXG4epN8L3w9rPMQzd60YUlzJvQhMKiav/LOAef3EjoArpkx/XwXVOj25jS/Pkgh
         OOeuK1rIektE/xeGFs77LaxUmHLIngUOy2FhtYkdQFSvv17g2pMZGQZKk3Uiheo2A47L
         RMo6l9r5HBtWgtorh1l2X0567m71evXjXX3jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865340; x=1798470140;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=Z74wCZPYVW6wIKR9xuiCo63wAlLBWWnUVI8J3sLEfv9M0E6J0AEDapsTLxid55GWM7
         siQQumWqSHUT9hR3a7PynzvJXTjB0ORjzi2XJaNySQhXslIG4neXYiOrL3tM0zmRR0I3
         JkHgXD5e9otsLwGmlF3HMrGJpKFUCh3ExUVIf6i0dw33/B441AirVv06gtjqcdHub87r
         TcCqp7fxwQbV0wgaxn9YGF//Gw8+PXBLV7FIdMJ4s4iGkSn/hxG3dILJkz1HJ/QZufd6
         3Lbsdh1Fmr/QBhPreqWoVmNA0sWd9R73DEBuh9IGG1g3qMOMr6XbNRvhIrBBPGvEkwo4
         LIAw==
X-Forwarded-Encrypted: i=1; AL+hErGXnTxSSSfGWgpoFWXjKOx9eDU/X/m+4uEM8oyyitQMtxalI4iwWz13QRzQtmH0bYiCAll11o0e7mQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkWQrSXu0/iqAtvTJ9uj/0L7ZrNnT0/WNY4nVxMx9RnNdA4oU0
	SEaLlc4xSs+F8WpbPj0pHTEyRm9tim/y+AC+dYrKxVwboVNj3Dt+wyXo0HCAtxwzTLc=
X-Gm-Gg: AZFdTZczZMgp/oD3vJ6jG7nGNJ0GNvLiVO42KkaXLssyVUk1KrB5XO5yN3vES5CEn1F
	g7CLFVle2MsLXjkEvjft5TybJf0ogWB3/PxtreJnEA6IPRxxXqkx1/09WGNPXiRIVyeI6Nybh1J
	4vc2gNbOBVrfqZ3XFflziQFDwyqr/KYDHGZ/qYXZ8b/i8c4oZ0U1tArHfdQH69o7WSozlwhR9Tq
	uu3+DO7ky4sr0IEcCwFBHB/Lfej+oAAD2A9K4O9eI4Qo1ptKzgD8o7DmroMuAcN1saJ3BidY6t4
	KrblF8VCLhhTGosokVuBtrjPdCeZFNm3p63KpVIDHsLeoorGu1k7eOyT1TwjfUgXcKiIMa/TfAn
	vT94mfwsMBESv/hqSuIE4OgDSy9qxCL9w0EXxQX33Syh1O1ngdVgSVPMfjOoI0mTx9137xdjizR
	7ma+O9v/8lot0CKAWpIg0rFc30SlczhLa+c+RK6FXWUex6czi/pOu7kH63e//+w9cB4yWrDbuBB
	QL9WBEw9BH+G+2tx2c2FKgzxQmrGdVQuAAqet7qOzyM3neV2LOGGustMe1PHaTrjZWkMy9MUSU8
	cnhA0H+3KBMCxkn2VCZwN/8VyCrZfImUSZry9FNjZ24vlHYsSRsv4oV9FN4+zm54Bv7DmUydW/O
	Zy2s3LFRHjICT9hLytPOQQ+4F/xrjtZscYQfp8LciEuwIrrGS85lbmO5Yzizc5xNVGyXYoZhY8S
	C6xZNEI9mTLY5GdKQ+tYn2yfxppvqdd5EAl6WOY8nULlvdHyqrHweYSsgEJ4n/cyoIpoZE++VKa
	YnglEH69w==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr5609080f8f.11.1797865339869;
        Mon, 21 Dec 2026 07:02:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm17848209f8f.11.2026.12.21.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:18 -0800 (PST)
Date: Mon, 21 Dec 2026 15:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, oe-kbuild-all@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayk_dwokAfDX6Mvf@chrisdown.name>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <20261221121842.6RpCe6Ib-lkp@intel.com>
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
In-Reply-To: <20261221121842.6RpCe6Ib-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

kernel test robot writes:
>   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]

Whoops, the list in sysfs-kernel-kho from patch 5 also has the same
problem, so I'll fix both in v4.
