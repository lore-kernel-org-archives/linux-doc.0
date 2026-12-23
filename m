Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032394;
	b=e9tT0H/i8gjH2RX4Z4Y2J5YiUK/qbn7zwdHwkK63Of6Rgxpn6pLc30Tm4gYbdoDv3pb8
	 Cofeny+6YP50xYshuLomrptRH7urSBVdtMXIk1/UwIzboE1wA9ZPu4kuR4m5gBKiLDu4D
	 6VThWzUzweJ/mJzGWT+koSp5BwrLPBlUNTB4ItmpkeclFXi/IDhiCHrpaGufUgn4+giQP
	 VtGrtw5Yfpdg+GajxP0SJ1tmTDEQ3DhV3kZm5kIwL7x2MJF4T18pqC0qBAogPbS7M8NTV
	 EyCGBmLtoZkY8G+KisFJl7V/lJJZUqK+92ZERVLQmcwbznJlfkRvfb+Syfmudqi71pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032394;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gyNa3clnioGdwoLkNEHEp1Bnrg6OSDdUHtM5TQ9IXY0=;
	b=dIGckntuhTMyA/uZ7i5UfGi69rrcuIl5n+hwdq7uvxWykWrlUHBTtveAY/drUVyBFZv5
	 WXkxClrUMB7WOArloB9jvPZoRjql7Y+xqsRra1ClP6geyv9sXGg4TYiHa0Ivp53nyzSHQ
	 aUYMDP7QVD68qnwHSo18XcbUvuzmmm2JFwIc+2xjbcXpjbO2sX8L1JrL88JA/Q3ElQPWH
	 AQCQDDGl1bJWyV6K10XdIwXym98ZtEKuTkIy8yzW+z6iqU1vgP5YPai+PZkKl5FlvIPDN
	 MO/3gvZUDPjUsJuf8kI4zKJrXJfw//QS3sGSk4Uj/reHRo/tONRIcvya7dpl7th7IwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nCSoELCR;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A53606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 13:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=nCSoELCR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798032385; bh=gyNa3clnioGdwoLkNEHEp1Bnrg6OSDdUHtM5TQ9IXY0=;
	h=From:To:Cc:Subject:Date;
	b=nCSoELCRLFifuxQ+RrPauEPu04eV6DSyY5QC8dAu8UPXFLsOqxjY6k3MkGhyQ4nC1
	 /kEoL5OVktEhcfKRBQYwjaD6+Vcc5afCwK0Ii+Oz3xUxVSoE8V8qqJb+/pBIHDmuEZ
	 QCzz5tr6RC+NVN9QFgBhs3B/jv5799tuks86S51g=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 68DB54A6; Wed, 23 Dec 2026 21:26:13 +0800
X-QQ-mid: xmsmtpt1798032373t5n5rcy8v
Message-ID: <tencent_718370F09AD53412DC2FA403E012DCA13009@qq.com>
X-QQ-XMAILINFO: N0aEwYoCM2wC1bqmapiMnBE6lX+NNPOIqNoGAGgIt0MI7HKCfoUBc8/u8Yyg1w
	 RUB524sYFKnqhX8ZU4Ao7Cu+rcC8Q/E6kgYCklbMiPe0UH9ZaY8UfiEBV7Nd6Is9cI3leNwsBvmH
	 f803vIaZrDa+3Zzwm54AkqGFmcRY2dzc95FsOxCrUrXFZR5tfWHw1+tv5Kpb7C8dU5pesJwckkUT
	 kFV9wkeJ8afNU61+q2NJLI0TxBZtP207uRU/Zq9sFBgqRgyby+vvvFtpkKZGUA4w5N2OJNz4DFUs
	 UClFUJbcEwzm9MGiOo6ZKIPjf5r6ssLq+SZ8MTEw64M682HIsZ6LjhE+MJSY1kAHrdIQHWtTzjFi
	 UZOyxHf1iBZ3T3LPtpGAqwsCj+vRfWVIUU+OsFJlzQWvgFrXzrEzS+dSTRrMVzTJNG2iiDP7+tKZ
	 yPNOmG/wbZqqBGDLbnRdLB7+3NR6UFZOqKXwqhHIzqHtDUcpvbopYo0eO7hhgWkgBeqxD4HQW2ts
	 i/TwkcqaWafoGu1IHIgmK9JwYMhXtHRg8OrjSPQDTGMWg0B95XTZdqLG7iJ8hNmfnEF4BzwM0qTo
	 /Iu1mnXSDvEPgQjePf7jEMyu4dD1twqY9iqgtsW/P7ZQ19ByxD/VNLvGp5dwsZHlUmFAkRi8yuyM
	 FfTm+1pRjNmj6qN2uy+vUnjjle4FcBlaTvbY4lbo193aJh3Z8EGAzQWVFjx2WLe59zHpaSzODKeO
	 Hnyip8vYEyGShzdllONptymI5aDckqC0QRVtMRzfhPkQjMXmCUzQcr9CkDb8/7gY/hHZR/hrLLBV
	 HYQ0+pjaGulzImTkgseIgkH4yPk5Q4EfxvEr+XuorMKU8u/cAZX38ToNv7/Tfa/BhxkI4tw6oMWr
	 RWuQCIVHlJXZGIJJo/rNuDPBkCQV1sjnLDClUjv9H2HVBmrE0VLkl61J2CIXFokPFqlkEIGTmcrr
	 AHGctGMFRWPrJIucYxrTn8NT+1kmYwcxlUySvf4ZCUgXzC+KDp2Q66jg0Jdd+6FTcFR11gL8c+xu
	 EWGq92ObCY9EQh2c5IVLAIPNHXBZZ0fZBbjP6i/lif3jNOmgLuKDwCS5tfLwBDjjrN+I47K+kUu8
	 Vl4LUyOAm+J5zpo0rc7CpD40mG4BrpC+1qP3fehUSpK2ejf8/bW0qqjbNuuDY6TYMoTVek58qpIW
	 Cn1P7x0QxV0dvH4JREEKNJpRTt
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yi Dongquan <1050663363@qq.com>
To: linux-doc@vger.kernel.org
Cc: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	chao.liu@processmission.com
Subject: [PATCH v5 0/4] docs/zh_CN: translate key management documentation
Date: Wed, 23 Dec 2026 21:26:13 +0800
X-OQ-MSGID: <20261223132613.22699-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

This series adds Simplified Chinese translations of the eCryptfs,
core, request-key and trusted-encrypted documents and updates the
security/keys index. The translations track the English documents
in the Chinese documentation tree at 28ea7058275e.

I used OpenAI Codex to help draft and revise the translations, check
terminology and prepare the patch descriptions. DeepSeek also helped
review the eCryptfs translation.

Changes in v5:
- In patch 2, remove the duplicate "内容" in the SELinux paragraph
  spotted by Dongliang Mu.
- Use "负载" consistently for "payload" in core.rst and clarify the
  wording on permissions, upcalls and buffer sizes.
- Patches 1, 3 and 4 are unchanged.

I applied all four patches to a test tree with the security/keys
index from 28ea7058275e. The four Chinese translations and their
index built without warnings using Sphinx 9.1.1 with -W.

Changes in v4:
- Identify the English source commits in patches 2-4.
- Keep the AI disclosure in this cover letter and remove the
  duplicate paragraph from the commit message of patch 1.
- No changes to the translated files or index since v3.

Changes in v3:
- Send the complete series, fix inline markup in request-key and
  use literalinclude for the DCP structure to avoid a duplicate C
  declaration in the combined build.

Changes in v2:
- Refresh the index diff in patch 4 for the updated Chinese tree.

Previous series and review:
https://lore.kernel.org/all/tencent_C81D77666924384E773C4C6F1CBD664C0D07@qq.com/
https://lore.kernel.org/all/ayujmAYqqqFGT1pb@wyuan.org/

Thanks,
Yi Dongquan

Yi Dongquan (4):
  docs/zh_CN: add eCryptfs encrypted keys translation
  docs/zh_CN: translate keys core documentation
  docs/zh_CN: translate key request documentation
  docs/zh_CN: translate trusted and encrypted keys documentation

 .../translations/zh_CN/security/keys/core.rst | 1605 +++++++++++++++++
 .../zh_CN/security/keys/ecryptfs.rst          |   76 +
 .../zh_CN/security/keys/index.rst             |   10 +-
 .../zh_CN/security/keys/request-key.rst       |  184 ++
 .../zh_CN/security/keys/trusted-encrypted.rst |  590 ++++++
 5 files changed, 2459 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/translations/zh_CN/security/keys/core.rst
 create mode 100644 Documentation/translations/zh_CN/security/keys/ecryptfs.rst
 create mode 100644 Documentation/translations/zh_CN/security/keys/request-key.rst
 create mode 100644 Documentation/translations/zh_CN/security/keys/trusted-encrypted.rst

