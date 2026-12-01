Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138414;
	b=oZetQFLSILKmCDlI8k9DItLEMaoXfRBux4q8TV3b/5gdLX1zgLiPEG7ZcH9EMHgR5vXT
	 OiwHhY3FG201nktn8mr932Qqxhj91HYHWHc1zHyHlAb13oZxvPotK6V8NpcrhxvkfJRDD
	 ZoBIgEM/mzuFeFLwZnl6zvQ6z5ojArFLR2YZKnEXI3XHfTtnPKumHw+x723aq4BIdCDBi
	 QiwzaWoeFJ2k68M+MDF8uE8La6vJgKWrGU5zM+yn1iiRvnIvs5zjQG2jvS4bdDrqGSB7G
	 WWXuGqIo04Fp/S7WydBpKEy4kSDWcKoLzoqI7vnWAa/Rdid4PoGYo2z1J+nCyGYPo+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
	b=S96+u/KVjgq35CDsV8oFwAvfyiqhe0x0YeN/pzWHD3dIegkxyWPUern4dUfx+IuoMeW8
	 1BJbmTbDe5WCuKXjm8MS92AxmEHoW7G4VyE37fkSkyUGqJL1fy06QWd2MIcyekRhqvNiI
	 bhzS5hMtRCMl9IFfQqx24DnnCR7zzmJfhYGciNAS/VFgdXl6eoElygfdADrRhB4Sef/cL
	 qUzsR+klCsooIcguGigfymwDrT/qdOfC95/ZcU5MNiafAQPYZqufu79n0v79DdymF+18l
	 ANgcHgqlkPH7/WjG1RnVL1AaueQkKCknc91ybdZqVkmEjXejIISN5rh2o1gd4MNhgUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoVmXzyD;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214E7606A320
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 15:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoVmXzyD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7099402f8f.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 07:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138411; x=1796743211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
        b=qoVmXzyDv6VgcMkMPFpYI1iFO3ePhcy/fKh2g6fnIlKU9Iz5vUguX6d1+KLsvAR5r9
         0qlGvm1k27a/gPZunPvskkYQg2tVR5ji6xAKcxyQfGrzlcoROdW06jgdpK+AaDnzpi4S
         9wD5GZqNQ+tmI8pz/ayKYMskLtRcdSDZx0t/Y+/dvhP/DMqkbg68Qw3eJiC89Z6T24Mt
         xXWoGbwWXl/Lqts5E9FatcuwCAfG2u+bm206qbxtvaU2YANC7C1wFoDud2R1faGJJqS9
         8vvbrTJM6RSuKXZspMjd7l4IooI6H/Gk0/pjknFbk+hcMZp8A7/diPGX09sODE11xbpF
         BRNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138411; x=1796743211;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
        b=HUE2pLQzIEFcYllVE+AIWY+yhkTnvdtu7r1DFEgAUWJo0ZVvGfGYFT09/rZnJhgBaG
         t/1+l1ryDYVFq6PdRz1H8O8sQT1ssxMyo/yc/HAniVpnW6e7IZ/8veXg0Co/RV75yuy/
         530ewTH5DBfUHXfqFuLDd3vxjy2Pr0Q09zt+zf1HEH0Y6JX6BPyVmLOFe4nIfrqJZKZf
         UOzUlQJWR6uxnt6hN8osHsbg7szTcNXTwpzli2Qicq2x5h9lJHVFnBjrfSVC6QHev9ZP
         kSjS49te5EZSgs1sc6dSWYDkVvG1M4QCkYoT39iQP60bwtg7Kvux99rRAlV/kQU2w4C5
         pifg==
X-Forwarded-Encrypted: i=1; AL+hErH8Hz5rYbaUXqxmfnK9Q6AoMGqIFfzBCqxNWDYyBIei/LhYFyqcY9qxW0ie/v0YAvx97LigSb1cWxM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tp5oiijPbyVA5Kn90CT4DujzQ6tMs1gUHVtfpSq5f1FGKpc06
	Shqf/5Ws+hP2sCXiDcJn1wZGIfd5Kbn/8WFGbvh/vUyvkBXuWo/NFfLz
X-Gm-Gg: AZFdTZeIN+TsqqGhjHzxPn6ygeB89FtUd7sTWvruuvp0ScRbaulAFbC12/vY4X67387
	JaNfZrd14EvFQMqtvFkFfjDduRzEqqfckAqXiH2ATgQxtm/1l8tBLv9HBP/E6vxIq0B8NOljD00
	ea+KGXxln5EVUxVRz0+jEu9Fx1O+AE6n+yPGxDayF1FlmCjeMVTR2E4f0b0M486QMYELqdq8669
	u+zB6W7sadbwVdjaMQRaVFaLoqKHLf5BR0k7yy1O/14T+wgBCUbmhGWbOEaI8pdPv0Sb9qEXZv2
	Yz9F5xTwIp0SpuUKRd2X3TdxUiH6K3iMy/sy9VjCnR1w8w6lligm6XJMoGqbRx6Hi8ktnEfhr0R
	va4YJ6Rk1nxmuUgqBiI6Jkse4IW3mVnbIQWQZJ62i+pP5mo/ktZPMkqk8YF1Fo2ILjENDHSZ38F
	Mc4PzXf3ARKSJN9yu612eFxNT/f9LySYyLwG+Ji1rdohup2taeXO2/kZ0CgNJ5N0Wx+/2l1w+dO
	+ICkubCtJ4NISWs7qvbEvQboE5j4jeUi2bE2P9bOh7gVOxyyrWTa2/+i9CYvL3KlAqY2TFtCnns
	JYIx/d938H6FQi94jWS7EaoF24c4Zts=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr681796765e9.9.1796138411183;
        Tue, 01 Dec 2026 07:20:11 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70217302f8f.49.2026.12.01.07.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:10 -0800 (PST)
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
Subject: Re: [PATCH v7 19/43] drm/vkms: Introduce config for plane rotation
Date: Tue,  1 Dec 2026 16:19:58 +0100
Message-ID: <aw7lkngdWehz4NzB@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:02PM +0100, Louis Chauvet wrote:
> VKMS driver supports all the rotation on planes, but for testing it can be
> useful to only advertise few of them. This new configuration interface
> will allow configuring the rotation per planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_config_test.c | 53 ++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.c            | 46 +++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.h            | 59 +++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_plane.c             |  5 ++-
>  4 files changed, 161 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> index 1e4ea1863420..dcb29ed8ac4a 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
> +#include <drm/drm_mode.h>
>  #include <kunit/test.h>
>  
>  #include "../vkms_config.h"
> @@ -185,6 +186,12 @@ static void vkms_config_test_default_config(struct kunit *test)
>  			n_possible_crtcs++;
>  		}
>  		KUNIT_EXPECT_EQ(test, n_possible_crtcs, 1);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_supported_rotations(plane_cfg),
> +				DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_default_rotation(plane_cfg),
> +				DRM_MODE_ROTATE_0);
>  	}
>  
>  	/* Encoders */
> @@ -481,6 +488,51 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
>  	vkms_config_destroy(config);
>  }
>  
> +static void vkms_config_test_valid_plane_rotations(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	config = vkms_config_default_create(false, false, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +
> +	plane_cfg = get_first_plane(config);
> +
> +	/* Valid, no rotation, no reflection */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation is not supported */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, supported rotations must contain at least one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X | DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation must contain exactly one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, multiple rotation bits in default_rotation */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	vkms_config_destroy(config);
> +}
> +
>  static void vkms_config_test_valid_plane_possible_crtcs(struct kunit *test)
>  {
>  	struct vkms_config *config;
> @@ -1003,6 +1055,7 @@ static struct kunit_case vkms_config_test_cases[] = {
>  	KUNIT_CASE(vkms_config_test_get_connectors),
>  	KUNIT_CASE(vkms_config_test_invalid_plane_number),
>  	KUNIT_CASE(vkms_config_test_valid_plane_type),
> +	KUNIT_CASE(vkms_config_test_valid_plane_rotations),
>  	KUNIT_CASE(vkms_config_test_valid_plane_possible_crtcs),
>  	KUNIT_CASE(vkms_config_test_invalid_crtc_number),
>  	KUNIT_CASE(vkms_config_test_invalid_encoder_number),
> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
> index 56ab9ea6e141..d4f15f1c53b0 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -2,8 +2,11 @@
>  
>  #include <linux/slab.h>
>  #include <linux/string_choices.h>
> +#include <linux/log2.h>
>  
> +#include <drm/drm_blend.h>
>  #include <drm/drm_connector.h>
> +#include <drm/drm_mode.h>
>  #include <drm/drm_print.h>
>  #include <drm/drm_debugfs.h>
>  #include <kunit/visibility.h>
> @@ -176,6 +179,35 @@ static bool valid_plane_number(const struct vkms_config *config)
>  	return true;
>  }
>  
> +VISIBLE_IF_KUNIT
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {
> +		drm_info(dev, "Configured supported rotations must contain at least one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if (!is_power_of_2(vkms_config_plane_get_default_rotation(plane_cfg) &
> +			   DRM_MODE_ROTATE_MASK)) {
> +		drm_info(dev, "Configured default rotation must contain exactly one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if ((vkms_config_plane_get_default_rotation(plane_cfg) &
> +	     vkms_config_plane_get_supported_rotations(plane_cfg)) !=
> +	    vkms_config_plane_get_default_rotation(plane_cfg)) {
> +		drm_info(dev, "Configured default rotation is not supported by the plane\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_rotation);
> +
>  static bool valid_planes_for_crtc(const struct vkms_config *config,
>  				  struct vkms_config_crtc *crtc_cfg)
>  {
> @@ -333,6 +365,12 @@ static bool valid_connector_possible_encoders(const struct vkms_config *config)
>  bool vkms_config_is_valid(const struct vkms_config *config)
>  {
>  	struct vkms_config_crtc *crtc_cfg;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	vkms_config_for_each_plane(config, plane_cfg) {
> +		if (!vkms_config_valid_plane_rotation(config, plane_cfg))
> +			return false;
> +	}
>  
>  	if (!valid_plane_number(config))
>  		return false;
> @@ -394,6 +432,10 @@ static int vkms_config_show(struct seq_file *m, void *data)
>  			seq_printf(m, "\tname=%s\n",
>  				   vkms_config_plane_get_name(plane_cfg) ?
>  				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));
> +			seq_printf(m, "\tdefault rotation=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plane_cfg)));
>  		}
>  
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> @@ -444,6 +486,10 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
>  	if (ret)
>  		goto cleanup_plane_cfg;
>  
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +
>  	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
>  
>  	list_add_tail_rcu(&plane_cfg->link, &config->planes);
> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
> index e428946cb70e..8587a4a28b19 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h
> @@ -54,6 +54,8 @@ struct vkms_config {
>   * @type: Type of the plane. The creator of configuration needs to ensures that
>   *        at least one primary plane is present.
>   * @possible_crtcs: Array of CRTCs that can be used with this plane
> + * @default_rotation: Default rotation that should be used by this plane
> + * @supported_rotation: Rotation that this plane will support
>   * @plane: Internal usage. This pointer should never be considered as valid.
>   *         It can be used to store a temporary reference to a VKMS plane during
>   *         device creation. This pointer is not managed by the configuration and
> @@ -66,6 +68,8 @@ struct vkms_config_plane {
>  
>  	const char *name;
>  	enum drm_plane_type type;
> +	unsigned int default_rotation;
> +	unsigned int supported_rotations;
>  	struct xarray possible_crtcs;
>  	bool default_pipeline;
>  
> @@ -370,6 +374,61 @@ vkms_config_plane_set_default_pipeline(struct vkms_config_plane *plane_cfg,
>  	plane_cfg->default_pipeline = default_pipeline;
>  }
>  
> +/**
> + * vkms_config_plane_get_default_rotation() - Get the default rotation for a plane
> + * @plane_cfg: Plane to get the default rotation from
> + *
> + * Returns:
> + * The default rotation for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_default_rotation(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_set_default_rotation() - Set the default rotation for a plane
> + * @plane_cfg: Plane to set the default rotation to
> + * @default_rotation: New default rotation for the plane
> + */
> +static inline void
> +vkms_config_plane_set_default_rotation(struct vkms_config_plane *plane_cfg,
> +				       unsigned int default_rotation)
> +{
> +	plane_cfg->default_rotation = default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_get_supported_rotations() - Get the supported rotations for a plane
> + * @plane_cfg: Plane to get the supported rotations from
> + *
> + * Returns:
> + * The supported rotations for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_supported_rotations(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->supported_rotations;
> +}
> +
> +/**
> + * vkms_config_plane_set_supported_rotations() - Set the supported rotations for a plane
> + * @plane_cfg: Plane to set the supported rotations to
> + * @supported_rotations: New supported rotations for the plane
> + */
> +static inline void
> +vkms_config_plane_set_supported_rotations(struct vkms_config_plane *plane_cfg,
> +					  unsigned int supported_rotations)
> +{
> +	plane_cfg->supported_rotations = supported_rotations;
> +}
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg);
> +#endif
> +
>  /**
>   * vkms_config_plane_set_name() - Set the plane name
>   * @plane_cfg: Plane to set the name to
> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkms_plane.c
> index 35aabec85b33..9545bbd1744f 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -277,8 +277,9 @@ struct vkms_plane *vkms_plane_init(struct vkms_device *vkmsdev,
>  
>  	drm_plane_helper_add(&plane->base, &vkms_plane_helper_funcs);
>  
> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));
>  
>  	drm_plane_create_color_properties(&plane->base,
>  					  BIT(DRM_COLOR_YCBCR_BT601) |
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
