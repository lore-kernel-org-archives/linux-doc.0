Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736759;
	b=q248OpqTFMmupU5wr1lbhQPgcKXV2fvyU6toja69Cwrcc/BXcbLi8Jy2Vtyd4ys6RhfR
	 AQUi744Ivvblt1cCihM/Ikvo3QrunSUK9UjOsZt3ttSTYqXO0+sv49/OZsVGKYPrPMSLE
	 UPSyXg/N2R9uLLh9Fg6xdK56a0GZA52M7Szd61U40omaPuX7yY572IYr3o2B2i5tZRytT
	 uJ7mX5Txk7M9rMYRr0ukMaaiHdVIKmIu33ody7pEEtzKMz5aHBnjV8w/N1frk8BYdWrVp
	 5JN/xIW5qXHrtwDuq7vTjX/YVIuJ1sEem9y1z3JcG2cgdyEjC6I2TZ+Q0IMZD+2/bmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
	b=cGNUsx+GKcupWw1W7KJYVhaLV2aAaiQXS14mVwzq/ZqEwqaNT4QEvBYHxIbb41k4SfSa
	 mQmAqpfhPLqXbjVri1LRX35sqngCROWf2asa1+XUSdpekwMlefc2paOeaUrPdekRno7tN
	 scXyQNtyIvZIFeDM9Y64InrE8UCPsFLA7uLqdW53Pra7ZiZSvH61INtB8qb6WCHqTQMWx
	 qvEEo6cXZCQtpyqd7uOolZHGWZFoPOb0D+3CaElri3WX17wLnAKjFwfIJ8IECBF69gQ7b
	 7xANPLMOmwge7PJj2d5SicTOA0zdV9PRhyJ/q//1oLhZgyH7rNqIpqGjKzQYafl+EGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KbeynZK9;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15910606A336
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15910606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KbeynZK9
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f2f2edb19so440083785a.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736758; x=1797341558; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=KbeynZK9IG8FNufbfP7M/Hv9xqRIQ3WuRql0vp5q3ucZ3GcRkrGwLw6/pwzwBui0kC
         DyGw75jvEqDhVZiv8Zr4joghpn7Qno+p4EDKaYlOYWaKYX0eIgsjBUaKSXp1eD7Syp/Y
         vjLHFq3nUsZLo6uP5anb0JXvT/e6dPbUfd4+6gJ1+kAz7/fW6YKuA+waZ+QUhpSzjgbU
         TSRNumN2mjga4aWj4wu2TdPoIchLj0u7sQG8HlOsrZKjhKCB4YKIhHReXsCPFgl/ADkN
         ZqiD2/AkF74iHrGUh9+wYJCWley7BRv+8OoJHqmn2MR7m3N1m7o/W68zugvgq1F+A51x
         Z2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736758; x=1797341558;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Urfk3PbV9aHJAHNnK+58QLWTrXc6gr9NXgTI6qq8Bc=;
        b=vytI6xJ6z6uj7mS5T8CYg/Xynn+NMR8aR85aMEdN92AYgQKDrs++wGD/Ih/byTx02H
         sFPULPPO+CprHGu+5u3gQnrvXul3b8p0iLGdfRRLnz/W47A4nEs8vJZfxF6rdGUr4gZ1
         oQp+CSmng5jDCa4xNUB3v17E7X5uesiCHQWetmDUCinITi57Q7G6XHZvqLTFvUEA2fLX
         2/Px1jeHyih8PBBdryDrHXg/vWvMnyDfSy/AA98oVmcmq/KIjTKNzKVQHUJIzEvSF8S/
         htEmw73kDc5sdNZ6rvBXuDDbLR0LA++7g1rupUSbrcWrAUYfUnKK20vt002pkVSqwXnM
         FsZg==
X-Forwarded-Encrypted: i=1; AL+hErE9p5lgPQb2lmP+BStdYqMw/hvuuYj09sYYlrq65el0voqHNgb2U6Tw8vU6cA8PxyR+0KXiB+/GOyA=@vger.kernel.org
X-Gm-Message-State: APuU4Z95cOoEOT3lhU+vbC6Niw/8q3VqWqE4Y5JycdyRNLiIJPEy346o
	t+PuOqIac4HDEe6Gps6EGlPf+Rb0BNLA0cWWKBo9iWcROpcRbbOW4tcnJXOZ2FdS+20=
X-Gm-Gg: AZFdTZdGk0zmV1BrpPhZ9Rs94oNC+ddxfX71KCq/YO3C00Q5VtpELmZfEL4TK8wwnYI
	o7mS6KUETVQruWzJnJ0VbTnUm8bTu7gupGpQzb82+aSg+f0VtB9pOXnPifnf0ZSz6nZS7uCu13f
	ju/V/3cB6VWQJ7e+zwBcemOpj+G9N1swKMeKVq6xgZmUzbCYiiQ0fP9faR6IYexsytorqdCXunG
	JuWckpImarkuQrNbOpC4JRhPEfAoZx/18QcdQZDrn74ArE7RoDnkDlW7ABvC1LuvG1N6TiFbl9Y
	VWQKuOaAXkdU3tzmvLN02U4/sMloDDjLiXYZrseOPYNxmVFF6S+IvU/Ta1z7sN8uOLBs+ow2zOL
	ZHe9/2cdCQ7EaCsI8hb7mBu0oLIH9CTsFKJF5FhCCXhcdTBZpevrKDl02UeZTgSfrpU4e8CWCSo
	L5tFek5TWMBDxpfNT5PR6pZgCssMy9FRKiqh2xY/ibQN1TNy90N/hBxWibtCSkB0F00nKXSlodg
	uuUWPm4+UFhM6qt/u7XoXFa8CEqh6pRa4EcXfHVgH342SNuFBi+7xx/zXkD5SxQB+1fWDLYme+O
	M0+we2YoWsfXyLp9ATpQUdgLDsktC7Y8/LtlQzTvtSn9B0au9AvxBVxrZrLJb/tWNRg2FvsaFrx
	jy0JTSkeZr0ofudZLky+4i9uyTkHfir8=
X-Received: by 2002:a05:620a:6606:b0:949:6775:470c with SMTP id af79cd13be357-94a8267e33amr1899478385a.9.1796736757851;
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5180a5sm1176045285a.38.2026.12.08.05.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:32:37 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavJ6-00000003PUr-1QBI;
	Tue, 08 Dec 2026 09:32:36 -0400
Date: Tue, 8 Dec 2026 09:32:36 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <20261208133236.GU1074888@ziepe.ca>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
 <20261207161507.GP1074888@ziepe.ca>
 <axfclvint6AYbKTb@FV6GYCPJ69>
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
In-Reply-To: <axfclvint6AYbKTb@FV6GYCPJ69>

On Tue, Dec 08, 2026 at 02:13:03PM +0100, Jiri Pirko wrote:
> Mon, Dec 07, 2026 at 05:15:07PM +0100, jgg@ziepe.ca wrote:
> >On Mon, Dec 07, 2026 at 05:02:30PM +0100, Jiri Pirko wrote:
> >> Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
> >> >On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
> >> >> From: Jiri Pirko <jiri@nvidia.com>
> >> 
> >> [..]
> >> 
> >> >- event-log: firmware TCG2 log (base spec should use a generic TCG2
> >> >  name rather than 'ccel').
> >> 
> >> I renamed "ccel" format to "tcg-event-log"
> >
> >I'm not sure this is fully best, tcg-event-log is a data format
> >
> >but ccel/acpi/dtrm are who created the log, and userspace does need to
> >know that, I think.
> >
> >Maybe tcg-event-logs is a new class and the format is the ccel ?
> 
> Does not sound good to me to have it as class. It is a format of data.
> CCEL/DTRM/etc is then kind of a "profile". Describes what is encoded
> within. I did asked Claude to do a little reasearch in this area, this
> is the result:
> 
> +---------------------+------------------------+-------------------+-----------+
> | Device              | Object                 | Format            | Profile   |
> +=====================+========================+===================+===========+
> | TDX guest           | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | Arm CCA realm       | firmware log, found    | tcg-event-log     | uefi-cc   |
> |                     | through ACPI CCEL      |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, UEFI       | firmware log, from     | tcg-event-log     | pc-client |
> | machine             | ACPI TPM2 or EFI       |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, Power      | firmware log, from     | tcg-event-log     | pc-client |
> | guest               | linux,sml-log          |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | SVSM vTPM, SEV-SNP  | firmware log           | tcg-event-log     | pc-client |
> | guest               |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 1.2             | firmware log, SHA-1    | tcg-event-log-1.2 | pc-client |
> |                     | only                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log, from the TXT | tcg-event-log     | intel-txt |
> | Intel TXT launch    | heap                   |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, after an   | DRTM log               | tcg-event-log     | arm-drtm  |
> | Arm dynamic launch  |                        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> | TPM 2.0, TCG D-RTM  | DRTM log, from the     | tcg-event-log     | tcg-drtm  |
> | platform            | ACPI DRTM table        |                   |           |
> +---------------------+------------------------+-------------------+-----------+
> 
> In future, there may be more formats to come, like tcg-cel-tlv,
> tcg-cel-json and others.
> 
> Note that one profile may be allicable to multiple formats.
> 
> Makes some sense?

I don't mind a 3rd classification enum, can probably use it elsewhere too

Jason
