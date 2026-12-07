Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667252;
	b=e8Hru6VqP9dX6Zot/daOF7vP29cmauYuI8QlPqxPyB9cWjcY2UQhkG4rjTaEeDjNq4DH
	 og91gCoZ1VETSZO0+vsGaHbdDJT0dS5E7Fzu6T4e/mgo24TCb1m8gyw/vU6FsppRHfWS+
	 5jmC/XLsQV4bKDUnj+JAbgqTZvv21naMAVe+H3l+Quw60eA6t3/ChkziXot6r+NTuj4Xz
	 vxOGOIRavEfdiey/WNsPVH7B8DEUlxxIfwJZwI3V8eOred9RDejoMI89dk3hbUlxK+OR8
	 /UoVnS043ormeWBAeqeu4FPjPxNAPklUvhpzQftQVD23Y1xoRCQ5BCKrk8QKvhBhQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667252;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
	b=LnNMIbktBUGQnfGGqN2mWqLGQLiW0qVikzV+SqtB6iUw29WHuZA/f+UNBVUa3bjiITZA
	 fDzm6AYnD/50YfSfwmyTztQlf5w9vbnBkzSfqHcVBo/5+dw/E18ohHbQJQuD0WT30gy4G
	 gwLI1XtN9zRCzwsjsBlMjO9Zb8263vPEa59JrwFkFdn1xOHqRX/izRZHpugdsYvF8gHhd
	 a+XrYMP4lu/Uf5yB9MNlhhHb9120bzMseDfNUrdwUn/LYd1JGj/YTw43PZGW6bhtJGIrg
	 otFr/It+8RCJReF5/aZc+vjR6CbxJiN57YebApQfjumKfY7TVSl9G4sZA9h6BKR6q4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X24B73qe;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59365606A32F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 18:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59365606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X24B73qe
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-387486ad5abso6366437eec.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:14:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667251; x=1797272051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=sOxPVRLhG/lb55UHPZKUGdtiSmpt+/haaEA8JH00uHWtbgJEggWyqeorSv7GarGyNC
         wY/NvK5wj/YGfwo1IR82zauRZHM6vUQQhHwIoj2C+qfKDywTVFFBmT8MMksV3PGr4I04
         jjRw4VTGPnNbeLELOLJo6qdG416sIQopnnvJQAuzGpTWUzIHaQAff+58rkdzGfUNj+yV
         J2YP4kY1oRsTyzXB63YDAubXatP2G0eeFtyES/PTUnlR8KTl3/FQ9UOOPa9D2psmU/VB
         mgIrPMvTf0KiOWjDTua12NpNRDfB7XfbIMf1WJskoa677plXzbOBrt8z2xXpqWJV4n3y
         Piow==
X-Forwarded-Encrypted: i=1; AL+hErGXE+nRnY/+8Vo5HM4yWk0cZvmL2gW9pEAzymFepaU1lFCMR0wqab+85hsH60XBFjpjMczY+/yMuWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8OOjfCfbjSNNwl79Ripj7PsmwruIo3GZJxOY/URnQZo1cPfAS
	Zan675sRGNI3H5JRKNOv5bSbl5wZy0KnVcUcRMpmVnS3nAxbpCeSghjClhTMheaUZFmeff0eFHN
	6vK31E0e9P7UHew02fzQCkHr9NK/axncxMsciRutc4N6zF2hUrCbeIPVc9fwRPUyX3D4L/LCN1A
	aqpPKvm6Iap1V1zyM+hr8OEz3ye+zFoQghxdBJ0jno0aM/HNb9KlWRTMp0PQQtCBKwEZK8q0+K5
	ns28JgAxgEsitMGjZap
X-Gm-Gg: AZFdTZfo+VfCkBpNe7qBUElff3y6+rAipstNTeKHhdWAJWcXiFA24V8R86yOWtEIjvU
	rCV/NPOsUM1ATJuhax7AgCXw/Tn5oH5gwSDPXsccLtnCGtRP6/jFYOEfCrvPKcOD2bI9MqlphlU
	ZmSm2i+pWEHsT7XlKgg1jLwCUH0T3Xplwg9rbpHn3Cj/vRyuEeW1okgA2+2DE8T4qGBHabSGZJI
	JdytTyAyBp7SNjeibl7+S7xYQv83jXdCMpjFKNMwKeubjBq/SFdR5a3O0I8kECDIGHKG7tVvM1B
	er3FpNeH7WF+A1FhdhpxLcMCWbLPqSgFN0e0zDqtGG5GAzCW/LAMoCjwkZsunDcyRWyJO2OFnnn
	rxK0NFfDY2qj9Zqy4olCw9dlvm9R3PnKmWH0a/2gyltqxmTzXpgGP1MJiE4P9glalMPiSNzaZjp
	7si06j+KBkBI4epuvbIkAHtT5EqFNdssG1HxOagJ7x
X-Received: by 2002:a05:7300:66c7:b0:386:a16d:1bce with SMTP id 5a478bee46e88-3875220f8ebmr11033401eec.36.1796667250984;
        Mon, 07 Dec 2026 10:14:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521f68d4sm1764453eec.21.2026.12.07.10.14.10
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2705798a91.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667249; x=1797272049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQnxPemskPrcVuaeF0V+fxjoWBdrX7sdz6CEzYNXl4=;
        b=X24B73qe+5uIqX5obJqdVw3Xkvjl69PSLu3Cjijb2ZNmGpLq8SKP2vLtw002BBwKjV
         n9jG6hWeUeRQM9EnsK317nFlh8eAn/w6cqR6A/jJAdCh0/6l+xB16kiqID5CD+D59OrA
         T+8bTRL+/7sV6n67EtsYtqjEWQUYnO/ijyjR4=
X-Forwarded-Encrypted: i=1; AL+hErHsu6qfmx77kl4QmZ3mXXh03Bj1ssvGzfUTWHUunWOiyPD2mkiPxoab+dC94ZLgl33+4Okpkjk6tYw=@vger.kernel.org
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001147a91.2.1796667249159;
        Mon, 07 Dec 2026 10:14:09 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10001114a91.2.1796667248661;
        Mon, 07 Dec 2026 10:14:08 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm314111a91.17.2026.12.07.10.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:07 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
Date: Mon,  7 Dec 2026 10:14:05 -0800
Message-ID: <20261207181405.768090-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Tue, 01 Dec 2026 20:40:51 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
> tag enum.
> 
> Recent Raspberry Pi firmware exposes a structured mailbox property
> that returns PMIC ADC readings (voltages, currents and temperatures)
> in binary form[1]. This is required by the upcoming hwmon driver for the
> DA9091 PMIC on Raspberry Pi 5.
> 
> [1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian
