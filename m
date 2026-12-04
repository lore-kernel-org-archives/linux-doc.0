Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399293;
	b=vq+g/i2x3nNWOmkMMxdB3kdZuD71Y0AdggDz+XkaQHeav0sskkjcfRseqDZhPjEsoo5g
	 +TJJY+aPzYEGIQrqxYYtc8UJ2oEnFVBaJrniaeM/sCHvvXlD7WFeijjCyvPfH5mQPrTfI
	 9lrjDYFME13UbVCjXAZOtpYkjpqeG634YxRXKc74NcfPS9VQAo6vC6UYQB/2qdrUGP+fc
	 KGT5lr5JDX2MXlTcIS91vzgO16jmZiT+k/yZfBQ6pbWQ+gdRLMzwhvfF+hAEZP8uQUPST
	 F33X3j9JMXMr2i6q3DmyLjfe7Kibzs11GxPb660YJGGEmhG7m1Z+MkBzs8sEBemNLYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
	b=o+CAVzsiBgTpdGpyHa0AO9AiRBv3+GYKh7ueTOUYPClyQpo3SWGNbgCDVaacv9w7VKrN
	 d78oyc4JuJNVFvXxfTxy9kRW645j04KggYrQT6BMiod0IyItaruO2rLLTpiD6/5BhX4SU
	 yn5Qz62qXQBTqlQ4B1AzrvC8S6Ru3C2bpjT67h9AamACHbDi3z0CbnFnYc+WRDekOHWX5
	 hUgwhGvVTPruHuDA1oZOXG0//wz/kCWMxjaMOa7oUsKwBZbN0DWQ/dHvyXNHXFalQejKf
	 jSrwxw+SmUvzyI4+IPu9HecWjHy19K9BqCXIdPG+ITB1qUQ/BBxhPi1HdMH9Dwx5d6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBW1sA3R;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EC6606A32F
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 15:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EC6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBW1sA3R
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1455365eec.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=dBW1sA3R2g3xgf/uODBE/ymvfUPLJ5uBRoaIsignVkK14FvxwcowHol8fF1L+dxf+Z
         IOiy8COjJoqvHFpUmfnvuvhhMkTKosGeXMv5CJhjnikdtuSvRKcQz3L4IFoARB1oIBmi
         fFrv7dyH0LxjKuyQVCYrbcWGtu4MhorpSQHZJ8ny+FKoCm9yjcTpOqrmCHbvcE3l7P3E
         FFz9TP67BiPu/4FfgLBLpmPdFwsPYmumvOaJF1ldk+W6kRAlOQewdBj+vZkBjWz4o/RS
         jSJfNfuf7cYbOp9WJ1bd/2Hfu3amOmjyuQuRrSozdqlWQVv3Fr9bRm6Px4wZQ3by8WLV
         r9Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=WBdWmSxdfoy85QyLMo7w+uxVwanNrhvJ73wosYIH/RMqyAn7PLBYTlUFGsJFSXIgez
         2bU/E59kU6hjAKzrbgrcBy4CcufR0fvSHSTbQZNQvlPyiP27AwY6SXmbVcunDUimu2TT
         TcgkoePOrOzhalqebdS0qcI2D+/e8Z0aJfQvBMgG7FXVVI9x9yVBoI2HM0+Fgsjr9NSF
         f863hrR/xFP5lAA7sAa6LubHbFT7waWBMHeFpBQUP9FgpbJi5qRr1yBWqfzFJIyqU/hL
         55J6Fk8aH4gimFvsRg0AEI+cngiOFaf88zehUXUXNcjPBPtmzOVT5ozi0DGJopyvLBrb
         PgjA==
X-Forwarded-Encrypted: i=1; AL+hErE6+X+tZj9yuhakT4uMq3g4q3f2RWlv6n/qN+iUCICVxxIT7OxjIYIIdGd58XCHGorVNOZudvPQz8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwXa8Br4WndCesQ/9KB2s26QLfUcO05IB4eOmieMxvXGQxbpFI
	EhQ7+RxU5s6ONA1JFxTLypxS5EdU03HhmX1x4gb2D/BGWsJZDbCcxTxAzRgJB/Vid9ct1Fk30Bg
	d5a7zkRdv1HcItpjPgFZVH3vwYw==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran
