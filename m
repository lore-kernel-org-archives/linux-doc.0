Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153979;
	b=Kr5ITipeJrgg5O0LWWyBI3ZZ2748OCqo+Wdu8Fumvs5twAK2jx8/N2xr4NLefmjhS234
	 9xJMhpLh85H1cNoGNTw3IXBSK9e3UgzEVk070lelo3x/PtjXjxkOqKQDdCzkNBU/p9VSa
	 74AUsAyFHtAc875B8wJ2312lZI1SgX8cx3EbTS4nGqwmRkmxz0AF0c3ouO9/GNYL25rqp
	 huHISrcFbCHWoiiB8P0yI+Q9Jmv32xH5EEUGGAuUb0jziUHSiHOh5Gy0GUMx56j/jMLjQ
	 NcDq/DEBp8synaAACnJ6khy5XAL0NcnIR724LfusKWQ+FfDuX0DsjeIk06b5rjAepRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iYmlOJPS7Sc4Cj6uCV4W77WEzYYgBN6lsTS77quPJuU=;
	b=Eu0MjIbI7fTNj7FfPKzmtnONOOzYWLe3T2Mqo0KbPfbuLVYRBE/+9Qvak7xQwr1jK//a
	 S0j/4tcLNTO52QJBGZe28nNYwFUXOK61305DrJDt7uTd99629flms6hb8W6I3E775FeXG
	 e1DYirayCpjQsH9g6MfqHrTagvANECp+d9OR1CPZqjMOaKxBDg0ArTRIun4uiFoTuIdVr
	 gy8OZPwdyyCXIoF6vKf7y/DSvO0XksYLKMKjrT5Yjb6YrT6y9rMfObz270fgMHzKRUp9n
	 vgqV3VDPbQ0kl/9uW+2yhPIpRd2eGNznw3ndEpE0gHJS1e9rc4WJZ9utjgREz5axl1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIgYeTM+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1336B606A69D
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 19:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1336B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIgYeTM+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so13928035e9.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 11:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153977; x=1796758777; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iYmlOJPS7Sc4Cj6uCV4W77WEzYYgBN6lsTS77quPJuU=;
        b=KIgYeTM+cTd30YuQBQIbO0TThRtOhgHfdN1emMrQafcNKa0oWWyMO5Lyzjc0meXzBc
         a/arsC96nsTb69YHJ/dDoJiLNvq10nPGw7sjyePzoQyJp+pMPtKIN11UbJJtErgt1LqY
         N1nEbg3zDmsB58z2eN2f4Ncah1fwI/cSqg2bDnzFkzu3S0JwCFbYqRjx2lu/ni2As8SN
         O6ZSvnCRTbx7I1ZquM2/Kdcn4QdTga+PC2WUkNcuKqdjvgud4TLDJMehISteP+Xkqd4k
         q0chnBAWiuEi6V9yuSOex9mn2MXSYDF9vbgSQiwSbTKZ5CseB7KJc2m2CY83YouY6fVQ
         rGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153977; x=1796758777;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iYmlOJPS7Sc4Cj6uCV4W77WEzYYgBN6lsTS77quPJuU=;
        b=rOvp92ihOrmrz62H4sH1ENiSV6FM7veDg+W9Il9vNTK/BVuhjDGTnbrYZZDTT9ilwR
         UbWz31QrpGrYWfeq7i5xorck8RgnKbJ0DTeWvndIFNDzBf+jIEDY36q/ArkiRSvU5Z+F
         yMFUnC38pUuQvvlHlxOoHPosRv02PoviSWQkLADQpfMlb1jp2WbMMSThbcFoLyYl2OYp
         o/rM8qfonVIDO0VQBbmgUvgG58yQzcDq1KOsVGppmG22gi0N6/OQiDnFblvfNWvIY54g
         COPp5fDg8r5ZUi+CtZ9A5cdNn1Rg13f1WsSLopDQQBx1MYyLAq2E1TxIC1OMOHHJxuEW
         GScA==
X-Forwarded-Encrypted: i=1; AL+hErGyYwdieo76iacHoD0hUzN0KkVdtXWSVh9i84MsOyC3PhRziZgWiPkR+MnoZgrkqi0FQEoPkulNCps=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fYEsmnesuU0KGpr854TSOnEZzMX6EUTp7TYXuCdKFu2BnPkVn
	6J7JTEq+iZ+m4DwsU/O+YKxUcO3s9AP+U9SF6UXP0quUre6AibbIrlgo
X-Gm-Gg: AZFdTZe7zVANlslCwhRzuQRnYdvDvIFbWWH9vi+oYPjLKLaOTvolT12LvkhnzK4jiaZ
	EqX0H0FFuDbB+7LrKiQ1KtewgOIvnxPw0zt9FV/n6udqM3sGPdnAPzgu/3gq+bR7W8yPwiPg/qc
	yjPy2J/u9eczhdoHcTHPWVkmEVayCQ31tmG+F+It8nh3m1+eJaFew+ycKZC1+/JjJQnjIGFh8hG
	Yo8KB1kS3usP8Hv8G4Q26tfLm+32VPkTKXKHa7j2ftj0gbngOUCFqfp5UNFkzO+FO0O+5ycV4vx
	OTnOMOZc1g9NbgZHWRssqmm3Lia56DQkE6SXD0TAP1Ljv1/3ZKNtz983cuaOR1v+fGx9CQQJ33g
	YZpBZQIRFFO/H3wvzZFyNETb2KLhPNEnUiKB8UtKWSI9wTl+tjmRXNucfc0E+K+1I4bqXoNJOyX
	FDU0OaSYFq0mHx73P9CVtE2pZBUKRztGYp07KokLNd53ifBPK66CyYq4z65nIgQkJZVlcvep1gR
	QpSIdvXsnx+zhnzzFn056541QomBsJ8nqjMe0yJi8i9h1wFneCGKRGwJ5GvlBoNvfEAysf24gmr
	7tDH1bkQ0r9scIfBozgOPcV568Q4QWYuLDaBeuI0r5sdW7xmXZhnXw4=
X-Received: by 2002:a05:6000:2c05:b0:48c:698b:502c with SMTP id ffacd0b85a97d-4abaaf365d2mr70307597f8f.1.1796153977303;
        Tue, 01 Dec 2026 11:39:37 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm72932421f8f.44.2026.12.01.11.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:39:36 -0800 (PST)
Date: Tue, 1 Dec 2026 22:39:33 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: corbet@lwn.net, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/docs: Rewrite sched-eevdf.rst
Message-ID: <aw8gKE2wbs2GD1cu@scheduler.schedules>
References: <20261114183618.56111-1-kayracizmeci@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261114183618.56111-1-kayracizmeci@gmail.com>

Gentle ping. Peter / Corbet or anyone that is willing to answer.
Ugh, even pinging makes me feel bad. If I did something wrong on the
patch please let me know :-).

Thanks,

Kayra
