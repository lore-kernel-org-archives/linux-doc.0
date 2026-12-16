Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410445;
	b=OvKQTvivezkwacE5fiJLPJqTOoBMLEcQKh6gBAp5DtE9y2CoBD3/G7pth4/VJ9/GN4Wp
	 DytckR4Ird8sVqPeUZsfHD5jnnmgpFTOWArBuGsqQmokfwkUiwj42Y0T7U5GsmGahEc+4
	 INAFNN5/RLSnayefW7z2qn12BiuFdJoDLSnDIW1++0xU0qbJY4ZOY8gM96hs8f8NqOPRc
	 3Q9RPjgbe81/eJQk4yOV2daoZffmghDqGiqbGjoN0dtbcvNIdIgrqlMkD1AbfvPoERrgC
	 5FSaZhxWcRShjXf8kQuWLaOdnan4HC5BrJE6CfuE6cCmDFbp/oNs9vV9kN/8uq8JMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
	b=RSjBa496Dl6e3PsiNSLMFdBmTdBYZf0ZDrLA/1RwT68dOrcOiQ3S3qa3+LK1N+KMRI90
	 K+ZqlcCBu8HfbT/fPz5gfqzUlH2piS37P6B92W9HxrNYXzMOw9Bj8nt/sqGBZmmzRwqzv
	 RScZwJA2fcirPMlcT8ErVuVh5QprrI4Ppo9vMkwQzvoSdoJ9uqpfUl4Q7NZk/d94RNWa/
	 3nNZ4OSq4/u+IBWXU206/g4ibTBj2+N9IYa7WVG/4U8kJcjA3sGOti3ZqUOZnD370eSFT
	 PSxZcf6v4/tmEu8cm3mouGfjH46pYmkjnPK6TRQejsKyiezbtX4XBO9yp6x9tVOkk8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=ZPrLSpf1;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4EC606A327
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4EC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=ZPrLSpf1
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1813755c88.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797410444; x=1798015244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
        b=ZPrLSpf1AUI5w3LhFg7B1KH76iSUt0rVDbyQLfZcW8xSF8jXJwRdTwfvSZ9Bu7XrvD
         FGznCdT1InHO/5OvI/0ftyXA4i71CgQBOWH0/1luvPc/w8DzSMos1XHiaIOpu9nic0DT
         ekoCwpvd6ASEqpJq5TiwcGPdVrpbsVlouitrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410444; x=1798015244;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
        b=K7rrErLUg1CjsrQ3JZ5OcoMGBRFFREI4t06yRRZqoJ1Vrj5898G7G9kxRZah4AVSbr
         qLX4wmzi+8oBdJRrdqjLS7hH9gq47TRUWuXfemu0KFlg6YxsoK5Pt0Ptk5FCUnztvRr5
         ls9jyQSOm07NWUd01Db3BwzryVGljV8iMVWvzwl2kqIJfV96W3bqpKy/Ua+HHye1pXrx
         GmEzj460TwRTB8fof+yXs2hz27Pg8QFhUJTkCFOZ5NQt+BWJU4qpUxzjS8ae5pGnFPw/
         7Js0ij/hbsUMYjkN1hJwlc3VtASaH+F9wafKpUoFbkyFdZ4bbgZxF59Msc9LIzOJ/o6l
         6E8Q==
X-Forwarded-Encrypted: i=1; AL+hErFTCvgc1mtUvgqLR1vSwK3rUB03iy6Yn0W3I7IVCeSqz65uj4h7cb4yW7Zuq/wZNjQfsN1bqaAXQsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb/UKYXpVHdnB6WtRyK3IxeloV0jcI2OTMiAkVyfiB/nkmjAwb
	WI84Ps3HrHYDitMDsCkBCFw63M6xQrRN0T0SC6TbkhSltoiHiVn6NJetUMxWmwws4x4=
X-Gm-Gg: AZFdTZdlvOoC9P+xF+HQ59j55rDTqX7UJrNZ5vJ9l4c2QvWQ0Hye53eD9OQpGGdJVfW
	ZD1OTWS6gnhVn4Q8eLj7vjLtWNgvP8Gz+RArve3WYZ0u04OafrT1o9DHXmmkMPmrsSCBbsJp5cS
	v/F8zm3KJGCuQeiqJd2LemgBc12CVaaXEYGwI+16W3pJw1VDb24CAFXYZeWsB8sTSKKYKLzadXp
	TeSih4F3kdepZJHppclXhgt//ui4nXvLjlfGcXXFp3PQ/FC/b560HbE1VjKU4fAoT58DiO+MTa/
	bWb+lZIkojFDIxDXpBo1Glmgi0sjw8qaCqpEZWpLo26HLVj7LiUfK114PXdnWV8f1Tcqs7rNKHg
	bhWmh/SYpcUWDUYKTEcj0/7AdnZnCOcxymTu+csnDKRUZWFRg2Z0VynR50AsVaGyBAGMgBm+1xT
	TF0p3ywlBffPUx/WYptSHtiTM0PIgIykgzg2d4uNM8QxcpYwaExI0wkMuueMzOxMPvHycL2JrF5
	O03XVnblP/czlxaPWka469fpWJmRUCB5KGtis3/q9f+9osb7OJaCqVNg9iczYv+Sx7VajZo/5YO
	5svMSoZyzGUr48kCDgAAVqtzIR7oq5f76wMfgzIgV3ID5N1Bo+cRqaqur6XxkV2C3QRE1uh3B7G
	bU12VV2NW3II90v6JtKh6qjWChrcpW4efuC0=
X-Received: by 2002:a05:7023:d208:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b8e706b402mr1574809c88.4.1797410443727;
        Wed, 16 Dec 2026 00:40:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm9631163c88.4.2026.12.16.00.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:40:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] accel/rocket: Report NPU usage through fdinfo
Date: Wed, 16 Dec 2026 17:39:17 +0900
Message-ID: <20261216084022.1098238-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206042530.571378-1-sidong.yang@furiosa.ai>
References: <20261120141225.789350-1-sidong.yang@furiosa.ai> <20261206042530.571378-1-sidong.yang@furiosa.ai>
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

Hi Heiko,

Both patches are reviewed (Maíra and Gyeyoung, plus Tvrtko and Philipp
for the scheduler side) and still apply to drm-misc-next.

If Tomeu has no objection, could you take them through drm-misc-next?

Thanks,
Sidong
