Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413643;
	b=S0y3ebSJ9n6wcwQ4GK9+2rz3H7nSdZotcd+b9jvMvrpe4rQs51YyCjeaYXMtO7Tj4+iY
	 H2/AjH4tggm1loRoicyp8T1qq859UYNm1IfUHRDlkljMNJ0Z8cFSjZmW/5StbeNjvtf6C
	 zPaz3t3PgUmNBgN4BFnSvpDfGBbl8TZXB0ggVHKpQOd+jv1zacMKttIqMy/uEIRHVveDf
	 ZL+nYrdvhwDrdh2NNplRiiob3TNJfTINa+k2//GMNnuWwXOiF8Xdd0skfGBSJnOnWX3v4
	 gBi/JzvInZZHQAgLa5X+OWcz23N8xSP5NijHFihFIFnApexfa/jAyYD/U/lb74GkuSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
	b=XwmAx+PwVDWdTfagUg/FZpGSg+cNjbMGT6FkjSzUnbSqIgBlXNjhRTIA3XwsxGIeQm2K
	 YVpsA4gJ24LpyeRGicMdvXb4ByKmg8xQ8blrhmBc9brEpv0RfYpBtz3XSWZFVk4gUIFhb
	 A9dGmtRA6u2s2NEbKGO+MYttFMCT3ANf6EbCXLOMs89J88fLrrLH98kZvQWt9jd3v5d9W
	 erxEMmSyG15xUvIBzaZNjioWhhtCBsRps6gKW3d3Pg+XCL19ulGLfXOywF1ftt8skFfTJ
	 Jik8S82Xs5ao354wMx9824+r7Pe1TQ7fHftOx4b0djFKBINO0pTJTymRuLPxvpjeApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/eI6QvC";
	arc=none smtp.remote-ip=209.85.160.195
Received: from mail-qt1-f195.google.com (mail-qt1-f195.google.com [209.85.160.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72667606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 19:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72667606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/eI6QvC
Received: by mail-qt1-f195.google.com with SMTP id d75a77b69052e-55db674106fso13215411cf.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413642; x=1797018442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=K/eI6QvCyunVPNnfqJpynJah9A9W/QsCuZMXSt2hVpZx0wFv88QVSP42Z80synhM2r
         /bch55Dmz7ImLTJh4jys6sXaQuyoYRISlEVUj4pcNZHNHrvzSrkTs2bYbwcy3/r6BxQi
         lQf8wzTfz3aJACyFVyQsNLb1EVdDNqd8loBut15d+ScagWZZ4Lp1erH5IvdafDFK+//A
         aYEh7NVBns5zQTqb46NwVFdd3zsut8YlrbyLYuyyjtMZiS0z5nto7BYPpReSXdcKu34J
         6+7K/S+hsGNClkRTSYIwtuYJnFf+oEAOOtQ1t0CMs6cXmWaDe3+pIdwBNu8LVFO6MqZq
         QzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413642; x=1797018442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=toVNAFP8383J0//0LL4+XZgHo45GGVaoCFt5NAXDbWJbnw7ziunqnYuoOo8kolXgHP
         ME/0QG95HfUZ3jbwaTiYz2nRkFrZYxi0tSlpk+8YnjZ90A4adYY8TFHqyD8fObBuIZwo
         vgpYpZpEqchElw13xNJGkLElfWnB+jQt+RyISb0D0ta2EA+R+dyYE/xFL4PRxobQRy89
         /1PNNaj56rbYkE/cNKC9MnH1TUosu1FsUHlUxV/GjyDZ4GFKbH6z6UpgqilmhSZTxxAl
         rIX5quhwtm2Q3kvtiXhkSU7LFtsVVfZsUmv5PKKMBPzFRjlnmzfYeDKGvdXK/00NLPCL
         A/jg==
X-Forwarded-Encrypted: i=1; AL+hErFNpwqJ24mlHmD2BtWbwzQ1kw4R62lzcUeQgLkARls4v7CBJAHaTjUNqFkZTk+ojwal/Ja4Oj4sFtE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jIiCiiB8Xz5vfjoQcgFkmKNc+tAo/x6lg9W/Q5W/HFFEUf7+A
	0SwHILM+UirNfHPu/ScM9bZlpR3OwjzonkP9PCoDwcwERqMuv9k6+ajy
X-Gm-Gg: AZFdTZdA/zNskpoZGUKsqVTpgqi/A9CWtNjeCCf/+oBA15a+O7V/xlkkzLQ3ucvTXAF
	e3hdyaBa1KveXRcJFvnKx+0J9k+Ah2C2qmuD9JwdNtYc6eMdryBDhLzt0kgR+z49AzQCUNudPme
	AjAuQ7vJZhoW4yjyS85q5ZWzgjm17OH6bs1yxdj+qPzStXYZC9wIrKuWkq6gm3P6sAVfOmZ0Czo
	eglDmCYPEcOhs2i6Ub5Zuf10hq4P4jpL+Ik+wh1bqrw2W455WYD9g3GJfIG/wWQVlxKrZK/XTjB
	uSzdFsZOCqGqCU6GYF2WMvufbg64NkO4lkNaOzZYb0LxAaKCMbWK66IXa1p9kcD/EPbjTVOyq+V
	2YopaVk7kxUWYSrDKEHXrQw2uOH/747jrXk+tXmi0AQFjs6ARNuR6VonnzYB/veFjxsEB3Zvgz3
	3+9pwWhwRapBzbLB3zBhn25bmuewVrpwibZHrtrg5Q1ZHjpBTcS2KQQe/5oU1ttUW0lLs2v4sEi
	0+WS88KdmOSYOrCO+LBo6mHInij2QD+2TO5fotGLZUI4x2X5wJKVMuLLsZe203K4L/gRgzpLAnd
	nENZ/BINwzTqDCyXCctd52Ib9x0LysW6E94=
X-Received: by 2002:a05:622a:c01:b0:547:9b43:b1b1 with SMTP id d75a77b69052e-55e28256518mr101596481cf.12.1796413642257;
        Fri, 04 Dec 2026 11:47:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm27347851cf.21.2026.12.04.11.47.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:47:21 -0800 (PST)
Message-ID: <53800e01-0902-4dd2-b609-12e797734c55@gmail.com>
Date: Fri, 4 Dec 2026 14:47:20 -0500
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
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Chuck Lever <cel@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, kernel-tls-handshake@lists.linux.dev,
 linux-nvme@lists.infradead.org, Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
 <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com> <axL2iyuw7WxHz3Zp@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2iyuw7WxHz3Zp@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sabrina,

On 12/4/26 12:21, Sabrina Dubroca wrote:
> This is in (slow) progress, and includes KeyUpdate support, which is
> quite complex:
>
https://lore.kernel.org/all/20260917224355.2288021-1-rjethwani@purestorage.com/
>
> Since TLS offload is currently transparent to users, we want it to
> also be transparent for 1.3.

Thank you, I had missed this series. It corrects what I wrote to
Chuck: the device path does not need a new driver op. In v17 the
rekey goes through the TLS_TX/TLS_RX setsockopt update, and the
device code installs the key.

The in-kernel KeyUpdate will install its keys through the same path
as that update, instead of calling tls_set_sw_offload() directly.
Then an offloaded socket gets KeyUpdate without extra code, and
offload stays transparent.

> If you have time, you could run some tests using those patches.

I do not have a NIC with TLS offload at the moment. If I get access
to one, I will test the series.

Martin
