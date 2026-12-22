Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929109;
	b=FbraXx5rS6Jj2MAjLXdOaJkbvLsK5JIRHPWsOQv32BXpFmZPPjgWVYRMkAP4AWafKmzK
	 AX4PTRwgo4ETtzW4z1UXAp4CFt7LTly5JfqjK6y0hyzvpHWeqYlbMNDQ6Mo9YM+DsY9qj
	 cHXHGD7A4ktB/nE0NBjwaYTP6ByoWpK6L4ZWGOA6FAZkOKKlgZKtkHHnojToxBFc2Uh7Q
	 1tCKXKenWlVwZw1Z6vf8pnB1IGNoizckOFoI6wzw/GKh9r0IqiolM0B50Gro38PG984MH
	 l5Fz3XZr3ZwjZUXx/3IwS5uuRE2oV8LofR+AB/BPHi/F4GHNRIrgfyBBKicNgn9glSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929109;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gYuWCNADtUWUEU8Z0JEIvuiJ71wQcPp6/4F6ukDqVNY=;
	b=JRLtxQgByiJvUOpaN/J90EFbwO511tU5OgTima7BGLnwkYlYwZtrXRntgdS1s0bL9FK5
	 xGYygrD62W2KimCW8yC48LPeuqNuz2A7taFq9F+hPFl2N1pAhnLujemFJdFwrliYHuGx7
	 waXZKrviAfKFGnbOhq17l8H8pmQEKAW0y0uYE9nHyQjdGHwQcN3OlkD97zFdZK7bwxy1B
	 HIh2VHc6LxqZsPUThJXbkAtQ+SaG9dMt7fisJ2lIr5VPAu/cpvVVfsCUZJjxzuRSYbd43
	 mWVFjVWqpXgNR8miykPGgt9FwVG4oVhIt4IcWFHVvyMdzOjxUPSw9FRV9yNpN44vdjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ehrwNS31;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAA6606A31A
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ehrwNS31
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797929106; bh=gYuWCNADtUWUEU8Z0JEIvuiJ71wQcPp6/4F6ukDqVNY=;
	h=From:To:Cc:Subject:Date;
	b=ehrwNS31AHeE5ugoLrxStmDWGy12cEIa6aXNenX6TmjDpytnTqiZwiSko3mh+GH7t
	 xrH+oD45UUNRvqSdK07ueijSkpTnJjEZXHJqiUAK+z6S5vExfIb1rlmexgknBGRPtr
	 B/kckRj+sIwF+tqN8Ac0uxPcn9zDKq1qUMRKtN4w=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B413B0FF; Tue, 22 Dec 2026 16:45:01 +0800
X-QQ-mid: xmsmtpt1797929101trkbsawl8
Message-ID: <tencent_C81D77666924384E773C4C6F1CBD664C0D07@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb54ZgYxA90I8BsKPZmeSECRa/tFxzwTXopYAJED0I6GxFXqTdfF3
	 r4v8jCqdZCTqPvqOXNgSDpKRIyza6U60DUDHF4p98T22O07NtQ0Rbx7/JJ2pYX5/bmG3FIhCjuW/
	 HJ/U2tp+QDfDgDVcMGjGz0YGgVOIOcojRAjPbB714ySzFfptL7dsqG0DF58Z2SYoN6OKIdCX/ZKr
	 0rWU8x8i5aRMjh5eIF+QnrpHPpR4eiU3dOKnR9Qbr0aG5QAAwmdJ4oiER6Lyuwn6NcTKf2MMfw6X
	 z5Z+l1DErCZ4QcR3MfFvV6kU8rXop4FolI9MYhaz+w6u5AoYasiBFqDTxf+P109uM4OVzw+xNEfh
	 zPWddPuJ6wtfYEho3JUJfBZWIWE5jctzgDFqtfr0mvjPBv8JSNnC/pDL667uVB7myruSY67MlUaW
	 XklU67SVtuGCxX0Spoe8sdn73O2uFuGYtqHURdgW9NcEjQqZGpVjbFdESbjh7hf4lF061Nf77/9N
	 Dm/GSbTaQsnBqNon5xh1NgYvoxHWdxa2CGfEzKRI4lqshFl3hajZlVhkD8OWNiTX2Wco7tNBtuo4
	 qsYHED1IqMQMei0uDlOLRrc6XLfsFAqWmDpuqQvL7llierCaiLEUirj2O91kThOkTUwlfFp5nloC
	 sMBicmQblPuzoo1haaimVFH4w15Rbo9OzjxROqNi//baPX1fBxGRwJGKkZ0FFmLTmrUNr4l6nKk9
	 bWuiJcKaMlIN6AmEX59aVfZ+D+lZNSxhFHXZT2oQy/zotKI32MGSssh1RERyNQn/XDt3ViXiJqMt
	 1mJJygJCqpp03PIJv+icrPwYx+NQLOSzpCFA1GMyQHdOumnRhhvUtsRuTmIUGxDgKudwMJLnL+I2
	 UWQlq10+8EuPYMk+8B//k8fURX0v6LNfzD+ZPqY8tJueP72HQl5yWjAd7vggThzfdUZ28USdq5QF
	 knkD4yR3rVf1T96i7DUhoS4m4y1VP0SpguBWwl1lV7qepYAt6map6CyuqInlzPBqQCSxc1e94sP4
	 gbFYv6YUj4ETzFIgt5mkoCPxh6NtztgDULnLduS1/THZyp2u8U5ShPpzi5SQ4teT9aGh3LMpIG2b
	 fvhUD9UGzImOEbw4EXAFXtcPwB09WCj7C6ZdQD
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yi Dongquan <1050663363@qq.com>
To: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
Subject: [PATCH v3 0/4] docs/zh_CN: translate key management documentation
Date: Tue, 22 Dec 2026 16:44:59 +0800
X-OQ-MSGID: <20261222084459.209661-1-1050663363@qq.com>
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
Content-Transfer-Encoding: 8bit

Hi all,

This series translates the eCryptfs, core, request-key and
trusted-encrypted documents into Simplified Chinese and adds them to
the security/keys index. It is based on the keys directory at
28ea7058275e in the Chinese documentation tree.

Thanks to Weijie Yuan for reporting the duplicate C declaration.
The English and Chinese pages both registered struct dcp_blob_fmt.
The translation now includes the definition as a code listing and
explains the fields in Chinese. Only the English page registers the
type with Sphinx.

I tested the four translations, their index and the English
trusted-encrypted page together in a focused HTML build using
Sphinx 9.1.1 and the kernel's kernel-doc extension. The build
passed with warnings treated as errors.

I used AI assistance to draft and revise the translations.

Changes in v3:
- Send the complete series.
- Fix inline markup for request_key() in patch 3.
- Use literalinclude for the DCP structure and translate the DCP
  documentation in patch 4.

Changes in v2:
- Refresh the index diff in patch 4 for the updated Chinese tree.

Previous series and review:
https://lore.kernel.org/all/tencent_2706883B82F40D5C91BB3F261A8E6C339606@qq.com/
https://lore.kernel.org/all/tencent_979EDD73A493E1A6DCDF30A7704E9A553409@qq.com/
https://lore.kernel.org/all/ayop013CeasKjI0Y@wyuan.org/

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

