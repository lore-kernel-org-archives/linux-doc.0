Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291613;
	b=w5dF0IMsx4rvwIu0dfhXEF65G4w2POd+MbpQvyedn/AY8BRpKoxEgzx0LeJB2YnRNo2R
	 q16cG15s8Nl0jP5Mh/ntM4MP7a7/RruPuD6Mku0Jd/tZSQTrwPZnANxSV+W0UeZBDVPk5
	 t2uaRJu2zKlJQ5mhFMpGvKk4j99eYrUAZZlNNj36mdBGReV3RPfzLrvITCfkSSmD4xVAO
	 nPF9CEtOSFeZKpbwZg/+5EVKNaaK4LUGPggi5r33JLo2Q1f8mYxWLjVc2NX3H9Bnwi9hL
	 gx5GV2+mlzQIX/Js44ETp1JsLqYwXec58OekVniSLwZJxcCsqKBuYpR3sfPMXaTbYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LlB+imsVQh/q3gTLv5fXxRflRqbhTrodQ3P0dMl6D2I=;
	b=kwGNYkLmCClG/Zd/XWqkk1hG1n2ZBPMqOo5KkjWBziuPJt8tW1oc8ow6Ord7LKPnqfRg
	 kDvkG3orq+GBqrDnGkN0kn1588B+PI1S/t8A9M1ef8Pz8EFYzO4UElXKM2kuIQRUUV9BK
	 n7R33e3LtbV0MMkqrlQuh1gZ2StdzAU6Hl2RurOO3P+d9CGUKeWss2LpCJATrqwZ1g/KY
	 hiMrGJysZ2tEuckwB93wHoTp+Le9MLOCiyAPGcdm0B44NOFnurzQ8bFE2Kw0N/6r+g69c
	 uSE0Ovaeea75wujro/Buo6JW7cz71lfSb0VMf0Acojfb9wySOoo41Zt0B75ghpIIXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=EUc2kwwJ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFF0606A330
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 09:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFF0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=EUc2kwwJ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso6271877f8f.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 01:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796291611; x=1796896411; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LlB+imsVQh/q3gTLv5fXxRflRqbhTrodQ3P0dMl6D2I=;
        b=EUc2kwwJMPr+JNzEOIzZfiRA4wnMgJ854VNbDz1dOk7omS35+0nWHzBRlckiR/XtKU
         m4+yoYkN4LhvKLmATlxULXFBElQOfPDI0+comWCQQUaFyL5ZmqO8Cf7wIrnJFa0b+UOy
         htSPdPAxHjQVNqQHsP2k/68XmgFtQtlo8qvVvSPj5eM77iBQyXe/lSH6YUBAx4xk8lLr
         9S5bVEs23pd5aQPgLZBl4Hgu/zVzZOuhcjgFSrVaT3x7SepatASFJjzG9fa3cep92cS4
         V/oJCP7FAd8Ig5Bvv0ensTuFy5QmobLxAbsjNJiVx6XLNyVDhu4PSR/CWbOGwRdL4HeA
         W9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291611; x=1796896411;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlB+imsVQh/q3gTLv5fXxRflRqbhTrodQ3P0dMl6D2I=;
        b=a+J9Flz1WByB07sCEIPdqFeZHyf+Ue6p0bQ/y1iyGmZ2xm+QVdwnbgALpHDRjfpoaq
         a1M2JdsrDX46Ul2+mmTfbW3/9b6lCm/U21Mw1dTbDP0yKBiVp+ID39TU3J2DG7xulqpP
         n7WZEyRZClFGJi+zA1HQPL8S5jEr30IA7SnLStZdcyl9jM+bRd8VV8PuOedeIqPmHJkf
         IQl/PentL2yB2if/S/47dlCsxt6agBG7q27TRtE+0E4gsHfziovJjKXJVkV4VeTWXclo
         qvrX0BR5dbDbGBzrnCqlrZcujwT1DyN7GN/t3bRZHG8xumLembEzlv06qIy5QFMX2U5T
         E6pQ==
X-Forwarded-Encrypted: i=1; AL+hErFIikZWjmKFBf3PVzl7Wi+Ro+VgJZDBcX/xQhFPpkynCl10JnXpQ4RCSvYnPuEkl9rxO0SsWtAsi9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cjNaZjNbtZ9CV+qWNoOgYOvjN2G1scirETQ3s51tiPQ2LT5da
	dj76T/y/39s7djimwYyKB1jripCqVMaQOnF7VZCbxlN1ByFCWKDekGV/jWYa5M0pD4w=
X-Gm-Gg: AZFdTZdfPoQ9mWnS9RzrJvhI10eZ0Zyd1fg/d8wzp7rgqPHb37JAEktSIpW58dcBDYs
	xGVSq6h/ugNoNKLtWf/+jrCX6R9c7YUFUnF0ObV2e3ksCqW/JNPY68bJ0LsOAMJ/XqLGEfcZFWi
	dgtgNrMtS7sBEheCsP9mT01DK4xAY4M74jnONRK6dzlEy5mFty7ezuuacAktUUqMNVIpQRrRJ4p
	9tyIpedlQmcfgvKO1JhqiQVgW5Ti5nATHiNiyJCkbc0m3dvFk3J5DjmObEc+w4hOsbp60hNNcOT
	b4tvLPHtVf1nO+QrgEO2QXMU6ZdvkNXsu7knFQHflKnyfeqQwvROQ7upe6YRzU2Jpyaeu0q+Au+
	zpum8ccMirfz1pCLjYIB40f3YDgJPyuKqoHDJqhCgyqry4K0vt18vBdw7wFtMYfUlNTLMCM1cly
	sAaNC58hIzLIWI2LDJbDArVZy/eidrdRYHRyUcxSriDBbNC/ZYMzPJ7KLFHJ6HDC6gDdmQT9Ot3
	H1yF5JGNKVDgx+em39m15nbuWkHVx7+iQZ6UPY0sbBfEBkoEGWQb0shWS1z0U00Vb4py1w0XXZD
	X5WQRpW6nyGDSukbXHMSXU0nauVO+pzaxFAjH/8=
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr79230515f8f.36.1796291610743;
        Thu, 03 Dec 2026 01:53:30 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm5027600f8f.59.2026.12.03.01.53.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:53:30 -0800 (PST)
Date: Thu, 3 Dec 2026 10:53:26 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axE7wbSd4S7dVTV2@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
 <axCOTHnGiBPYWppc@kernel.org>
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
In-Reply-To: <axCOTHnGiBPYWppc@kernel.org>

Wed, Dec 02, 2026 at 10:31:56PM +0100, jarkko@kernel.org wrote:

[..]

>
>One more why that came to mind from this: why yaml? Not for or against;
>I just have not found out so far where the roots are for that pick.

The spec is input to a generator: the uAPI header, the kernel's
schema tables, the user library, ctlvctl's tables and the ABI check
all come out of it. So it has to be something a tool reads and a
reviewer can still read in a patch, with comments. The kernel
already writes its netlink specs and DT bindings in YAML, and the
tools to check a file against a schema exist. Nothing deeper than
that. Looks like the best fit for the job.
