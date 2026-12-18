Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621362;
	b=0HpCxl8p9yujPeLB/NBdA2DBQUeaIoT/JmcwDr9oqTQEko/74sBhxzwIFVMkc/38s8zh
	 vNCyCd+vmS9uvqR83GDva70l4o+OHQzf/Q9q2U+pghnSDE1ncyMiMjEXLOWEZ469vXIh1
	 8l5S2e1wfoP4+yyre4HelyclZQztFK/NO3UrZKmvd0cS/hSYJHM2NYsT1vPq4THbvbpv9
	 fG6ROaqSVkWAYbe3/ajm5FCgxM8pUc8IDA0Olt7YpUefkGVIh6DmzdCSeI/2kq/odmGZz
	 6DbbqfxdBcF2FKqMPa8q9pfK+vNnytCf/vbpeDYSKy66ER4rrStKXzoQf/P2ZuaWxDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
	b=fSltaC3Zb4lbh5xaHKXOb+zE9yBqOlCOLZ8p5n5hGLyujA70KwbTQ3YXoLJhrQGA+4jZ
	 CFxUVdHuxeMBojz9nTTS3pZRfMGKn7OIYnRQHM1V3U9rY5bW08Mu0QrXjfo1XMgphL+CZ
	 SiLU+YIJ5wh78lFeEebiYU5KslFhgrdFWgwsHFQy7MV4b3XLaC+fSMrnP9AxyTyuqzfuT
	 U1XpxADc8JlFsRRyPCWe5Xb17TTFDj7XNL96qZ7U3Wtchc75jJoVQyEI1VRJHarGR6BJi
	 ro/2dYquAbKsC0bWBNtp8HQfbejLVxIIelBY1EuOP5JE/GpgWBnFDgm6NBqn62mscPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=otXxAygw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E792B606A338
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E792B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=otXxAygw
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55f5dd35dd8so24172431cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621361; cv=none;
        d=google.com; s=arc-20260327;
        b=LiNOAOHqtIXzzxQe2smyi4il9kE7ZunWTxju1+TgPUeXhDOj5IvO7OXMOM4RZ+5dek
         jvx2uUw+hP3/bNdpi1QJsrIbtPTD1zCkKeue8ZEX7S/uVcvVCJYKh7cSxEZxeLRA+Qqa
         xULVxyYLD/keNnV9bjQsvScJO+b1Dg7vMZtO36vFxfo/Xe5vb4Ya5+qk6crAOFUkeVTz
         VW690HTNoXCUoOu8wWAKjie0yqm6ou/RKJH3fg1eK8iTZDunmB2MC+HumlvsjEhy+IVV
         tnAIfcitrWmiubgOrRkwynQzEDY7z65TiY7oXgpzKznM0lriaiOC5+nMLuFDmqSZgR+H
         rvRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        fh=b2+fsUabXpvQ/nkuZqTOA03O55zKSwzECh7pE63fEz8=;
        b=a339MPFC5yEarX80fZs40iJAV2yKLdPXgIyzWs/3LhPJnxbKbbUbaQmG/dsKghmS0/
         nNir9qmcx2qKYpVBBMp1xjSJbD+th1dP2/UeoQuLvVdGvuf6brfLMLMmgvyJnoaFQ6fb
         O3YZl5ydu60JhuMHc0yFDZK/3e8tP1ACraAIHgegLubLndZcqy8Kn7mv/PFWINdK5gk3
         wphRA+jmRWPIhTvY5Hexj9JNK6PBweI+84U2NeNwGm16IY9gqt+knHVBzLrZzBXe1bMb
         ga5ICsDOG1xS6nT0QOSocsa5Bc29Q31wJ5edEyAK69F5WC1VquXnI6KuXDBL+ONUJOFD
         dakA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621361; x=1798226161; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        b=otXxAygwJ/FffjqHU9SDcY1JQy4X4AoYIfAD7uXBUYiq5g23NF5c2pSuPkyuulkBU5
         ESHQxvjA9lJOiprQaQgR5CSb8Bok51QZecuHYXvOxM+/K/djYtImfarVaXAkACpI99lf
         TeujKh0AdqYnBDa45r1ypQWE8IIoP5ZbE6UVMrsv/nOvxvTZNezzrRog49ueq+JZosxL
         ptX2uvjfh5eXQhGuB88X1gNNrNqStNEbcVwVaJoJ2bDu1x8zAo5cuzIli4RrKgJyhWxK
         TXf5iyTH8pBtM19Ajc0JLQe5229psmtN2BQ1ZgYQecPTPe0t4rRXl05wvJN+OsZbna0f
         lnMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621361; x=1798226161;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        b=gta/BsPFcdafGcz7y0mNzGVxUwUVNK+y+S8qBHrky9kRuyjpTg0qj9W7GfTaANlC9S
         u3vj2eMBeoerS3kWGBUHl5cPyiA7hhRuKziyYZWZgwJW/Q+UXQiZISBK4o95gwbhLCjp
         pLRYMXZzwXEKDX6I7NG/yU4NkFfrk7KtofM7/VdqjHnLQVlrAjXEzSnBtgUvBW+onvRN
         r/zXNv9QgJOp7Qf062SJ+lKGBngNXF+odMX8VntK6tVA84Ya7xEDeS/XOQV9K0V735BB
         q47r35At3b8wQPh+/WWXGVBevfu2be6ShqLi6NcCQsNWyeEieHlGfrdY3eaUio5blasz
         dD6g==
X-Forwarded-Encrypted: i=1; AL+hErE2WihQgcEcgbOioRuqP67IhDZ83bMmXRw8ZMcb8Pg5cwogd0MT7Pq540CW7cpuUjYqhWRAC7eh7LM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf+Q+0r3Hz/I2JfV2F5PIKTijRsOZpfyROTjOwXtKAkhp4k7ok
	7Q/dEpIYy/6B4piYzcqCe2GUwxiJ/p2dy0GrzEBCPBIjB4ztwTzq6hXXvmah4rtr+jO7rsTqLdI
	1piPBHt48bwsgHjrG1v8Q/bZVuycilnH8SKTD1SBV
X-Gm-Gg: AZFdTZcusUYxltcSjmqGGFhchFIUgDAVNE/zDwe4ZQdOcTNWD51v8qGN9pSEQuTj60k
	pkW1Nz0DtBp9AZU+Z0u1H4OLaHuCC+ikEptcfASACidmtz4WHmivREYXOm7pYUOeQPYZzpH3NwQ
	zPX6gBLppCW1U8P2eRDBdefAJhd6p4KuvPW9wVnZP/1/1v+jXAYoY/Vm16y5Gn+Oy23iB52p4+D
	r43jFX+dAWHg1M/EDB4oOoL+YA5EcFRXqztKCu+OiRkrxpmSSddsoVUUUAVhCl2EoPjwzzlDJsP
	TcRgiDuA90mHmUfxLTArdYi3oIqW67fQmNt8OUyc1deb1JtmMr6EsdsdQ6A9sc/N7CoKv/nIO97
	UUQ9jPurm3iUwVsfdURe7H6DgS2FJTmx8ka54p6O74RliaE3gMNXgOXtx1Ql2MBZVRumxOnePWY
	SJiAHsbZRAow==
X-Received: by 2002:a05:622a:1ba4:b0:560:2a21:b90c with SMTP id
 d75a77b69052e-5605d04e382mr54971561cf.68.1797621359717; Fri, 18 Dec 2026
 11:15:59 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:58 -0800
X-Gm-Features: Aa3M54olAubw1skv_JHzq9w65hOGo_KUdKCvtSfQGjHS0CiUchRNS1uPKbvxr6I
Message-ID: <CAC0gqY6ND0nk4gDRNWwAaFtoFxP=5_wVkE9SRBM36QLYYoRc5g@mail.gmail.com>
Subject: Re: [PATCH v8 06/42] drm/color-mgmt: Expose drm_get_color_encoding_name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:55 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_encoding_name can be useful to display debug information
> outside drm core. Export it so it could be used for VKMS

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
