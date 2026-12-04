Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353706;
	b=4HUeIWQjdpR9Tcfse66azhopCBiYhehMCjS8Z9y4yqZ9tUVamiFK54jllOfjpCk/CM1b
	 53dN0Y5CqVB0ee8rJ/zbL3OZaf1Qj1f6xz+PZX9iNyallNFtav2A3WZf+lOzVlJ5b79q8
	 rHtHgt4LX+W0s8Ep+UjaZOkgI+WWidkw275v9TQbSwrvzeyzPy1LGIFkIedx62VtkGOPA
	 q1rbfzDn8fgkYCfXJ9haRMXgvEf421lPBbEGc77BfOwTZzxujToZKRoxZJC1eEq0ccxQV
	 lwPe219koS55PqSyqNeAJgj46xSUtBQ85T8P0bNEUqjSygZwX7gBMSPYzVt4JepLRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0OxtWweLHdqA8aCC703df1No3Yopg6TQGxeVs6f9yww=;
	b=iTojmG04Cx7MyBGlrDsMUVBK9mW+SunS6QtrH2hSmi1hxQRsZS/AZQ7MIyNofZPW9vRX
	 QtVfWQ99yeu+RExZWvUEawuPpiyy9xGAx5hDIHj+D1QuRpINPoMRLlc1r+t7Mk8Oxr+LY
	 TXB9Npgseme8Kh4h75RT0Effy2UI76t7+rMxyvsRLZxYqFq9XcQ03dv1aEvrU5IQsBOpd
	 vZcEvyRUXq4B24HVXVzOx0fF+cHUEJqaITnSfKK2o++BCtJdPyTNgziV+ZzkExWAqfHD3
	 L7lZPvvOE7yHvP8K7HuG5Txm238BY9NOa0u1/+8ih6DUaifNiVoRHmUxWc4sTLEtjyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBcjfy31;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89681606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89681606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBcjfy31
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04b676219so3774395ad.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 19:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796353706; x=1796958506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OxtWweLHdqA8aCC703df1No3Yopg6TQGxeVs6f9yww=;
        b=vBcjfy31I8P85fMk6XwyV6eFi4WNMgpx1UNYrtNGcH1JZB6g4O+4DQL3IXjyZzalQQ
         m+bQcVQfDRfBb4lPx6wlp7A8wuOAUkB+FEf00LPaJvu/OfCJP+K2SzoEcBrdR6HM1y28
         qaXmXA7J7DFANzrRadihP6//SMuPh6E4138BqThee4uqTm3aee7RsAdYyKbUW/CtKNVX
         7YBg/VmP+T2zpP0GebEQY+evDi1VFSik5zO7VwkXIMuSSh5qYP8e3DFDG6UDjdDTRS9o
         B+p0tVuPyBuXmYsA/damW/YCj8UfS/5nf8+cA4hH26sk2U48eO7lU7ZNgVRgPXhNYzIq
         TewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353706; x=1796958506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0OxtWweLHdqA8aCC703df1No3Yopg6TQGxeVs6f9yww=;
        b=KmKpDsXJ0wrYBpioy7QViN14qkFLoHj1GVNpbdkm+STEx0K8kKZz66S5pX/jiOBHSa
         H1/YtvcKPcA/FxxqKvvWp8LQSh9JM6NTE9U33ObnV/OQlXPlBPnr57CrIb+g1ODlFhXC
         gL3UHsxckirhL9USvpxA5KWvCc2Iq9QNRoE9Bl7aKnMzJ/Sxl/ADCWmln2KWSfSMAl6Z
         uz9aIgoZxQa+W1vjfr7C0kLAaFxvsL9Q41wiKGO/JCjWcUR77q6gsDpazbOrvDrtqInz
         3w6GsXeyGKUC1sRZ+6LKAit3jWEayMPdy/PRWW1HH0Efv7Ld7en7DQytIWWNKTB9G094
         /SLw==
X-Forwarded-Encrypted: i=1; AL+hErH5aqU2F2Xu93dTm9PF/zVkOxAXD49IOXQuwk7znkbPC0ss6HdNq43PYnxGBVNOVac8nl72N9NUz9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/0Z1CjkUTwD/ZCoSnUc20CTMrDS3m/3Wray1zP2/VlSUin9hN
	RIv8GxqkGF5u7mBGSVqqmZsooL6qTen98pEq8zyu5MIqbnQMSV8wjqo4GVgeGBP7oy0GkQ==
X-Gm-Gg: AZFdTZeC8E8uPO2pIa+ADgBF8jXYNZcHsLhEwrBrYftOFqxxuyk9HRIdTg4+Yx1iI8J
	+kiA5KQJ3VztCOTdwVJmVY3Hiwz9hjy25xNzGygweOqkX7cks2k/S+6xt9XhJKwTwtIdFxCcj0M
	gRDD1RYGISbgcp1+J/HBtwks30al4tbaATDPYFdtcxgzYNZVg5cpFE/ZJZWQxj13L0HqIpIYLuB
	E7uDxeWhxhPuka8gjKnGf7w3fj89tvMDkGuMdGSVx1slrRRwd17qIDOTqXUKtxtivPdMWdBxPl9
	V4ZNP4whWkFa2RAerTnaBdWiin24F0SnRfBakIfTVww9oWiQRKK2j9f3rHFy3zUWUBQeukQbMbn
	WlsJH2mCWBBgKwqs1xj+jGP0w2paLUcQEZ9r6KtDQK1Zayoe/2FXlNVpY8cbms9xOu9bAvm7ncr
	IcDFbctOrUR68U+7XNQkjWFOyCjls6GK98inzn06LQHscVvpJ0V0Z/eeieQBiA7mWxvhnepsvJ9
	i7x+LgJvWIaR8IJmIolbun7lpHlHe62PVwoBOdc1G0CZaPBBJeMFj7w1YBisJdBx3PQmZtdYp+B
	gkLx4LzijOUxaE485aLLsJfWRaul5jZU6g==
X-Received: by 2002:a17:90b:1d09:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b5e06c5da5mr536584a91.67.1796353705654;
        Thu, 03 Dec 2026 19:08:25 -0800 (PST)
Received: from Yanzzps-Mini.lan ([14.155.122.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de13b6c3sm621406a91.0.2026.12.03.19.08.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 19:08:25 -0800 (PST)
From: Pavee Zheng <yanzzp999@gmail.com>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Weijie Yuan <wy@wyuan.org>,
	Pavee Zheng <pavee.zheng@gmail.com>,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs/zh_CN: sync process/cve.rst with upstream
Date: Fri,  4 Dec 2026 11:08:15 +0800
Message-ID: <20261204030815.48907-1-yanzzp999@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com> <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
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

On Thu, 3 Dec 2026 22:36:53 +0800, Dongliang Mu <dzm91@hust.edu.cn> wrote:
> Nit: there is not a base commit in
> https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.
>
> Where do you obtain this commit id?

(Replying from my backup address as Gmail temporarily blocked my
replies from pavee.zheng@gmail.com with 5.7.1.)

Thanks for the review and the Reviewed-by!

Commit 799dd9365531 comes from linux-next (tag: next-20261202).
Sorry about that -- I will base future docs/zh_CN patches directly on
alexs/linux.git (docs-next).

If you'd like me to rebase and resend a v3 based on alexs/linux.git
(docs-next) with your Reviewed-by included, please let me know.

Best regards,
Pavee
