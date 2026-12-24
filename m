Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072248;
	b=1M2V3ESEfhV0QS8DiVCK522EtXpUwmM5BftqtDWM1Ls4ZwfZ9dW/udFMl5lOBKxooEtf
	 5ziWhEzNGlifh2YOY1+hO4b7MlBwGt6zQsdbEC8wIFHpgUhPs8vhL3vxhyX7Lohia/Usc
	 8e6kbaClWnU23eH8+QFPxuBrKYy6QzLWrddWr67IqdJV0TXtkLpseE+Jf0+zdO39O1eCI
	 JqR3kQEDb53rGuUhZkBeOr8iDP1TZF4QS/0vjtWr2jzXg7CIvcTtwNGB3Qlb+jEq4N2Sq
	 ucbKY+iSoVewaLZVXi/IFDO22GHk0YGhiSdNY1zUBw29xrrXrXTNz81qUj7Pv9dJyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
	b=v4ri9p8Q6bzLSDoUDc2INHlEFa/d6a6g7Ycvm+NvZmgdUj5u8GSuqV3NkUuZgIxMFPKP
	 SmvqETLGj7q/V+miJgVF3UKEwZXkKJgdt1wrIMO87WwiN5ZGNAyqS1HCTd12qfXpqc6M0
	 ALjbgw8K3pV7T9PpVQU/IpMKDOy4IH3ItLupDvy6QxsoBp1TbDbJPZrPfGhly6PLIcp70
	 5d1rVWiQ70pJ0WlrV+uNmEKa9t7aTrRnvU9bMScQ4H9UR6wW2rTdY4dLmGMLvwOEMFjQE
	 vGDnAK4B36WMqkn6wLnqO6H+m2MXNjEoqdYhnU4iBq4R7uBQFyT2pl48O2lPu+gBJ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lltDBE0R;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B21606A333
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 00:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lltDBE0R
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso23021035e9.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 16:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798072246; x=1798677046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
        b=lltDBE0RCdaWUvvVHNHzDs7+eCfik2A3pc9YjaTlWgleHR27nD69RYD/nzwn9icfTC
         fIAI20UqIa20QM/fq90ImIbPmda1I/lP+4vND3v9ZjeqGf1NEv+elOUGvQH8zs0Rx9Fe
         HdT+0DGlF9mjT0WBlQmiBUke8Ly0S7n8FWe8typPZjO48PGl6lobwaMUS1GoQitNbxhL
         PsnUHbGxKojYkIiUXeCpTLtau73Pz7DYGJl5xEEe1Y1YEGyRVi8uB5M0cAsYmpc9MTTb
         7txzTQP2Qib5nyC1WWOZWqxfqLiECbNWdsdw4u/QDT6vIqjPYS2WqbTEA2ea+wns95f0
         nJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072246; x=1798677046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
        b=Gr7DWnN53E8ZI/VU9eImvC//3hAx6LOdV/dnqgken54KwV3KdhIGJlwwk9lh0P3krD
         xmScEoeGoFsyBzxWhs/6x1qOfYYVX/KO4LucpuGzABECyN2cNpP+Pj/pOGDThSUqSHV3
         BVv8Bj6r7gYFKtEqgdtTQdhqzQ2o8BT4mVzXikfvaGOkiDWOkXGGc6AzgJkXNNwn8rPr
         7tPWyYZrCVDFbWEcaIywNOQe3NTuzCGqweQ20//KthFN4E26WVJ5PViRcbtty4O3FBFd
         HEZ9YpnqZlyP0SAdyPhwoHXvfNxCsn+ZkPRO7zenzQ04kwsdOyqbC3sPv+cvR8sSLWh4
         BxKg==
X-Forwarded-Encrypted: i=1; AL+hErEhvSvMfGQSf23+ktxENQRzcnxEMH4SM9qHgg533kFULvkyIildp8xqLp2Kz2/I/6/Y2Q2pDWQTRbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFitXtUOQgk2M8IW1vVIPL36zghM2vaCNwje2YwYdb6S8TIJmLe
	MbStt2uu2VXvEXGJWLnLA4YBAFIB0gsK2nznRKBtKXx3UjKpdLN7sDIU
X-Gm-Gg: AZFdTZfO2Lyof7Zx9N1vgsXvBFkgG2NMCKjBugC5Pen0SJ9MigZDb9bM02CS/2ettfk
	2YdkSDPeBAKR/DnhJ7wU4+j7ZQWiC23Y7D5OAe3NdPK3liwp086nEoGr59bFKC2oHXfez1h062l
	FTobI4CBa0SSnVj7LyC7j5WcHKRNUhSWqE0DBIobhJoPx0TgommOiFS6SkNX/mugstL8t5s5pMI
	Fa24PYosQO3kOQvKnDiTqud+1mH84QofmLKeIIBX/+AiC1rWvKRdPpl7SF4/V6mKH0vp0LPqSLx
	RRf/DnKSio479TxfIE9QkRguAbM0sv4NLnfc3/2hNt2JsGlKqdaVTprvW9KknrbmzNc5xffzb9m
	ZK4al8wegZ9HCm2IWhd/MgeijEBQlAk5JFzGo/3voNQqGif6EctGkNca1Y6GtT2/vuSeqxDd+P3
	o8T2qDoL4hdXc5vfJ2RRnpciLwokhV6w6xbDBupeIXLq/BrMfI8oo4bppd6/FmKQ09C0L8vlHwp
	saAX9ZKgNOH06/KX4slGSOs6N5GOed7FEWXOfV4Ln+EMd11qpWE7SN9rf9VLfyC+fHsre82LTum
	+MkXupMKz87JV1vr5p5t8PuFcTVWzdYdmF7WodGK8oIYVkPjD+MYgdJptcPR5S8nwL78vtSURrG
	lopuerbWBzzlpAMNtQxYmllyIhaecaEk40l/LIyhhal0najYTHOdZEUH1IZfuWaIjJ0YXs5bYsv
	jZLC68Twk=
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id 5b1f17b1804b1-4bdd50c4597mr87964075e9.28.1798072246101;
        Wed, 23 Dec 2026 16:30:46 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm34172706f8f.57.2026.12.23.16.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:30:44 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 24 Dec 2026 01:30:42 +0100
Message-ID: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224000739.19686-1-punnaysharma805@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com> <20261224000739.19686-1-punnaysharma805@gmail.com>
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

Hi Punnay,

On Thu, 2026-12-24 at 05:37 +0530, Punnay Sharma wrote:
> Your own test is a better reason: you wrote 0 in balanced, and it worked
> after switching to custom, without another write. So something like this
> would work:
>
>   Do not gate writes on the thermal mode: the EC retains the switch
>   across profile changes, so a value written in another profile takes
>   effect once custom is active on AC power.

Agreed, I will use that in v3 and drop both old reasons. I will keep it
scoped to the sequence we both tested (0 written in balanced, then a
switch to custom on AC), since I have not tested writing on battery and
then plugging in AC.

> I tested your v2 with Rong's 2 changes on my LOQ 15IRX10, in custom and
> balanced on AC power.

Thanks for confirming the same behavior on your LOQ 15IRX10. May I add
your Tested-by to v3, noting that Fan Test Data was ignored for the
test?

> 1. If a fan is tunable, the switch is hidden without reading it. When it
>    is still on, for example from another tool, pwm1_enable reads 2 and
>    the driver never turns it off. Did you leave this out on purpose? I
>    think a dev_warn() at bind would be enough.

Giving per-channel control precedence and leaving firmware state
untouched were deliberate, as another tool may have enabled the switch.
I had not considered a bind-time warning. Adding a dev_warn() at
registration when per-channel control hides the switch and it reads as
on (without clearing it, and ignoring read failures) makes sense, and I
will update the documentation to note it.

> 2. On the Legion Go S (QCCN17WW), writing 2 also sets an EC bit called
>    CMFT, no matter which thermal mode is active. In the DSDT, only 2
>    other places set it: Fan_Set_Table, and _Q27 when it changes the mode
>    to custom. So maybe the EC starts using the custom table in another
>    mode after that. Derek, do you know what this bit does?

I will leave this one to Derek. For comparison, LZCN45WW has no field
named CMFT in its tables, and its Full Speed setter only writes the
switch bit.

> Could you also upload the DSDT and SSDT tables of your LZCN45WW? I only
> have LZCN32WW, which is older.

Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
without the MSDM table.

I will wait a day or two for feedback on the warning and CMFT, test the
warning on the 82XW, and send v3.

Note: AI assistants helped review the code and ACPI tables and draft
this reply; I reviewed it before sending.

Thanks,
Vladyslav
