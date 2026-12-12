Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=dG1pEe/hd0Ko8VR2vwOjztkVSR0abhuR/Yp9zIMqZGZe0q49Hs6ntY6McscExgvsuDNP
	 Yxqlrl4DDMFqTOvFdillJyt+Bn3QdsKuLUQypdIKXGxHJZ+LpaY98cenyIZdRPTSqlxRa
	 9y1SB6lxpdG/lqQXdZs6bZ3cHPHg+y0G/qujw6qqzoXA1Y6ZjnLHBOCnN3cJNOe0z9bCC
	 CE78uMbBYLjnF3zuzQwy9SX3bt/KF2mka86SlrGbfsE8Fj3pq3ZV/FQpHRPieBa48cSyQ
	 oXRRmTU6e2QB2uOf6bDOPwmBl4PSe46R4j9X5xvBE1rCG8+kMzRU9nN+sNuo7rPJC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
	b=uG6QNMF6zrr3gdiHH7ETLgUyKi1m25KSdgn2ZIx74V/ipdvQ1gC9Tdk6NpXuFiiR84DV
	 FF7jvhBMnzI4U0rFBIaScOAJWsR90owzzBlL2anoVdaa2HV9qk0yBkErr8V1dn9wOsuug
	 hOjuy4OfsX3ov/VuUcUJ4kepdzKsKli8BGgw2Lxx43rz25xrDyxDYSg08b+EOY0xUNB9n
	 Q1Y+musRYjCDQHlOPVd9aYVVi7MYEENOo2h6d7heSMKq281LjeFkWoYCUmzFgn/QOIMXT
	 W4rbE37qprOYwtSkgFjsOK6Q6s2Y2v9Y0zJZfmTVE0EpAo/3CvhuwRpGX/Y//QA+EEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5593D606A325
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 13:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5593D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso1403742e87.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 05:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081159; x=1797685959; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=aNWWHD18KByeoGvPWLDwoWjZVq4FAyJLvKoa0ZbuIDJd9QXs0xoiHZaZkUVsAeVrCk
         baPt54fjjdJMcGxgpD5upZASXmZczDPeBAC+zcWvakfvFXIt2cO8JN1zJLvxqCatAqx8
         ojvSSUyizdpf5mtCjiCW+sFMWvWq13H6DhSwPlZaU2N2TgSREOWU5O8GVzXWKqbUHUWm
         zPPV+YrDPenZT7k1RUNRi6HxhKGMtOYCmLHKSpS69bKgD14fAZwVI3o/iDcXCMDFrq9C
         eIWOQ2zBnR1x1/9nZkStB8D9tkd31X1UaE2TFpxqFizOYHcVCyTpQ2DWMv71KXu9voML
         LiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081159; x=1797685959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=WANQc1dl19BQkq6ntvtIInRzadHyUM3Pc5uLYtm0cisXuopHFwbjl27PPZm1cAQQEo
         r2uD03B/1EwfqJwlQq6O3HxwPtS3ewUWzDZYN2AfvgPFVSr3/Z2Pd7m808u2parApLa9
         YwlOmOwPyd2zsSZ2wGSwWpOOGOBNf3r6QQZw9+Wtwsc3Ayp0eiiCzh1YLbWaFrjvbXJf
         QFzKCfEoSikBiZOvgarSHxuSqlbTxOV1/IdVIL2styM2stCvmyc0LGsmGgg4hlCf8Ozg
         HIeMXjF+bqvBJP0pPMBA9s9ZdCDO0TASKVAlsbGVwNah9onI8uHT2iRE7DYkKqqTKMqH
         sHww==
X-Forwarded-Encrypted: i=1; AL+hErE2VQD5Qq5eVmSbFR2HwzWPYifirMv8YMDDL/nR+ro3+nBB2lsM86QqsZSrWERe3U12kccY5iPbIA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxkdOW5HZp+nct2zyox9ZkGSNWlnBMttz5soRc8BgeG5iCScnF
	Pbmq5AsKHhNSCS/NddPUi6ji4FF37twRWQoiZammjxbQHP0n1J4UiVDDsiuaFGK50po=
X-Gm-Gg: AZFdTZdPaDOR2TsYKD2V1X2Mggo+UQRsgs9m4WiS4gmhPWvz2lJ6KdaiWx/VQhRSLJf
	VpY7Y8HVMyU47PQX99OMw4/59Ky1BvUAOxrXsiGjQsCTt1v5ISi4jml4G0gK6av2pg3qgbY4Efd
	oa7UFd0NxJsjdCXbl4cWYUNO/vfuk8M48ABG2MdvHQ7nhLsNxiW4hZWzkS5fn9qIyrIl/Z63odk
	dfqrAp5QED/BUFoeeGofKA1pewZWiOp0w6plmIHAf8aghDuDICI35IAFjiR9pnYNDHS2lq38vye
	DiwJADLcIw1yDnXFhmThQfW2wDZbVwnIcvOcbdu7H8VRHhr9sC79kgvpcJIPto1CYpnUR+gId1K
	IgHKXG5MHcgMKMUM5c+mc3yEX4JX4tnkU2RLBLcPtetoVgWj5VCiSegbvJ7ATmsjQq4ZRKItt45
	0SIIrA0SE0bvz05XY+KJMrPzckUXH77imyd05V8LUWriD+34wIuf5ICLROtwPQy+8LRuJmFNDI7
	EDBPThoz9UP5ofXkdlPCq9OW77tddONt7MDL1ulgDL4Dy7qYeXL2JNZNxy/qyJg8xZrQCK0+U4u
	4EMus1LmwtBXFW95RxXuTEaynhffGA60nUuUQlryHtNRXLC+1j37dN56Qn8=
X-Received: by 2002:a05:6512:2c90:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c51897fae4mr254251e87.56.1797081159190;
        Sat, 12 Dec 2026 05:12:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fc1sm85925e87.22.2026.12.12.05.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:12:38 -0800 (PST)
Date: Sat, 12 Dec 2026 14:12:34 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1HvTr0trz-nl5X@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>

[..]

>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?

[..]

>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

I checked this a bit more, the posted series only has the reply side.
The request side is in the branch the cover letter links, in a patch
that comes after both series:

  ctlv: Add request-side extension reads
  https://github.com/jpirko/linux_mlxsw/commit/73fc6f5754fbac15a5f782da5798ddbc5dfbdd5a

It adds ctlv_ext_read(). The family that declares the point passes it
the record it selected from the request, and each family that fills
the point gets a generated _read() callback, next to _fill(), with the
cursor rebound to its own fields. That is the schema selection you ask
for.

The test family in that branch has both ends. ctlv-test declares the
point, and in drivers/ctlv/tests/ctlv_test.c does:

    ctlv_test_echo_values_extension_get(&extension, request);
    ctlv_ext_read(ctx, &extension);

ctlv-test-child fills it, and reads its field in
ctlv_test_child_extension_point_read() in ctlv_test_child.c:

    if (!ctlv_test_child_extension_point_extra_present(record))
        return;
    [..] ctlv_test_child_extension_point_extra_get(record) [..]

So for you, evidence-get calls ctlv_ext_read() on the parameters
record, and the SPDM family reads device-session-id and slot in its
evidence-parameters _read() callback.

Both callbacks are generated for every point a family fills, so the
one a point does not need is an empty function, as the TDX family's
_read() is in that branch.
