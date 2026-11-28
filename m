Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890471;
	b=dsI2IAVmux7IYRVV4Cu7sdp38gwXOETVcEK5EomA18cQGS7fIS3IQe9TEnnCYY8Wwxh1
	 hej0Br6L5FkxUBCFFG4rxPXVZnS39AnSsbfTGnRr/tUuLwGKhbFqOHcPUy/A+jJIBNmRP
	 8u7iWQjFWpUW4lKyd7dfwj44ewou61Vl21IZgHn2mjsaDJoUc0lLXp6A6l8w6QKGLye46
	 0cOYA95XUe5JqK4U9xUAeRwLdmafsdSv7lxs+58K8T6CsJQz8epjceigoFkwP238D5lz1
	 bUvMqpjdURHHgPRey/MXBlRa/grM/6/WusV87EEFtFZL0P3qCvfooM4XSlmka7PVe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
	b=ZjXEths8hLlyHoGd4Xsog9EmKkB4bnVnN2Fx1RloVbFnu7/OqHsImf/sCZS4FmOhxjHi
	 uXaECO9ksSJoc4f/lTLiNx4jpGqC8CK4cdEllGpRvcGvTsQxXutVX9n7B3Kw9uqtkT+8I
	 pxx2KSMmRfANjsAvABpf83LueMv0jr4kKHsnQRGbRcE7djHrNYr6P/gIGL7By8J9D3W37
	 GiJ8Qv4yj4pDFLSqMl2DJvrECTYc+7ZmM7qQPgGGd84Jmp1TmiajumDN3D+qaSwqSVXv0
	 qZ0k4bKnwPBQahtInu+bX+ad/teY7N9EjSP4BmPLiS+bxgh/4S75JWTMYcXtHTpeWnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQVbPRDs;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE7B606A337
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE7B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQVbPRDs
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4c685c751so79893717b3.1
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890470; x=1796495270; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=RQVbPRDsBt0MSWCiSmKeBaFExm1TPL1sC/9S6zPlFS/KqacMPzrZNim/E+PyvO76KE
         J3xmiR5DCOf5hfA799R2rg9So/b/GIS1Gtpw6Pe+IWI/1MiGuCtatpCD4SLSS4k7dp/r
         tUQLXMBwTKhYyfMupnqcB3KXm8kozmVeRUb8Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890470; x=1796495270;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=SyO55uIIdrIAa1f4q0aU1y0pV9tabMhoX6sANsm/L5otUmHy3nbl+9k0JukFNViOSq
         QXBvDQbZGPDpoduW2F3ipI2S47l722ouvyPOHEtzqkKHg3rzdKok/WMj7c+9TyR3oTL5
         N4jfA8ezsMyP1WSIPON8Isn7XnEscjr5TEcaLWLA7CvtxBddujnBmPcDiprAXnsv51jO
         mFUGAJPgPjVEm5NBlLQAYFE2BVw3KAw3eVmmR1mwhEZrgTi39dfs5f2CaZKj6UjRLEWy
         HzT1TtPrmNzlI0t4ogvq5/GsZMrZb2Ev3o6KT8r1S8FzFixv001cK0vL/z2Jt+r1AWsi
         9D0g==
X-Forwarded-Encrypted: i=1; AL+hErG43Pr9TR2BYlt3voJDSl/N09rSq13XEkw7jWQODL/xyNpVa4MF5/JcoH90eXIoYVRcRD0izU/loQM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qJQGoi6UqMyY1KzlyM59gEhhptL0aWL5yZp+0+3Zrquho6+j9
	n7Kg1GvaoD/93IZjes7yLUquGh+SpDrs0+YwWT44bz62pHpYOYBHrYNHYbl19SIY5WE=
X-Gm-Gg: AZFdTZcA9N2HN/imKyPdSYkHwEjqaStsWe/mlPYd9zPAtS1k5M899uiicLJ1y8nlMek
	/sZ7VnhSnHAVWhvc5PkZ0WiWD3dLJ3+EgK2Gr3wWyqBTyTWC7xceVGRs19LuD/dPIhKUAhq4gAz
	zsdPUOWYAfwNGTzFCTRwUzIcGw9vSqviHqcGUd1NGgpPYd8ci2FOWph81MA+Msp9hqxyct/VyV7
	K3SZPvUSP+SvqRtNWP9q+yN8tMyO/74GXscYCnKC8Rn/qd9DlmOYjCmG76pUr/rIJnzcf1yyho6
	OWqmHDevQqARmSfxZRvjtuCajY5/eT6KQ3zr+6TNpSlyxevuzn9jtLQ2pqOSZHjKYbsRBoE0NkB
	yZXyQjT8p8KYeOD4mlav32AgFfFSNk4jvqMWqu9FGnAUNkggQIrUv1nfcYbeGnEZvSrjVOPyw+k
	VWVKAgUxSpIYOwGZKgjEhLayHdQA/61eoRO7EwKfOPK5AzxJ8av58LacXjRjGn8L3HkHXxKssAX
	fOxtdcAwpZ32EQBEXOwL8GXkLUtXNbrNpGeUexOH+wVdVcFRBVNIFOON1uaer4NiKb5Lb968rFq
	WmGL/kKBz2cGhlFNjXnXph+M7NsOj0hsL7/QzMWorjZh7Iqc1N0gV32iJ85emIRB/OEuISF6kcc
	mCO9RFkDu9ZCzLComKaxT33b+fxH5jLynBv4nM7gabtyCXqMYxC6gaUKhpqO1KasWxKxxsdXNdm
	KcArCjnkvXCyxbYjZL/IrBjcbIPzR4G73UqGpiqKOcBPZweqB1nArH9Hur6xyJl9fD43KEmtI+k
	08OYxaEQmxPlYwNw08wM0E=
X-Received: by 2002:a05:690c:b99:b0:8b4:e258:454 with SMTP id 00721157ae682-8b520436ec5mr91808717b3.38.1795890470399;
        Sat, 28 Nov 2026 10:27:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d628sm106305077b3.8.2026.11.28.10.27.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:48 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:47 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Breno Leitao <leitao@debian.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/9] kho: Reclaim the metadata page left reserved after
	kexec
In-Reply-To: <DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
References: <cover.1794383544.git.chris@chrisdown.name>
	<63ca64c004b296a998a3e531f8c0c4964916b70c.1794383544.git.chris@chrisdown.name>
	<DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
Message-ID: <awsdI3VTudcIbihH@chrisdown.name>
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

Hi Pasha,

Pasha Tatashin writes:
>This re-ordering can be removed, now that we applied:
>https://lore.kernel.org/all/179508700586.361583.12491114908870226409.b4-ty@b4/

Oh thanks! That's great, I've removed the re-ordering then.

Best,

Chris
