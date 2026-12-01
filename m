Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137310;
	b=Sb+EoQP0oB9MWutz5ytJAZoCQqay9YbNvasK30RR3DB+JOIlo0WftAXQJP/62Iuwh6yW
	 V1VyHLMKqNHidZ2TRrlSrxrgW5NkPbSL45s1LqKFGj/APHESRnadDy5LTy6Tn3kbtkizb
	 LNrJbZkrmkXvA5n3VOTt7Q+MD8AnJCR0d0lQdEoozSlUhuIwerX6/D6AaIkDzdR/RVaa4
	 DnCDJWW2KtFNT1vDwaAxGCUVlTho92C7EJX8WMGBAshb6uEx5FXY0P1cYV8UX3Q8R05/0
	 HQa1UedRouf/m3DxQ3zPO3AUt6hR0i3CN/tZc3nixRawxYdlOnFVKn6hMqrE0xzVFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
	b=sSAn8dgco7+pspei5jHD3Jxmi0aY1bcHyQ/rh2ixvRevMmoUezfbfSBIIIX4beCgrs88
	 BbWmDASOHBCSmjQq60EZpVqyiiYMxbd2k/8l+oifmgwr+3dAFt9KmshIJozV7oBRbihrS
	 2Dq48bA0f10hE1/AY8kW+AQTk82S9cwSQ7IMNtRahAH1w/xgF4i2L9c6uvRebpPvNTgYA
	 T4eKq8yCsLSnoGVTyqwBF7hRQm0zmjT0+VxqiykE40TI4dddgJTVSe9BvE9SKclz9Y7UJ
	 m73JQGQwTXgqLAjv7khjugkq6buSBYwCy1uOR1HFujAy8UTzrtqmmB/J6d9qsZd+fYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKy35F8v;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578D4606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 15:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKy35F8v
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so107170855e9.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 07:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796137308; x=1796742108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
        b=bKy35F8vVIyKDpvkpsyi8Kc7RQdhTNzQisOKCdV6SgFBffvv7WxNPJp5OiKXNGUZSz
         ohb4W40tlyMzbNdAi++U2L9dlNxr2ArO2LCZ2Uq10lcofv2R6f620+uNZVfrFWg/bgQe
         Q1S0dDs9rPIJkkkrx+Uz9ZMscL75xkVIcTNUZV++P8TJHJVN7p+gjTI2sOCPeCcJgCaS
         bQRDCYGREZwaJCrOdcnDVRU9ucajcrbh2ye77yFtDCEjJgZorHjl6XXo+7idd1llTXC+
         ZOjltlPCD3CiGCnyrbLvgbVE6z0ydJ1LgKzgeULwMZwI8UShJwEc31dvnRKDq/HJuBMP
         d7IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137308; x=1796742108;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
        b=D3o5TW3+RO1A8JJ72bhJa4JBKwSBeEG3AWO0bhKDZ/uJRypzVwX45rs6OR4/ZOPpW3
         LobcFpG7Z99epZZx58qX5/b5F5MPmD7pHGsBndu6Sn1AK8dRDgSH4tFSJlSJna2kbXTf
         hAM+eecDknLO2WA7+mAFTXN0o/4RkAoUTw1bDEv//Yi4DZfRCe+HnOP9iWKwnmj1fcXA
         7l4jIkS7x5RK1+QLwAxlDxTYeHXGXiYVtBdWQPlyKC0hBcdTN/FbuVo1XS2jEi4iDt+P
         sNVo/yxzq8qvHlNfHN3iNA0ERjj8PHLFktgbCDbpe+oVu+BNghsc17me8Tf9C0Rqhzko
         ho1A==
X-Forwarded-Encrypted: i=1; AL+hErFNHwjhhaDvln6gOtcIaXzT6CTg4c1Z2/xcKYv2WpYwPv06VLJoBC0B+InMnVyo52rmZcqD4JkRd0g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n9kddJNMjUzJ/GjODX4ELUk2KbDXQZsIsNX8k3wuhFypZnVor
	0zNzor+qufy8sF+Fpt+r5Cd6Tsqc5nBwadX/x+dt1YC1OCUWRI2gNQVd
X-Gm-Gg: AZFdTZfduut70x5AP2Hmz0eLQrfBH561LOfkT1oUhoKTl0uoq8oXzONtgfqZ0eg2ynl
	M3B3vEjH3H8Yr/HuQgz+vMAk6ZblAJKR+SkdxLbnQIPFmmfrFuhqeUvEynaoERG19bxsAWNOw0T
	1j+qnCctHP7PlrWQm9oIxStgOCsR2ShK0PvjArpCYa0CY0gIsmOz04oT6be5uMg/tFhKhhXz0MM
	fEHHrks6+cUaMhj9wvYz0DtxBN/GGMhFxRyjTY8+mKigUFabl/Tl4JkuPL5v2Ar4n0jaCaoMhzN
	l+VHwT47+c3cEaLuXX82zWgStB2WudhFd/t4jSfB3npt0+L2ZcuVNMd4eRfLn7jcBd8qXb6OiXC
	O63UVWiO/HWd5+fNsYX2aKmjDcDz97cRxAZyyEY/oCsOM9kTDxCPJMuR5cdM6ppItYvVrnvo8mM
	NFyHTjUw5XI0MXnUB+mfiNuZtwDZzOnBaN3avj1yjsrjMxoCLTVIUE2LQsKNbfe68IoNeDJluAg
	rVq6HnXrl022jHUyJsa8ISkRhu8hT+nAGZazbubDpoftTV2LOQVKWjCUtngCblj53jqSDPPPNrf
	LK+LJdI0sBgc2ZYCdxrfkb8xRCNRCJs=
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbc9f80be9mr84968175e9.1.1796137306000;
        Tue, 01 Dec 2026 07:01:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm412670985e9.0.2026.12.01.07.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:01:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v7 09/43] Documentation: ABI: vkms: Add current VKMS ABI documentation
Date: Tue,  1 Dec 2026 16:01:32 +0100
Message-ID: <aw7hQYfQpZDqv2RR@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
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
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 12:28:52PM +0100, Louis Chauvet wrote:
> VKMS recently introduced a ConfigFS API to configure new devices.
> Add proper ABI documentation.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 123 ++++++++++++++++++++++++++++++++
>  1 file changed, 123 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> new file mode 100644
> index 000000000000..26e7f81b5b7d
> --- /dev/null
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -0,0 +1,123 @@
> +What:		/sys/kernel/config/vkms/
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +        This group contains sub-groups corresponding to created
> +	VKMS devices. Creating a device named "vkms" fails with
> +	-EINVAL: that name is reserved for the default device
> +	created by the create_default_dev module parameter.
> +
> +What:		/sys/kernel/config/vkms/<device>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the VKMS
> +	device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	connectors of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	connector <connector> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/status
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Connection status of the connector. Possible values:
> +	1 - connected, 2 - disconnected, 3 - unknown. Changing
> +	the status triggers a connector hotplug if the device is
> +	enabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible encoders
> +	for this connector.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	CRTCs of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	CRTC <crtc> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>/writeback
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable writeback connector support for this
> +	CRTC. Value: 1 - enabled, 0 - disabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	encoders of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	encoder <encoder> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this encoder.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	planes of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	plane <plane> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/type
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Plane type. Possible values: 0 - overlay, 1 - primary,
> +	2 - cursor.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this plane.
> +
> +What:		/sys/kernel/config/vkms/<device>/enabled
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable the VKMS device. Value: 1 - enabled,
> +	0 - disabled. Enabling validates the device configuration
> +	and fails with -EINVAL if it is invalid.
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
