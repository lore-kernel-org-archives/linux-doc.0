Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659357;
	b=sm0rC/UATZ90+iczxjj45d0RgsrDc67tK/Kllsq4wI12zhelJ54R8tatbKcsfIbAY1g8
	 fHKT01+0HLijVsK/mvxM6gj0Ia2SBLql3CZdO/hzspo9HcTi56KRNbt8ij37wleG/ElzK
	 6ir2h6y7xb2S7fKcbiSTQo690EBBbKI+tTGYGnR9A0YpidxSJXd6gzlcsp+bKLW0W4mre
	 mXQjBtGRy/dw2ZS4uEUOknGtRE7/bxcg/EVIV/S2i2tAfJ2CH0J53Ivzr6mnXnnFQFZfI
	 R8Il3rmjCKB7L5fVtkr9rzqIkKXX/ejA+5b55OkyhX+sKvVc1Vydt2YECtZGfbn44ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
	b=tBq94U+ljDJJvAyudbXWuEJZaeH/Pb9wbv0mZ1gTIebbLJD9Gd1RnN9m9B86Xkne+fy9
	 JQ5Z80WbzwOA8paLfiCRJdK6AT6MC+9zLPLC7XiLrr4cpnsXrEINPLMEHlHeEKDXD7UN1
	 yu6zrlD8DNYiRHrojpcbp9ABUyvWfNOqENzZON2yXs3WA4kolNYbaTRHv6TePjTv2YpPa
	 CE5QPGmJhX3eVhH1ZL6K1eR7gRLffI4LuipNxQ8bWEPvWz813xj4vbVHV7dMloT09umsr
	 Cayp0/iEC/g4QAylvqx0NlcNIGWA2MmBUQ9/NcG/pGcWkFFU61wuKfmyIGkcwKMCwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB263606A326
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 16:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB263606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3946579e87.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 08:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659355; x=1797264155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=e7qZjTi+2Iuigu53mLPXiQoHoU27/5LqwsPLE1iQNGHIJ8SgrMFsY3KW7LI2Gyp3ee
         CcVt+7vMTYJCrQ1RKkAVIBxMcZwVLRk3FV67W76leCKMlGLHYKUi4sviC4Zs5LXhsH4M
         HsFn1JY7PWuixDxdO8vFbTTyCODiklwbVanouaVYTQ/Sh4PYuNoc4NGCsrWWQHFWbTkp
         JEqPFCZQmlBG9xDK6RnURChRZnIsPuOmMlStk/WoiOTu0rPi6RyQ+tqaAi4ZMO1owv5m
         x8btoDgSV1OGHs7Dr6I9+RYnW0X0Tg+ANhHL59e74fcOnRI5m8XYjTQTiXseuNRUb2iQ
         LWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659355; x=1797264155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=1b3yLQ3LIjVWFVap/CE4vuke+VrfsHecmefmVAL0YhujtPucjIOvNzSiETqbZf2Yvf
         lCHzh7sPGN52XmfYxZwPjrgaXADswk+RopKpo4ywduZa2U7tBql24wzBCwbDF2Bl/ezj
         Gr+b8mhThqzloUDdI1VVwxrJ7stReIRCXkCLJmhzlM5EcNrEJ3kv5GNnHDm0VIvQ3vAB
         mgjo0YiSvwkfXcY3QL8F3zKiqCAX37/UuzT8wTvu1D/RrkkMXEM6zREyfTXdd5ThF6tj
         h56oOghSFe+QZPU613391BKd+YlZG7lIiHvCKm1NROal3hl8hGTTBBljwPcJETZ7O/de
         pVnw==
X-Forwarded-Encrypted: i=1; AL+hErHMVE6E3Chnp/AdMAQHN6JJGEbbzDrijw+zi/+kj/lYdbN2GffPYChNjmWlPAB41K2KwZR2xKImtJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQUHRcQig33Nlb7Sxd+v7BbOWS16MT1SkQ8Wx487vc90oTORyo
	nuulNKhC0b84BXPsxBPom7iZXuJuKkw1Qw/TPsNUAzXOxT4dO+9sqEcWqsY++wAL+jI=
X-Gm-Gg: AZFdTZc1rGXo6Mg6fAeukKaHc2lHjrwDuz/hcafEvCtuibpNihmDgLblAlP65XZTrrF
	3b71QW6abekAF5C6YQC46CxkZDHsdERr3c2NFbb2kwwpw5ulL7G8/wx9Z2wPCebVSXMEX26xxYP
	m1P0X7iObdbjG1m08qE79y0uWeMFIo/G/3CUSg7epuTLb07yWwd6F5NmQlgGuFR3J1B9h47dkMJ
	5L7uxyvHO5eyzyQHUwpUVoT5sZl8ghdueR98A98QoZeJ23c6s/bzbjnsl4fZnHLUkhjbZRrwgWg
	I9uCuhdfL3IiYi3A254wtkCvlDf4insw3gtHYVwA0/4kFke3LQReyvroWrkhkdzSHVC4w4MLDyM
	KzELsareqI62uvZeoSfrJ/G6ShazdRRkrelutkP9FAIiPd8RfCuCurTF3c9CTVtkWC34PSuGqeP
	u4gO5fh5UcLcADK2NfP9fa6D0pPXk9jnc0HAiLBoIbZb4lQYt8xREBojgylSLVBdclbph8SzcBL
	J0XUI9UMd22K80W5TySMLel3Mc4em/IfTTtJLsr0bjRT16nJTqMFFMXIZbFQHlx7U35/eSNwzyV
	0Db/erQCe9Ztnllw7JeUoMLju/qo6JipbDp8
X-Received: by 2002:a05:6512:308e:b0:5c3:a100:52f7 with SMTP id 2adb3069b0e04-5c3a100538bmr730786e87.48.1796659354908;
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1757398e87.77.2026.12.07.08.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Date: Mon, 7 Dec 2026 17:02:30 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>

[..]

>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').

I renamed "ccel" format to "tcg-event-log"

[..]

