Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738971;
	b=P48u3iaLErXsJwjIYWC4Ul5JXcannpi1OmtI+6SwLE3LwTYvLtT8F1JDCNftix9CRz9g
	 dTp5oKYVzA6hbcvoBSOaA92OMwPKonJNCvdwvCwUJBI3r4iySvZhMzgL0FFX2LL8hGHPt
	 QHylqq53EWCQHYR/nA+SmRTWHG5nnDB+OL1J3WBU8bOX9Qe3RxOboisglEl9n/1VRP8D0
	 /Y3FmeVdZCOkwsG9n5USApyzf8BAQ11pWic3Qmm4tuu6oCr5td+x7qkP+cmwRbVDCkjeR
	 BCuylZaAm+M/KQvm1vWGFanitjoGevk8MrSk4JnCI58G5zrSrJEFawcVwFEAMpY3sbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738971;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WmnW/RAx64CZuhm7scdubaJxum3PG2/GCkU+UTarsDI=;
	b=WweO+K8J7vDf9/BmFBFHyzTgQlZEX7ibjAHPGn0zdzxGTA2gO7wlCgGg1GRSKUHabLFY
	 DzaoO47PkMTlSKOyZwkXMvgQsDv/dTLCDEXLQ9dQA4Kv7nP7xUDOMUDAcBzAOCigVqT6h
	 x5Z5nL6Rbf8efsFGe1HVkI1JEeQY6v1WUqc1Z8CN7ycqSxbrfuanGYT+SC2vsRk8Db0AQ
	 NmS7IKuNlXz7RwK8R3EynLkFOxVae7kN+dtJfDhhb51EFpdehzd+m0C0w3cabRza7nJnK
	 LpRufEkLkbfeJ4diGxMmNl1elsUsouycjzBoK9amoByN9fUP8ZNqNPjOdk/LL7U35AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OHWjSNow;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C2F606A69E
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C2F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OHWjSNow
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BF4AC4E41909;
	Tue,  8 Dec 2026 14:09:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F87860259;
	Tue,  8 Dec 2026 14:09:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C2DB11EA162F;
	Tue, 08 Dec 2026 15:09:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796738956; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=WmnW/RAx64CZuhm7scdubaJxum3PG2/GCkU+UTarsDI=;
	b=OHWjSNowat/eWJB4CfodKed7of4Xk/fKFOUuOAzYCz4xxcDhulOy0jE5JwL3xPl6ZmBvFB
	2IlfUGtxQB+yaO4QTmTkWuoxpDv22fIhB3ItwNvTsNRQQ0DELjawrRZZJditNiiWrlZ1Ml
	mvTp5gm8MQR6B83nZYRIgCS90zEazLfwhz08SDxZU37sYvczLVNYcVrrOJdzCExA09aYDT
	FgVxeJ5wED8oYFpNcgBfGbKabo2FDgZB6Lc5XOkHP8dIHaMa7xCGY9ICA9du7DKIbxh1Mw
	amj8UHWVw3zqEAxbytsXSEpMO06VtPqGZaNIGV3idiVXk3AVobJZ/4LvX1uV9g==
Message-ID: <53f7775e-0cf7-4352-b3aa-97dad3b694bd@bootlin.com>
Date: Tue, 8 Dec 2026 15:09:06 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/43] VKMS: Introduce multiple configFS attributes
To: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com,
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>,
 Harry Wentland <harry.wentland@amd.com>,
 Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com,
 victoria@system76.com, thomas.petazzoni@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, llvm@lists.linux.dev,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 26/11/2026 à 12:28, Louis Chauvet a écrit :
> VKMS have a wide range of options. The aim of this series is to introduce
> many configfs attribute so VKMS can be used to test a wide range of
> configurations.
> 
> PATCH 1-3 fix display and locking of the configfs attributes
> PATCH 4-9 expose human readable strings from drm core
> PATCH 10 is a fix for the default rotation value
> PATCH 11 is ABI documentation
> PATCH 12 introduce reference counting for vkms_config
> PATCH 13 add a KUnit test for the device lifecycle
> PATCH 14 added some error checks in plane configuration
> PATCH 15 cleanup in plane_release
> PATCH 16-17 change the display in configfs to be more readable
> PATCH 18,19 plane name
> PATCH 20,21 plane rotation
> PATCH 22,23 plane color encoding
> PATCH 24,25 plane color range
> PATCH 26,27 plane format
> PATCH 28 properly use zpos
> PATCH 29,30 plane zpos
> PATCH 31 back pointer to connector
> PATCH 32,33 connector type
> PATCH 34 preparation in connector initialization
> PATCH 35,36 connector supported colorspace
> PATCH 37,38 connector EDID
> PATCH 39-41 dynamic connectors
> PATCH 42,43 PATH property
> 
> PS: Each pair of config/configfs patch are independant. I could
> technically create ≈10 different series, but there will be a lot of
> (trivial) conflicts between them. I will be happy to reordoer, split and
> partially apply this series to help the review process.
> 
> PS2: I am currently cleaning the IGT test series to validate all that,
> it will be submitted separately.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

To reduce the size of the series, I applied trivial patches and I will 
split the series in two for the next iterations: fixing race conditions 
then introducing new configfs.

Applied:
Documentation: ABI: vkms: Add current VKMS ABI documentation
drm/vkms: Reset config->dev when the device creation fails
drm/vkms: Add error handling in plane config creation
drm/vkms: Simplify plane_release code
drm/vkms: Explicitly display plane type
drm/vkms: Use enabled/disabled instead of 1/0 for debug

Thanks,
Louis Chauvet
