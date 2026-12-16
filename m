Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409440;
	b=Hak7mxVERHZTYpOxt4b41UoHh9Fg69jK4EIJomtVH/k3PNJNPq3hZp6By/nIeGWukpob
	 KRibkkCAh65P60vpHyCxzj4gTJVV1S3ey/tcmF+KOADUO9P0bybpf+PU5nkawDSkZ6xrl
	 D5NSILToMjH15fIai8TpAzu1OoE2Q/tp2/4+DXa8Y/WjKFgc9jdpuJjzJIiF3iYH2WEP9
	 t7Ggdl4xe6+/F019lgEx2ZIgGVjCQLqeoTRxt7ROSc/UKY3ma8SGZOCxNK4NPKosUIOfi
	 o7t3DjLprG4CBIWXLohNog9iL1qQT7WLGbKRON3qUbmrn+XWnmusYPxbspTxscYaWwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
	b=oceDjvrEXt9xZfOqwvRpH/Vuf+8JDjTQBIwIZ7EteMC8gb3We30JGxbxKOQg4dvJ7yzg
	 4pt1ZSvHFcCdeduwoqYBRFKVBFjLgB550pUaZ3y8r7C2gEBvPGbjzfVsrcs8qVldmKU0P
	 Srv01K8pk8Km7pIHpCoo+hte6TjKvW6KBiHFBPIvmX8/H/3wlAjVLRjd5niica1dyPKTV
	 3RvBqsDJQ/Lhby8IFgi+RFI8XdbRgQRNNXuBSd+65gOX02QBDrt2duCDaaKiiR8s6M3Li
	 mchefUxcW44hJZA9sFONjU8c6tkft3v2iF22pTFmZd1Y3BudyK9cxMOIsb4cMNqpHZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2FwkY3X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F338606A320
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F338606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2FwkY3X
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so1930999a12.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:24:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409439; cv=none;
        d=google.com; s=arc-20260327;
        b=ZPBgvD9tXyWCmel5CVT3f6pCRQN0PhgyQI0z1PYIsBB/w/6L2GAmmYZochrLNBevqO
         H6CL/GazusJdNjneHw4fg2FopF6PqVVFsXVU0LJci0HTq7pNSE36SxnYWO9etcwwbEB/
         n2gz4gQsTujrenzm+6shFYb+5JVesejRWFgRMOCelLH9Vsy41KhCWnjK/ZI7YwY5AN4I
         hLeVmOop1/Tjizf6oa6m7fMSa0JGyebmH8x8dS8zjWqhmUymBlk1vhmxvEAjdFhE4sq2
         lMu62A6LPQ6qW6WEsOLgwn592lhM8CgRdPcVDK0W3yWYoiq9EHMM5P/yTuzdfCE5vbJA
         HNJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
        fh=jCxyLbfvL4IkMNrw2qp1k5p7wuEG3Hmchfk1tO50Nhk=;
        b=B6dw7WQsjSVpvOJW69s7VfMMds/XBpDnhWCpLqUlHa1Xn/Bc/vFVPUEmlM6d9Qrj2q
         Sb8QlFRVIBuSyZ20TCxXM5iW0hPepHrUynl/ZZOBV03Vua6Nz9WbaZDYx4cBNPBdrL9h
         R0CfXbr+iD7hXvH3yew5mlFo8r3ZQsAnMZ1d1PQNjPduMUjm6JhxnqrbCfkRIkz7XXl+
         tlHECPp+a9jtKVm88aupp1HPcHT2mo1aBizjiVoA26XnVeVPAwRiQW94s0X6PZzs3zna
         kWwEdVGWm2dfaA+SjY5B+i6c/AiOizqoRZ9R20/FgRByGuN/yPTUpsIli2ejkNi4gZuI
         Jenw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409439; x=1798014239; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
        b=O2FwkY3X9jv45RF43PlxSZNtTn5+00QmQwcuEd7TJPUcJDavA1KIEoho1FtSU5OG1Y
         oqdcBNPI5T/jTJD7qMXgXe6Y1tyKL44dcefsdzDsQEIjyE3qcEMbPuZA5WgjR3TjYYk9
         Nvts0JXKqov1avm00E00oH9PLrbzSobg0986fAzuI88GmMtABEJMwS18gNO09tmlzAwA
         KSyztwoHU41HnDcjrX6gZOQq+LMpf5RxWGyepS2Q1Tsl2mVbsynQPiMZx1DZSM0goMlM
         1EW7ndR6r9SWJR7CfS78DPJ8LClkpfdc+ePz38fzuZ2f2mLl90/57KjUkB8KQfb7wKm0
         5tyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409439; x=1798014239;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BHE/30RCg4bYzMCjH9BfnMEFESD/LKXvp4r/27UM+BM=;
        b=i97HGmoORk4RceRAFNsBtpTEd75OiOBl5hY6XOdaDIYaPkcxuyT0pwk8j+98MrSQaP
         CtZFZDYiym8whe0IK1QWdBbJDhmGP/MWbcJKKAVI3FDCmEjbtLmiAgHMnCSHScxR6I1B
         PNBC80R/eo4ATZMO2J8UEpmrWEHeL2Rkoc2XDr8NlLYZ0BFF5UjNNeuaXYn0S2OYXvzG
         dJOK4ovdtW5XWnGaOP1ciOodAIGqgCzBvE1ENiy+NrLe9p3n+wc48C0Ym6vDWKB2jciU
         fsUPnR0VQ5lfOZWTcSnbUnCK60ZHR9/w9NrJng+RhBLL9ZRG72hk0Ueu8OXgFxwnAYXc
         podA==
X-Forwarded-Encrypted: i=1; AL+hErHQEPSZsONpkdANxufKNTtzAcHlwtMASkleU6r6btDpT0mLUQ8SV8NjpwOCtxFv6b7rSXdnrzdjhE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2hoqcRGAt0MYn4/Wdf1k67Mzv4i8tSXs+6YX7B/PDboUKNiSi
	z2Lz+GEcSjfCPJDMR83MHwb3x3fA0B6qwHGW1nxZJvoRr1Be9q5A/sU41ER5gKdisi+u/asyO72
	Zv+9yNZXYVz+GUgrWIWBpcCvCHGNlhdE=
X-Gm-Gg: AZFdTZc/f7dYNvJUsEv/Yi1B2Ck4XGG7/VLOwzot+5NJWGls0/83T47b+OYYr5TZ9Qv
	WgP1AhVtnQvs0hpfVll6tAzpYswxFFcYIOv3C+GmvZ94tHuAtNEAdl4q7+WNuTXxGUhD2ypyCjc
	TkAh95VzEB7J0r96CDEcpj/IbIMqFdRNwgAS/C6oCW64wcYSXwx5ghoVNjkH3EEplWdfGQGjz0j
	zPNQFDd0uNJ++Nrid4ssMxaqPY0jwu03LMnHsM3V/7i5ybtbutfECCwP8zYlCHqFPJta6b29Gux
	qswhzNHM9mg9VxP/0ffo4BWgnoZ0TenByNqPzpbCU4pDuD9zZW3x6SdGFszgD//R0bGU/Xh7EP1
	b9o/RUa3jvNQNSDr1TRYBcgnqfEOVIKbO4b0fTKDNWdNI5mBjJK5Q4z8s
X-Received: by 2002:a05:6402:42c8:b0:6c6:fc88:7613 with SMTP id
 4fb4d7f45d1cf-6c96284624dmr887180a12.42.1797409438505; Wed, 16 Dec 2026
 00:23:58 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221920.147435-1-killallthehumans@gmail.com>
 <3b82aae9-2fec-4816-84e7-2d16895d58fc@roeck-us.net> <CAMXKxQA6Qq2YeeXsyGm7Z+V0=vuvcy0NSk1f5U=xACg3xeXcMA@mail.gmail.com>
In-Reply-To: <CAMXKxQA6Qq2YeeXsyGm7Z+V0=vuvcy0NSk1f5U=xACg3xeXcMA@mail.gmail.com>
From: Darren Horrocks <killallthehumans@gmail.com>
Date: Wed, 16 Dec 2026 08:23:46 +0000
X-Gm-Features: Aa3M54oUQ2jgJP0aJ8Mv1VC1A7O36Mgi3Ax-AdT7qxpzl2nf9jRfKMwqqX0Ws7E
Message-ID: <CAMXKxQDbFcBxziyfPGNnFH2g7winuQYgar=sRof3CT7tdWS5DQ@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with NCT6687D
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I am a real person.

What's the problem with the patch?


On Wed, 16 Dec 2026 at 08:17, Darren Horrocks
<killallthehumans@gmail.com> wrote:
>
> I am a real person?
>
> On Wed, 16 Dec 2026, 06:09 Guenter Roeck, <linux@roeck-us.net> wrote:
>>
>> On Tue, Dec 15, 2026 at 10:19:20PM +0000, bizzehdee wrote:
>> > MSI boards with an NCT6687D (customer IDs 0x200, 0x201 and 0x207) report
>> > their fans and duty cycles through nct6683, but the duty cycles are
>> > read-only. These boards control fans 1-8 through the same registers that
>> > the driver already uses for the CPU and pump fans of the NCT6687D-R: the
>> > manual mode bits at 0xa00, the duty cycle commands at 0xa28-0xa2f, and
>> > the configuration phase handshake through 0xa01 and 0xcf8.
>> >
>> > The out-of-tree nct6687 driver has controlled the fans of these boards
>> > through these registers for several years.
>> >
>> > Enable fan control on the fan outputs of these boards, so that
>> > pwmN_enable and pwmN become writable for pwm1 to pwm8, with the behaviour
>> > already documented for the NCT6687D-R: pwmN is only writable in manual
>> > mode, and fans set to manual mode through the driver return to automatic
>> > mode when it is unloaded and to manual mode on resume.
>> >
>> > Link: https://github.com/Fred78290/nct6687d
>> > Signed-off-by: bizzehdee <killallthehumans@gmail.com>
>>
>> I can only accept patches from real persons, sorry.
>>
>> Guenter
