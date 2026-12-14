Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290973;
	b=BJFJEQvtJXGtizte/gPzAFvaQWmHkg4RxP87v1UIAAMj3HHlm8QRb8o/WmuzZnIGwZGE
	 ldEytJluYvC2KHlXd9m8NwTURRkRSBt4ckpyKxjWOZh2NeR5QKkSuby41G0nOQJ+7nHrN
	 iee/mY+dkibfgfwIUnPKIjQJ7wXlJXAtJuuEX00j1vIkcQzmCKG6x7rD2GRO90hAP8u4s
	 2l/a9oE4w4Xv2rNy+z8qWwOdDj54uftNrQgCI5onGONJ1ik3Wyra4654Zn2FrDgUHyQ0A
	 sawQ5/Uc0bjlArg05GjscfX4r5opTmv1i0v3/3R6hboNxe1luPUR99QXGKU5OCqfbnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
	b=zkTWuPibBuPjsuUoRiEH69tgk95wUsZEgPy/VJo04XZp03rsLARQ2CP64sMO/zlcH2g7
	 KVcuz6sRZmTn9hpdFfPiaSnqOpeKC60uQlGrFFarHkLMdUDy8nciGvnsApqelCXS0k4Zl
	 RaPUGmJ5LDOsQPfVO+pY22z6QBR7/5F6xJEejAWEMPuoPm3gRCWS5s4F0EihaP4X3ddq3
	 P9Xpkw2pN0V/RTSZHYyDzgWLJMcvpsR83PSJW8UABBU375hWiTcDU94DKBULnts/4kVN9
	 4033IkHhSGfMlsjcSIh/dd7sZ7JV2dhDs0i1J1Y1rnOYv+CqFU6eNJsCQjKDoh8k4tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA14606A322
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 23:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so331410c88.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290973; x=1797895773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=yK9mcpsJmslY0QD299tgUMzeQSKSP1PqNbxmIX/bx6jq1GgtI4qdiu95qx96O9xH8z
         WPsYe+rfZYcny2MM5lSQb9CfLQM8PJWC7Gvoudl/jCcocXYs5uXjTnzxs7Z210iGmfcG
         r9ONhWP5OYkWs2otVhqmxppJlEdrtYlKPpcHaY34zH5b2PZSDK8rGWtiNKAaZOflaRq9
         M3PkL5+HlXy2t8AZmrk9lu9UHyWFveu6QeDdrh4WzfGEwjD8XAu+gYLOoaPFgM//Vwlg
         G7gMBEhrCStHqh7co4kDsqv/KSdOSgdQJTADRa3/ci25te57p8qf8U9bYgmIALXYsovV
         aRvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290973; x=1797895773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=hTnS64tvdY6W5g+WwnQM+Lre9rXSnIM4TcP0BzdQMRUoEPPQw5S1bCs9yjw6i/JJdT
         TDQigUufYDUgP3x+2hX1KLXMEuB5Js3WnL2kHvecvh7akRqIvOoo8iHsEvgeaBGxx/eD
         Z8wNH7MmTSfaZ3ko+yw9k7DAO69S6PGb+umnUCrLAOu0vlhdfAgZ/ERr7B5UplXaqTsw
         9GSsrRtJcGy+eQ9wJmTYW62Tc3hxZC36jo0dxRVfkwVgASoYl5GFPKDDP+mo3Bpj+oF+
         PbXzT4iVoe/1ogju4SEhyfUZj0joCWyFm8L3l1Vxv4V+loWjBS1i3MYqCRvFoyjHszs5
         hxyg==
X-Forwarded-Encrypted: i=1; AL+hErE2ZhzkYSUieF2kxLkdAwH9XXy0Z8jL+Uq8ZODuWjifHHL/0Dcczc6lJUVSlEgkJMJ8rZkDH25TMW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuOhmazzY5+DZBq0r0h4oAV4//URBHkd4qRfmXOdAsEF3bUQ1I
	big666+F7zirsdowC7rKVEaK1XNXs3L4uJ6XE5i3j5YxkiXnUw+YYK97
X-Gm-Gg: AZFdTZdCwHUY7CtOFVgC0iYxsxkArUbXD5+7PLvoUoaexPdQm4vvpGuIMmYrX2oA90a
	Z8dvTAF7ySBWKjnXiP5R7uuIr7OG6yu0fj4SNgDmEE3xp42YdVrzLa5epRQ9UxQraBFp1CmrZ1S
	7LA2KMhLD3EXxjW44+hjYepZgMN0oyki+srm4TIxXL00OBnxN0G9SUw+JiPSgyMAoDrS9veYx+1
	2lVcm19aSab2muAaoc4bCULMVPYEzCupoPG01R8IHGb3eJg/OSHMo+GwVVFCML1c8bLtGM+7t0s
	bqirM9vUd4Rm2yXPVjqSw+xcmhLuxE3Aq16nHG3a3U6bxvn3+XejvUNlO9VeFSEsOokXAhsfVgw
	VBj5Lb0Gj25uIdrRp6PZUwamo1mGrGO8rhHL9FaHuSbdCDo5RGuM5lpK6RSMmiB3X5D99U0P9px
	utBsRtC4lBk3MN4tmpSz9brehItiBmuVivh9JnldmeTDUe8hjT2tEfPKHc1hPtz991TUx8NeMFD
	8wmdqW0OXkec6iGhmHnXB1LmQtQgyHEtNRRP888DqxEG6tmgIWHR1toYcJZEwA7UzRey6jZ6JmO
	jXeG3gEBx5VxAE45yVn/gLM727X9UGrI6LynYymqxF5vCi45Wmpsa+V8RotBwP3VuSReQTJRVXF
	ue15drnLnW3FTTi8KxT8YrM/dVLz2iBpIlzKBuqRz9TY0PVMsh3A4/NdfOE8B
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr9768960eec.29.1797290972256;
        Mon, 14 Dec 2026 15:29:32 -0800 (PST)
Received: from lenovo (r186-52-237-228.dialup.adsl.anteldata.net.uy. [186.52.237.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm119626c88.12.2026.12.14.15.29.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:29:31 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 14 Dec 2026 20:29:12 -0300
Message-ID: <20261214232912.1689603-1-ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayBTBmvj9kaD476z@monoceros>
References: <cover.1797215076.git.ldominguezvega@gmail.com> <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com> <ayBTBmvj9kaD476z@monoceros>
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

Hello Uwe,

On Mon, Dec 14, 2026 at 09:38:32PM +0100, Uwe Kleine-König wrote:
> auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
> <linux/mod_devicetable.h> adds several *_device_id more that result in
> unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Right, <linux/auxiliary_bus.h> pulls in <linux/device-id/auxiliary.h>.
Dropped for the next version.

Thanks,
Luis
