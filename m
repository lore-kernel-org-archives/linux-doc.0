Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659798;
	b=vbxALBwv40nuqD4ji7Ck3Wrdzz4dS0OTGazjDLhA47YyzscoOL78j1WnHsqAyncw8mgx
	 8xfHiPMHy47bnT9snDipH08gggUvOtXmNGrzo7hJo+3+vPzwtF7TTQGL3Fo9iN0706eyU
	 9xaCwdWmblSyOoSsc117y4Mei9+ssFRud4lQYO9k8khStMA15e3PtpMmwAxboevITglnr
	 JEWIAYF3RUrqE90SNQpWNVJ3WZu/Bq5K3GlfpK3SCpMXc6kVPpUy8p4vOB2h+bOuoqdF6
	 aup38VG0JJAYPfEyVpLjASYP7w0WIn2mXKbcxEHg7N96gOmAJrjG043jYR3Nr7eUpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
	b=4wFGlHM6MJwe3W8KPUWO4xDxpN4K8v6+chv6+aiyglg38pqnoNx9hJV44cyk1kGam9mF
	 SJoLcv2gWIDDHNzCWySdl5Xw7G+a1WyBPCtU10p9O0glSHz9sVrnXlGvbasSJVLcMslYy
	 OBucl5Cv1yDtrFwCWi7lnAmr54+vXRZ1tZfLC/iP0k8rT3a6LZvURw4tsptF1B7Km+Uqg
	 3I5aH7qZm3PAd1xW/7g7ZEdg8iW0NYLV6L/V8kheuoEA4R2/HBja8BLS5N7qfySZGbB4R
	 ysmp5gmmOmbUfGa19+GguOij68m+oKzWX67Cb5SSX34Rfd/Xz4H/ZuCitp71ATrDxvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BE5606A32D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so39608555e9.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 08:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659796; x=1797264596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=ZsBbUWLMMb0STJrq9J5NAPFaZr8482r26M+xhlJEV3StbRDpuPGCdRKVLyKRNVGAdN
         jJGStpO+hr904FPFMHgKf04NsETS9raCx3alZZ6WaJCCxQGUDe5/WIpQ3HoAgqKk8EJL
         7YHtxQRjf7CBpAM2CoFiVG8R1X6y04IOb8MyN8fWzPkAn1l0xXUzfd3CY4EcLBMc7Fyz
         J6VkHHisCNI7CijZ+cRda2+qtRzoMeVmy0rjODzzBmuBFhLWz0SVHerkl5NclGo3ith7
         R8Sj7vLKj3kUU8ujOzX9bP1SX45j2Sl3R5GlfVO+PRUqy9P0KlEDDD4QE/0ltD7u7CUY
         aQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659796; x=1797264596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=z1GFyDUzUauokxBROYOCIUzgGBYb5FfV5hwIJKIiyEQUYyu4iILUxGmrv+C8z1Vxzm
         Zi5qwWdYU+zYYip3yimh95yZofCJc9mxeGqBdG+7PIKTJxDutQkiOo1/3KbhN59HM42d
         Fea1Er4oh2s09aNzcHfXVO5fK3KbGmgrAuhIwJS642/raF1yXLLD4DOZlbm8nF4rvCwB
         f4zJYTiwx7E52BungXCkuGQiNWUMc2j1VQHSISWNxQCoQHVP6xaQOPamCTaqOm4je97a
         n3UTopVKwgzVMZ9NYBnpTsSFYjU4u7gzmNxCv2GS7HowrOcMufkXTn5ktCuixWeBjpsp
         JIHw==
X-Forwarded-Encrypted: i=1; AL+hErH7u0efGf15pzetKB3SdU5R4g2Js8Kg3OvyzEWKDcSDpZ2UhErVlVbBlpqPhCi/17lclHfFEEsMy2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LW7qqmewYt9HTTpEmWbeX1z2kPYGE5kH0NbGxzftJYnyMNbE6
	2abNwZ4JtHN1QPF0l9MPivIBrNwJSMiutCmsgN8k6WiCmuep+a9HSRyj2Qb7VDNALbQ=
X-Gm-Gg: AZFdTZdb40nNyDjAUFLZg3DeC2Cro4D2ajI9Q6bz4ndqEZGV/l52v4Z/5fxV1oA/MkH
	bcxtkFC+Pltzp8h/1xXu2dhrJtUSwLiAFvIygVP9HXMSDtlrz2rI638gCTfSspWfT22pr5788Cn
	stYVBZ8r4Md5+utZPXJs1BvWpAVrMDDFov0KfqLhmj4NlE+Bpu3ka0f2CpnvR66HyFQIPR0K/gx
	2ZN0UoPouE9tj+iZB8a4v228lfbq0XPfchVIBKChRjR1WXag+Xs9aiPgdwWCn8gsC/LgMCTcbmG
	j+lbhrA3TSfSMAxWNlfoNfCVo/oL3WLiix4K0l5FHFQun4Bx1x+VCct2QtKs7sju0XnIexSjZo8
	T/je5WTbZQLxAscjqGKtbrEJZu9xi5/8JRX6gmwft6ejyXd1E2ucO2ru5kQDOrrNqnt1Rxff9fc
	JyBsEkeJmT9cF1kJirRjCM2YfANDocpUXKbhxS3zdQvZqOOAwF6q0LafllfGZsUxI3B4f3pqCW+
	9h0Iohjnl5cJuUZSUk+vitPpwrXm9+LycQXArJhqXTVAXAKdYWaZS594a5m0s5cPlORQi44vN6f
	mCJEgFsSLjhbD9Ssw43KE0FB6NER+J9E2ZLg
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr235518905e9.3.1796659796460;
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm24099179f8f.55.2026.12.07.08.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Date: Mon, 7 Dec 2026 17:09:51 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axbZjG5SxkydgL97@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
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
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?

I did this for v3. A family now fills what its ancestors left open in
sections of their own, one per kind, as a record and an enum are
filled differently:

  family: ctlv-attestation-tdx
  inherits: ctlv-attestation

  enum-extensions:
    evidence-vendor-format:
      - quote
      - quote-dice

  record-extensions:
    device-info:
      mrconfigid: binary(48)
      mrowner: binary(48)
      mrownerconfig: binary(48)

The name of an inherited extension point anywhere else is refused, so
whatever is in enums: and records: is new. A name in the two sections
that is not an extension point of an ancestor is refused as well, so a
typo no longer silently declares a new record.


>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?

Global to the chain. A family has exactly one parent, named by
"inherits", and a name is looked up in the families up that chain and
nowhere else. Within the chain a family cannot declare a name an
ancestor has, the generator refuses that.


>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

I left the family out of the key. With one parent and names unique
along the chain, the name alone says which extension point it is, so
the prefix would only repeat what "inherits" already says a few lines
above.
