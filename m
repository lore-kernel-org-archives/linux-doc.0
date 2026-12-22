Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966136;
	b=PZYFHczdMo+GOcjQl8aZWc3ldRQmMuxkOZpjRh0PWG76Z5bI3wL18Y4tKVULPzSRrlkH
	 PIzSOtl/cW3iJQOtFF/C9KblnQKC3w5avkOxsFTuOEvqeaSludnV92/LetZvD6FpZ+tdt
	 5FfP+9zu93ReZDSc2qgu2ko58qyannEOPXn7i9Kdg4fUVmoogzufkN3IOUMKa+R4bPzk8
	 p3asA8W3KDFgr/vpgr0WPlteHelEBJplE1/itO6Oi0AHLAkVMBb68Zyj2Z/fEl1/ozkWC
	 hCmoO5WkGkSQt2wGqPeQsuNFdVHRDDecsmqTGmiEF7lCpYKjdKzCZZnAzR53A/yiwcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
	b=5dtAWM90TAh2BFi/4L02KWJEZ5Ipisz8NvGOn28gwAKyykJh3StROnR3WQ+VoB6evK/g
	 FrxPN+erJso2TGTofqnK1TJpRlHlXjtQYWU6TygrKdYDYCQRlntAdjsuhWNm19Jr0flf4
	 Xuw1NtMTFHQRI6fkv/Qm3L3HbVl77yF5ECzQZeNJ+ob8W9do5u/bwQh2YhkSve51REkpO
	 eh16wNQhkbpmsO7R4sYbBFEbZlkaX0w2R0VChxVf46HFKWMH99FtU4hN4pNPZOJWzFc4K
	 Rf0EI/VdHkmkvqjjw6DxTWwK0Ez4kZ80w+E33FgseHmKloLpIwkXO1HKGzry3MK12FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rHLupOWs;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE932606A333
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE932606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rHLupOWs
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso591135f8f.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966134; x=1798570934; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=rHLupOWscK3M6NOlfvSmjphA3lXLm3vQKZ4hsYwo3TUfQJvhIG7lRxVUwirizW5qhH
         fquzt+Nt+pCuvdf8mN2ZjL4kZ3DRILczDFy7TeFbAoDxXeI6l4LC4TA/R9646MqeODdq
         c+gqhWJ2TkZg1rIqoW3vSDF6IJYSNoacdz8HA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966134; x=1798570934;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=YZmBQfbFwuIciFC+iE4KN5vYMTuSkQwTtV053J/yqUXzzmhiwFrDKwSB85lNKKM0ZZ
         61+NMNYzbBffKxvjDhT+mTRBrVqbhMwsXAk1cdeNuu0Bmc5vrnYyI8LuthOK6q0ppiVP
         TDiTkx4ECHys26jWf0Suh9TQIYFt1LYbtWa3l/zGKozJOpQ+CyYHrY0qeAOTEGKOoQIn
         qElWqgTFOhVFER50k8LcnqrG49gxRTrE20j65+ysbjWY3xmIUgVLBeVIg2soo8PSQL56
         Y26UV75K69KbFBTEIeh362hbFU3/AnIt1Pt0KKoDQNUk7wPvHGz7zvIN4Y+i0GQ9TPm0
         cjkg==
X-Forwarded-Encrypted: i=1; AL+hErF2IDSn+AQ//HTJK+k1F19U0e2QqqnRc04KOS2yZ7ihVRdoLSRC3j0PtVteRiHiZjSfmU9GFJFgL0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc7GWc/cDrWDkWVS6hBAmn079zMsy1pxl7BD9U2bYzM+rBkTaa
	nxJAD7yc0X9T2SRCf600uO4m+ZPoAgcFH0yEx5UIjRFCpGg6zLUzi5oUIo48/uQXSZQ=
X-Gm-Gg: AZFdTZe2H05PIUxFev/Wra8n8PZwRqZqdAy0liGMSdE0HNM756y8kDzinaDC+Y8/K5r
	ROkunspy63VKX0ebwS4d6y5qlwWn4NMvFgKq8pXLpA2T4fEmNrMpBtKDiWLWdYmyUmqgeFY3wV1
	55iJDhnHaV1G/36koEtme9Kn4slupdzpUPmHumYc+uOr37rcuFgbNtp0hMYWTUy6Wbx2fuDe6n+
	LG/cciheRHvm+KBItW64/Mq0AdCjYH29B0Z9ik8S9S8cHcqPZwcwdZ6m+Jny/D29eBKWQUcCi01
	ZLZ7VOSRBtGq8xQ6VRjXuYE4O2JJmnDiqKIUtiusdhCWJPVPjw9QGvTHhz9CAlHgqLAvUTj2Fyf
	kbIaaDjh580EmewOT90Cck9mIKQ3mK9ANAMlgYxxjl/2lI9sIAxYSytWJaF/rKZWxHkPt7DuPHM
	ighzwNRHIezvML3p4n4J+wmpvJsARO+4AnZRKl6U+0JSHVNt8J0JiV8jegonp0riX9JZehehIbK
	wD5oDTE5XeplDjmPVSBqBFCl59Bc3r4g7df4SPvZPJIqcTiPQG4DWyAqhsgft9TdUCwzqbXpNS9
	3vdnLu69oeKyxlVRsXnaAU5PoZCwFju8TlzWiZEg3GpsZZz/Y0a4Oz1XQerCithwIV+J2fExZ4O
	aQU1UBOOlsnG9JLuH4omv7CX4po88tBgeVDGA24wSNOyPYev/jtkiq7a9NgSvduIjyPWv9Ml/lD
	b3lLwFOn92+D5ETtakdqZur4aR96vHBNGi63ww4/wtJlzuKKEhNTf/ypLsfx/HUYt/cxW1GvPan
	eXxURqRc8bSqA==
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5284094f8f.48.1797966133754;
        Tue, 22 Dec 2026 11:02:13 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm15842459f8f.6.2026.12.22.11.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:12 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:09 +0000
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
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayrJMW5Q2X0xQRRf@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.2804947506470647308.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.2804947506470647308.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I think you want to make this a list to avoid thehtmldocs indentation errors:

Yeah, I'll fix that for v4. Thanks!

>CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's
>keep it this way). So, let's gate this with CONFIG_SYSFS

Will do (and for kho_sysfs.o as well).

>Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
>on transitive includes.

Sounds good.

>Let's call this directly from luo_late_startup() instead of relying on
>the implicit ordering of late_initcalls for these functions. We do not
>know which one is called first.

Makes sense, I'll do that for v4.

Thanks!

Chris
