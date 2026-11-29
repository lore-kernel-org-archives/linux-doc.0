Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957787;
	b=VjivtoZSs/QoHN+xA4acK4bVSgxtwyjVEYqElB9J+CpRY5zC+vE58wg3Lbgnqy9tfTL3
	 WW6u2jW8pEA/Z1hpVVmOn/vKpbhvkPUEWsAr9gsvOlhNLXLpkSGmxfp/+pv3eC+zQY7Rn
	 01ONgoLuVtb8uXAa8b4iOFmC2lFMaoHU3RNJU7MXDEHUwVfUJeBHllENDYlmDzDp4PbdY
	 qoqX82lMP425DNcXknbhIXPcn1wCo4UPUMD5oQs5nhJQMYlf16oJYgia7ov7FLkEJ/SCI
	 +wPjIT/zThztHfZbRVGL9YcvTAoXl5YcTy6qYQzXGGqFApmYWbi+XRusz7EDHOHk+3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bKMEuAjNhqmep2ekXQH/rhQtFcUjmddYbvox6sdXOnU=;
	b=hOE53HuLexM+vPn3x2YtjTvncFA2HrlX9bfkDoWdNrLCpgsramyHSLbBk9xwxhMYITjg
	 //H7fekXQsPOEUVcxUPNyQlcGVvrveLfKprpFqf4EXorIvh7e2Vg9uoChvAfulzXTrqNW
	 zHDZE8NH6kaYyTee8Cuf6MNGEP9pQniWCl5k1I1wDL0UP5OmNNLGJ53gcYibpRRnugi/N
	 2vYNN5wS0vWi9OZ5sDP8CAm1gNeS5EDRVJog0vm/HtD18VvMxHpU/KH97l/ZuzuNKWGaK
	 StcasnveyZ67qk59Cc1iVTvzbs/1e9x45yv9KxYSpf1lfEBtbTsY7/8YABgQC/hPLZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbzBvCjg;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82683606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 13:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82683606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbzBvCjg
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4911df1e196so5109992fac.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 05:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957786; x=1796562586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKMEuAjNhqmep2ekXQH/rhQtFcUjmddYbvox6sdXOnU=;
        b=EbzBvCjgarMH4YjvNuRo/czJpDcbrN3EFZYb3LEAvWqd5efnNkBzlWR2+8/jvGcJi7
         TZcPeYwYs3njAyhARazgU6svO0Hn0sYm9xNvyDl5zKR2QFtkriFu34VZ09BjjNjMmZKr
         Fop9O9nE3jMobLNsCzLb7flUCRSSv2eNMp7Vt8cxZGdPSqKZjJo0VKaIHVipsUia+9KH
         9UWLpqC+z5CpCm3pAUaZM/YPQuSyezyq8TgzjPic3EHb98gciXgeYe9Oi8zVDEnJKZd9
         CSaE8DxZfPTqcgfIdjKEwv92LAanvlNXTp4PvaOUFi30vQUlda02Dia2UPr5UJtyUzX8
         YU8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957786; x=1796562586;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKMEuAjNhqmep2ekXQH/rhQtFcUjmddYbvox6sdXOnU=;
        b=gOpZ2DCOAnBzwyEIg+e8WRvNKOWM9P6qkcBNKGlpM7ARe3mkO9M14cVeVl53CNcWAg
         qocvhNOF+RbQLmJu3UTEfzSwfHqvHWQ1y0yFSVUDX9tPjnpK6bIKjE7J3M+HW65J5IuR
         zmLa9PJ8ubhQ5e7Ht/pKokvWX915F09faCmlcPHw/0+kcp5FvsXt/UU9Wn2+y3XJ+QnL
         rbOctGx7G+yUJUyAKSu3Wqak6HdXYwDhGFikXL4bXvO3JilHO0NbIE6S385i+64vS52s
         2YPi2Eorp2+KaLurl4vwfZoSEI/I8SbSKttmmuQjIlzAFmK6eWG7oO5jFdeuexy6yOAK
         tXJQ==
X-Forwarded-Encrypted: i=1; AL+hErEO5dzcS908qrjhqLZg7Cq2vRZu3qix+yPaNjrUmxHBWVVxDLcK6nbe+/HUTLbNZFeg2fMuT7AwYKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RElhx3Go8qwLOtbPBJj7k3Tjmx1zkm3yOPNj/x5bxb01h9TKo
	OKPFQSP8hQD6c+hG+7v7poArkvyauJNakRYTnY8EwR4kf9QghLi0s4MEMcrrvw==
X-Gm-Gg: AZFdTZf+WjtfdRok0L/yBAN4XiWIzrO1fsyzhT7FiT4P6Q3RzVKwYiXSnrUhgnu1wbQ
	VBXVznA8gwCJ3R/Zcl5AsLfOnvZs3L6Qq+lPXiR4YiKOvckRqJNukbMKmuVSaeqvinLyN9CBLxz
	4RkI467vJBDjZ2gN+1J1xCpmkWoUZGAerB3Pvhd2kdUP/iQa6nkWlClIvFpNMMk06o1QJiznfMH
	SqCw1D6iXD+bVw4tg8m2YYE2NxHa6S4RO561woygT1QjWmQgMcCOoEnuxa+rKkRD5yHgKt/loO0
	Q74UYfCh7Pd19mfRfh/5b4IHQHrQBbWKJpm0UDP3dCUhTaxzlHTDxaAwEyC755uOG0lwE0sS33l
	iqG3qUc/vtzYdrzarUFz9V9OjnL50aD8g6B+jlC3WyxXhcrs8L3Lat+vdoVj/xLricD9LF6lJhy
	KELSeFuN9G7pRo13Uyo54PnOjXh29Hkb78cKjqBdyWSzaWm0MRRmjfb4Mzi4RbOGzce6G9ivmij
	34aFNXgYNpcKGoam95kJNeDgWr87fI8f37duMWsEIJ/RIgL+k4APL1HtDt/RqkimfqZlPt4aql4
	sWz6WCdb148/QMe17PWmW3wp0Ye5odHOwQ9COhQ+XMpxijRS63I=
X-Received: by 2002:a05:701b:2604:b0:1b5:49da:b93e with SMTP id a92af1059eb24-1b5568bc648mr29469875c88.26.1795957330292;
        Sun, 29 Nov 2026 05:02:10 -0800 (PST)
Received: from [198.18.0.1] (104.194.78.75.16clouds.com. [104.194.78.75])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm16910802c88.7.2026.11.29.05.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:02:09 -0800 (PST)
Message-ID: <3d184aab-4bf9-42cc-89a6-25f27e8ddcc1@gmail.com>
Date: Sun, 29 Nov 2026 21:02:03 +0800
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
Subject: Re: [PATCH v4 0/9] docs/zh_CN: align translation paths and update
 guides
To: Dongliang Mu <dzm91@hust.edu.cn>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Weijie Yuan <wy@wyuan.org>,
 Chen-Yu Yeh <chenyou910331@gmail.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261128064916.3481435-1-dzm91@hust.edu.cn>
From: Alex Shi <seakeel@gmail.com>
Content-Language: en-US
In-Reply-To: <20261128064916.3481435-1-dzm91@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Applied, thanks!

On 2026/11/28 14:49, Dongliang Mu wrote:
> Several Chinese translations are no longer at the same relative paths as
> their English originals, and some Original fields are stale. This series
> moves the translations to matching paths, adjusts their indexes, and
> removes stale Original fields. It also updates selected translations to
> newer English commits.
>
> v3->v4:
> - Rebase onto docs-next and retain the translated process/changes.rst
>    in the reorganized process index.
> - Add Yanteng Si's Reviewed-by tag to all nine patches.
>
> v2->v3:
> - Remove unused top-level labels from the translated V4L driver index,
>    process index, and magic-number guide.
> - Update the zh_TW admin-guide README reference to the relocated zh_CN
>    GDB debugging guide.
>
> v1->v2:
> - Drop the unused top-level readme_zh label from the translated
>    admin-guide README.
>
> Dongliang Mu (9):
>    docs/zh_CN: update admin-guide/index.rst translation
>    docs/zh_CN: update admin-guide/README.rst translation
>    docs/zh_CN: add media administrator guide translations
>    docs/zh_CN: reorganize process debugging guides
>    docs/zh_CN: update magic-number to match upstream
>    docs/zh_CN: reorganize media driver API translations
>    docs/zh_CN: move GFS2 translations into filesystems/gfs2
>    docs/zh_CN: update networking/xfrm/xfrm_proc.rst translation
>    docs/zh_CN: remove stale Original fields from SCSI and IPE
>      translations
>
>   .../translations/zh_CN/admin-guide/README.rst |  87 +-
>   .../translations/zh_CN/admin-guide/index.rst  |  12 +-
>   .../zh_CN/admin-guide/media/index.rst         |  54 +
>   .../zh_CN/admin-guide/media/omap3isp.rst      |  95 ++
>   .../zh_CN/admin-guide/media/v4l-drivers.rst   |  42 +
>   .../translations/zh_CN/dev-tools/index.rst    |  37 +-
>   .../translations/zh_CN/driver-api/index.rst   | 232 +++--
>   .../zh_CN/driver-api/media/index.rst          |  52 +
>   .../zh_CN/driver-api/media/v4l2-core.rst      |  36 +
>   .../zh_CN/driver-api/media/v4l2-dev.rst       | 286 ++++++
>   .../zh_CN/driver-api/media/v4l2-device.rst    | 127 +++
>   .../zh_CN/driver-api/media/v4l2-event.rst     | 124 +++
>   .../zh_CN/driver-api/media/v4l2-fh.rst        | 123 +++
>   .../zh_CN/driver-api/media/v4l2-intro.rst     |  75 ++
>   .../zh_CN/driver-api/media/v4l2-subdev.rst    | 491 +++++++++
>   .../{gfs2-glocks.rst => gfs2/glocks.rst}      |   4 +-
>   .../filesystems/{gfs2.rst => gfs2/index.rst}  |  18 +-
>   .../{gfs2-uevents.rst => gfs2/uevents.rst}    |   4 +-
>   .../translations/zh_CN/filesystems/index.rst  | 112 +-
>   .../translations/zh_CN/networking/index.rst   | 238 +++--
>   .../zh_CN/networking/xfrm/index.rst           |  20 +
>   .../zh_CN/networking/{ => xfrm}/xfrm_proc.rst |   4 +-
>   .../zh_CN/process/applying-patches.rst        |   2 +
>   .../debugging}/gdb-kernel-debugging.rst       |  15 +-
>   .../zh_CN/process/debugging/index.rst         |  62 ++
>   .../translations/zh_CN/process/index.rst      | 109 +-
>   .../translations/zh_CN/scsi/wd719x.rst        |   2 -
>   .../translations/zh_CN/security/ipe.rst       |   2 -
>   .../translations/zh_CN/staging/index.rst      |   6 +-
>   .../{process => staging}/magic-number.rst     |  33 +-
>   .../zh_CN/video4linux/omap3isp.txt            | 277 -----
>   .../zh_CN/video4linux/v4l2-framework.txt      | 958 ------------------
>   .../translations/zh_TW/admin-guide/README.rst |   2 +-
>   33 files changed, 2127 insertions(+), 1614 deletions(-)
>   create mode 100644 Documentation/translations/zh_CN/admin-guide/media/index.rst
>   create mode 100644 Documentation/translations/zh_CN/admin-guide/media/omap3isp.rst
>   create mode 100644 Documentation/translations/zh_CN/admin-guide/media/v4l-drivers.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/index.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-core.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-dev.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-device.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-event.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-fh.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-intro.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-subdev.rst
>   rename Documentation/translations/zh_CN/filesystems/{gfs2-glocks.rst => gfs2/glocks.rst} (99%)
>   rename Documentation/translations/zh_CN/filesystems/{gfs2.rst => gfs2/index.rst} (93%)
>   rename Documentation/translations/zh_CN/filesystems/{gfs2-uevents.rst => gfs2/uevents.rst} (97%)
>   create mode 100644 Documentation/translations/zh_CN/networking/xfrm/index.rst
>   rename Documentation/translations/zh_CN/networking/{ => xfrm}/xfrm_proc.rst (96%)
>   rename Documentation/translations/zh_CN/{dev-tools => process/debugging}/gdb-kernel-debugging.rst (93%)
>   create mode 100644 Documentation/translations/zh_CN/process/debugging/index.rst
>   rename Documentation/translations/zh_CN/{process => staging}/magic-number.rst (58%)
>   delete mode 100644 Documentation/translations/zh_CN/video4linux/omap3isp.txt
>   delete mode 100644 Documentation/translations/zh_CN/video4linux/v4l2-framework.txt
>

