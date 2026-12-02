Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217874;
	b=iw3cmJzK7XDXLRXDvuJtvw+fSy35RnKbdyiiVBjD+0VggwM+DDK0HOYf7C6KDW0C/LKD
	 uq1r24H2ss4LhKwf0oEh6dEeNTWB20Xc+P5b47+8/IDC8rdlLP0SshNxw/V1CKDBMFE9r
	 CneT6fWTouAo8cY2XNaEk96kjoarM0IthM+XqZOSBwZEnHdnfWjWsRhf0kdr76MpcH0Kc
	 9h78tYF2Fa1DduBJluSReVb5U05wTPx0EEM27NqG/57yYs4W9u28BIdbQn/jasem2cevd
	 Tb9t4tN050IR2NbD/s3R/+B4NMO9+H2l5+rlSedOt424fTzmcVVjh34ubIQLWJLRaFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217874;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
	b=ggEA/1ub4eEOvvecAHU7jkaB30DnAa14+dEt5DFMT+QeAseH1qNsXCQ0k7ekTQXLOR+g
	 sbBm4m5SfIaD6lshYTM3D46IbUK4jpEqPKd67f7pkayJmCT/bxnEg1hQlGxMIcpArppeE
	 /S8qbFBe1QOunWVgpP8BnoHQhGdqGmLRLY8N1ce8LLY34yFolIrjdKQtZNWpZ0M8A+nRU
	 TE0h31lYVEEgqL3B77jURvhhhBUqXK7lszPd0fvkKemoHZ9wWE2fLSOwGNY7GrCLg207f
	 0oCGz4LvapZ/CdaBooqJLh5v94d/qFIEMb1UAOLFnGcw+ZiZY6uU0Ilfe18DMo0bzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H3Hzesvs;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A0XT8wu5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEDA606A323
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 13:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AEDA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H3Hzesvs;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A0XT8wu5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796217874;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
	b=H3HzesvsvAloBSaI8AnmSBhi0ob3OPfkMikrlZn8OPuY0ffqkSEFcH/iWMAD8w84iQf29b
	SDhDPOPyh/MIfj6Zl29GLOA8MhEkHcKd8stE4ydmNv2wbT/eJiNj2SdAMhDTiyarNGjVtg
	OvxEkgZHA7qnEOXPR1Lhy9hiXj1wr6Q=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-393-INzqaImXMB6v_kyTfSQDRw-1; Wed, 2 Dec 2026 13:24:31 +0000
X-MC-Unique: INzqaImXMB6v_kyTfSQDRw-1
X-Mimecast-MFC-AGG-ID: INzqaImXMB6v_kyTfSQDRw_1796217870
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c504b52eed3so1230236566b.1
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 05:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796217870; x=1796822670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
        b=A0XT8wu522ZArPbqmeVpB0M/2rUWS0IpzZP61b2SjSlIDthWXzRIMfA2euWizXpMXA
         nifEu0tKlYSL346j7vxiF8kgD7VMzeH1c5SEyYIZKzkfmD35RP+IAzt1BMG9dcE7RDwZ
         N+Jrr3lReESbB5o6CDjBaiZO0kb9ecp1msc/0GqBOUDGGTOi5r63lOGwdCxjM6ciMvvk
         x+Eo0W6pUuENLlYqsAh70sZmET98+pKPS93ZIHPBxy0JE78pt5Nni+5fN7VCXk5mKEcF
         rU8lOqSp324bf5Zp+8ymEhwhIVY5JBAHo1nRFVY6ofnU1Il4OOeTELUE7Pb2ZaRkCePz
         nlWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217870; x=1796822670;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/KtQurOrJzA/fa/nc09U85Lq+0dATh40cKDIJZ04fs=;
        b=uzRZF5HOh7v+Uxy5PKZCVy2cZk++8LWlGvAjKA0pitRO4e2OVVPUH0aWDKvOVJosA1
         TIKvLKfZ/1mjgo7goVPrxEPEVfzguGzABoFauQM7hXn30/yw/mGik1eSxPzRBOSyE/lo
         N9L72CDCrVGp8yVSrwq4La2yGJuxUz9JViGKh7CwV3UCAxK4OF+ZmcsCxxuQzg3YQg/h
         NSepd1BBsw4vOJUPft6w+tYPV3HqvhlX0qvzFJxVyA1tozEnwMx4OFK8o8DpdX8vgl4g
         bRbK23giKQ5CtGImBLIkABL2sJ5Hk84MJUihnm1qaF2e5GbZI+FYYRotp0Q2XPfQ/JV+
         4uFQ==
X-Forwarded-Encrypted: i=1; AL+hErGvzVISlRy5MWJ25yhpkhDfVU+bfGkwasCrk0/jYiM2dL+y1xz2fcHuXjHFCr02QOwRC1CLGO30Ovc=@vger.kernel.org
X-Gm-Message-State: APuU4Z91Qn3Z78eSWpQe2aBv577qy3nC2KreCxbam2r+bO9nwO5zRxrS
	hTyoHYjXaH0+eEiCpAwKXox2MLFtXotzR8FXaYw2xB94Tk/XZ88WkkFRGFE5WP1sx0Av2MsvqUh
	G8QggbejDiDGRs17dPebLNyyP8XJLP1HanxSP7D30OOy/H+JZmVaESWvZD3ur5g==
X-Gm-Gg: AZFdTZedTw9lnQaAtJQmIllDJKK221jo6a2WJ2C5+iKrsLLBSFDJw3th42UTCpQhtDD
	PiuqoBsbjqNqOrgheH7nm3/fqcugTeROMam44jze2AaLJRCsdOB1wR8HGIHq44bIDqHMS80DewQ
	S3nZdZ93ZReEPSIr9bUGZ4MU0C/oAa6vycSkQ8fHzF/0DZi1LD16q7JPQT25zQ/BBXLogRvnqg6
	woKvyGR+idF2QTBMGxn0sySqesKKSt5suHEplECTyz9fgVbmKmqtDffXZ9vN82kVic/JIm3bVhz
	H7o5fX1HyLN/tvHVT9dkhWlyHXiwWwmnQpMOaQvGppEYAGOM5vCNHZvbXwSqCaqWoz5H9u3xQyn
	8AofCAqWtROT5KVnE1bLJkqIr6bTNu9X1wim7wLFIdRD4yhqMRcoQ59E4knE7sSI4hxuqW98lP1
	HMqqF5TkpEpsIsHIJm7e/WqKesl3iKo4p8usDQMd0NneK+RTwto81o5Ibi1n90OJAlJisXEMICh
	s6WCwtt9Dz7ER0G3IL5kFeNGi4P5mUqpJkrmJywUO9SphvSbMFx
X-Received: by 2002:a05:6402:1c08:b0:6ba:bdfe:e47a with SMTP id 4fb4d7f45d1cf-6babdfee5c5mr18549315a12.41.1796217870079;
        Wed, 02 Dec 2026 05:24:30 -0800 (PST)
X-Received: by 2002:a05:6402:1c08:b0:6ba:bdfe:e47a with SMTP id 4fb4d7f45d1cf-6babdfee5c5mr18549303a12.41.1796217869669;
        Wed, 02 Dec 2026 05:24:29 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc6192392fsm721589a12.15.2026.12.02.05.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:24:29 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] ceph: add compression_hint mount option
Date: Wed,  2 Dec 2026 13:24:27 +0000
Message-Id: <20261202132427.599967-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1796092809.6B0E3386.002.4jdlVG5Ycqz5sWq@fangwg01>
References: <1796092809.6B0E3386.002.4jdlVG5Ycqz5sWq@fangwg01>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Daolong,

With a compression hint, ceph_osdc_new_request() allocates two ops for a
direct write but initializes only WRITE before allocating the messages. If
a message allocation fails, cleanup releases both slots before the hint
slot is initialized. A slot reused from a sparse read can still contain
its already-freed extent pointer, so this can double-free it. Please make
all op slots safe to release before a constructor failure, for both hint
positions.

The initial (1, -1ULL) truncate pair also puts the hint before WRITE. In
the experimental Crimson/BlueStore implementation at Ceph commit
6d531bf08b7c, a first direct write to a new file can then abort the OSD:
the hint creates the object, and WRITE queues a truncate to -1ULL, which
BlueStore rejects. The classic OSD normalizes this sentinel. Please
preserve the initial no-truncate semantics for Crimson as well, without
reintroducing the missing-object problem for real truncates.

Thanks,
Alex
