Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850492;
	b=JdbXBrhHmiGj093w3+NOl4cES7qp0w9HSu4oEdpoGPl0kAYoOqaZ2vXewu2+efNYTQ7/
	 rOcfaURwt8blbQF2UVohTzGTgI0hPemlr8PX5VMYUuYrZY9PFg4NHVPH5QvQI5B9KHXIC
	 57jcqZ/VCsCtkSnMX5FKIQauAMRPPba2WsUi/D9XROxtBddoUm+Y8eaH3TeQddNrqIx8Z
	 1iYoj44VH/b0iSXnE/Sk8Thqh3RqRYaKPIeNffkPIwf4uLHXx4BOUCGJ+OTnnlGH89ttr
	 Nv0+jjQWSGm9aBqXIkJcCW7eRFbxUe3iDxR4qiLGk80Ax/UWI/5QW7zuyZDxSLmt31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
	b=RIHrLKQx61jAJKIq8HRQ3lCO+uKYyo7PhwlL1I7PirpWkWvq6N5YQ7gji57zymgXr9r6
	 XMTU0ezSRjA9EhtWlfnNX7vzFkTSUU214kUwMzCGMPC9MMfrmXZgeUqPmIA/qu4ACDjIP
	 UProC02kLIc96OpWB7u57m1/AA1lM6LZsIFJTL6leUCtDXqXl2jLI1dhIgKq65hCo2T+9
	 uRVzBMvf0stb4SbHYpYRNtPlJQ10Ros1UtSswUIe+Y0/qZzUD9lDC25E1jIY9tej5++HK
	 tZkK7WNcQGOdmzGcPDzVbKh5+29lv2EuMZRGaAhKXBNq6x/PDxfR5QL6ONwHRAArMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diZrAv6A;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483F7606A323
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 21:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483F7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diZrAv6A
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48e94879f02so437568fac.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 13:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850491; x=1797455291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
        b=diZrAv6AS5F2kG+aWVFGImDfCeKv11iRYa+xrrf2uvYnxJP/mbP+/v02DHqv63doGY
         VhAdr0F7GE7WmE1OtNMc8TR7YVC4Vp5HIBiweHuhmZ8OkrfsIBE2/INim+LRvUYVslrQ
         yvLHHrnFYeRw8ai3Qn8gPCPP3O+C3c+HQf+DEdxkeMcSLUBTNsV950rkInGBKBnTnB8f
         ev0KIkUtxxtgNF59M0oZbCr45AoG1tzx+C0z1cOikoNIz6uNWtSBUx1ggGuy5375R4av
         PYF9Bvx7C9SNMyXSYZDVJHSr47vvXK5R9oS+1cZEJtO88ej5iyd2hPWfZ8jGy36eJDBG
         5cZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850491; x=1797455291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
        b=1CqvnNm67JlCJv+DxllzyIVCuSKh3bpWXY84hvib1i3PGrkoELizDkqPLo7+b1aba/
         0u6wgiQKFwmBtvv6795ykANrJTmk+Pr7vZ7T1Dxh36wZy8cytQXlYWZbsNZbWKAG/AIh
         UzllUyU+x7z/L3e3zX24NyeMp+hWARECJK6r83KX6aDkw7rb3lujrLq7GigJQ2I/Mlsv
         q9+fQDxCvEZpKI1q7O3wRP8uckadBxuQTHbvN2/HKNG3BkWjc/JrWmOlm+idQg086iWs
         7ACvDbo5bQdnEZJtCDp4Bif3Bb9KWgdydRgnpNSLhg5yaWEz1dob2iRAECCwmk1NBE8z
         sUjQ==
X-Forwarded-Encrypted: i=1; AL+hErGTzMTZ8TVYot/7x9YN2cNUU0mRbjLb9xL6kglEuAnlV6A1emW+VZzs638kCIM2fedUgMn+CY/wyPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEpvrvqcOCq3zd+zSVUkXjzJDQeeWtvS4N+uHC+8gcfpHb/4t+
	CNgbqNo8p+8nNhORMTTsT+lRsKbqbaKa25VVdkUWs/Kdg9oz3+eXF5PT
X-Gm-Gg: AZFdTZfJbgaaqNq49mGhX6YPoelhsn6NPdmE60RGlJtKd1NJoCXLCFtiHXe2tR7gUCC
	Y972DX8cIYgnHgD6sgwYKBG5Ht3CVVRq2zyBmhSWgfIilhI7AzHXXu0Cmbv+7RW0QJPCODapSwL
	sRiTKmF7x/xrmMxfsvlDQ8X+FYsrEu8mYjDflpB9yq2fDsC1DiTZD6r6vPFCfA6Bpm9H23wlTvl
	VNWnaybBXYfw3DB5DLaDbrWmbJkJP77oy5Mx0kEGCblKi6NsJrs/BUOPdivcpXbIGWjJ/P+lP83
	m6d3JdXk4xdZDwyf9xYk70yw3hm0u3RvPqt6Ip5Oe4ZoSFTX0ahagNoJZY2PM3t2cD7dI1eKjTo
	mdP1xeIPj2EBYUKGdw1vs6muVvTTAwC7eBKYsTcqIo4TM+lhrq7MeAqNT470gLltkR7aN+KL91s
	qDts3vZvsd3lMlqHBWH33GFgwwCep4SHuYKhubdSiS0PIBHNsOYOx0KfF0vqvmTla5/WmCIAMXk
	ENVQbh8+epySWR/37ylWALyypmWswwlkKIGlGDadGwBfMzJNKY5ubsvtQhVNuM4sjNfj8BN4EHL
	MFbrw11vT8UQNysiZBH5QGgNGrkT9fXRGYBEGQkCaY51kqDy5yOiF9IAyIQa4M4pPCZMF51jVAW
	GSF/FF4zrCA==
X-Received: by 2002:a05:6870:e311:b0:4bf:1877:9efc with SMTP id 586e51a60fabf-4f514c70718mr3028320fac.41.1796850491125;
        Wed, 09 Dec 2026 13:08:11 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2753550fac.12.2026.12.09.13.08.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 13:08:10 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Wed,  9 Dec 2026 16:07:38 -0500
Message-ID: <20261209210738.57957-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129210542.53757-1-tipreaditya@gmail.com>
References: <20261129210542.53757-1-tipreaditya@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Just following up on v2. Are there any remaining concerns with the
composer reference-counting approach?

The IGT CRC/writeback regression test passes with this patch applied.

Thanks,
Aditya
