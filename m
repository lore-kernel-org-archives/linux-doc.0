Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026223;
	b=1OBKItOm+fAdUA4Izvp0VzVXuPJDwIMl+wPdwXWr38AVvTl5eLjC0fjiI/Gu+MM3e0DM
	 i2FxcrhmVw3Ly4ostqh4LScrBaSJ7SclLwztiz6KvGxFb6YlZSKN3cXS+lRZ7MFSKKaej
	 YbcFt1Z2iJ2EfcNPpaGMTvCl88RKist4MtlD52LdoosOfCIytY4yXS8wXypjAR+SiKopH
	 U9ULK+5QKTFlad//oUfVzFaomsmrGqTyn1e1ryoQIhub3Zvx635FQ5cgLvm9IhA1X8VdY
	 VRjcqENtmCzqcF+o/uOy6m2rNbdMVLIsrf82hZPszBTvTMbK1xUShCoFhAN/Mmy38bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026223;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Uhg+pYQbeekuD4dTY5beEA+QKQWbax/SXP4rwjlRzQ=;
	b=E++uG9eVilJJyLzfQO8WKhzR/12jSSpIgyfBjxKpOZW/MVug+eBmaff6Y+3lR1jJKAkd
	 UF0+cB1bQfGqK68m/xdd86HSj4mEZhuekMD/ENs+G92rhAXlRtMhIj1Fq8+pT08f6sNM9
	 Kx621wGQ7hwrK3KGD39sLeu7wsSsoHdSp6cSmIj5g/j0vRWMytfu8Mv7MzCRAxFa2FQVK
	 RBrj/M70HPH8eX3ViQySHcYqMg6umVI1ETFhVT+4mp1O1D6pk2JsN7dM/LjFIu09KX3E1
	 /geGPq9YTuP8EpcNAcW5Swu21zATSCrm3ndzd9NGZBIBafYjDzgSLNzv8YJMb4jZ1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="PhLu5/3K";
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D762606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D762606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PhLu5/3K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798026214; bh=2Uhg+pYQbeekuD4dTY5beEA+QKQWbax/SXP4rwjlRzQ=;
	h=From:To:Cc:Subject:Date;
	b=PhLu5/3Ke15N93aTRE9zFFK4rEsy6g5+v8Ub09/Szsa7PH43Zh+4ZqMxr/RDQ9dm9
	 ti03UPI6Q0Gv2qDc9DmtlI3+zjdwSH7xoF8zpLwcQl4GhF3NikK8IkP0CDAtY087id
	 6ftgqz8Qf8SNduiJagUfTz91xFxSEis+54PKs5dc=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id ADA1CC86; Wed, 23 Dec 2026 19:43:26 +0800
X-QQ-mid: xmsmtpt1798026206tphcwo3ku
Message-ID: <tencent_98DCA9A4D3E162DC0F311B70509B0F357209@qq.com>
X-QQ-XMAILINFO: NAuAIaytDrXp5HydEQRHbav3Mo+9MLwV4p60n6KYu3IQk+6RCX13/gni6UFvM9
	 1zvG6WsLCulgThFuwS87txZNo5/UPFRoPpdhbBhVYii9CCTa1JFRN7hb9aT5h4cWxvI6gzfxlwM0
	 9E6WTJW/9ahE/IJsEptI1rkaIR7Xb8GA8PgwjzibPI9YOdQdgnvJCWMYd4lkEm8xqQze1wrh/HhT
	 AZIKyyRiaP4OcJUQ4SzEQvn48ZL5r9uuX/QE5v96FspUAvwGp0pLUWYZm6Lauh9y5FAO/Bxo9pJ/
	 UareTjqGp2Dtnac1jnSL0Vle7uGlde15/a7vU8vhe7lL/rJi8f505zt8DuUra9N3D4cbbjkL6xc1
	 YdJ7SJmrx+O7shbtZuklWvn7dtPioiZRqFsFX7ccfDaRs+uoRQCZ7BW3GIH8BVgVxRuP4DM4ffsC
	 +ttyaeIyv3p0vZlHIYI98PfA7S2qvXkXXSGwKCyVuqRdmTjUm9iK4bfXftfaafnEA8G4LdZ6zpEO
	 SpWm3MhVkXbto6+YiWfkTFCwB9PJD54wsbIEqtfEDHKPXvTrUV9bIJDSmqajpzW5lOUTs81U0t7e
	 XkZMPmGXph03F4oe+aKXTRLf8At/ctKEusFUpNcj8jflve9EH7z2b+vf/5G5aTSe1svKA3EGGELc
	 4MPz/xi4x+qF266S+vPAtFie2QaXESMKoN835zxhUk8sXtpY5IlkavwEZqngefIA6p+tflysih1u
	 iiTFNOQfGJDS3fuueJyaQJ91+OvbBQI4ArPDzfAm/IR2KMtZAt/ejxfRLeiW9QtSQVZtrIYQbkc6
	 QZnB7kFuGVrjGhSITV6uhVLrSCt3NhTlIfWoavafePr7Qtdq7AiWBbNCWOkI5v7/U/l/GjIpEFd0
	 YlOzClwhQpxiimnFdyYVK0tvdwc/4U8AV0jq+76PT9A8t5VxdFn5EEVK2Kir+6O8CKB9fSmG6ENC
	 MEh6MV5s1ESsEe+0IlYD9qHUxh9O2BkXE9g40EKRimdiaCMO/u4AHSdgaZdKPB7ysZ1gN+sYs+Ww
	 Y3074RZCpN2PDRzHic8EDUt2BjYwRqF29w1LfBEG9e5Ykf0Q0eLG1qxwWQWOLtdG3FaJ9TX9Tnj+
	 5YUZFFKM+p3pvYxdN/L0bF9q5snw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yi Dongquan <1050663363@qq.com>
To: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
Subject: [PATCH v4 0/4] docs/zh_CN: translate key management documentation
Date: Wed, 23 Dec 2026 19:43:22 +0800
X-OQ-MSGID: <20261223114322.2688-1-1050663363@qq.com>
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

This series adds Simplified Chinese translations of the eCryptfs,
core, request-key and trusted-encrypted documents and updates the
security/keys index. The translations track the English documents
in the Chinese documentation tree at 28ea7058275e.

I used OpenAI Codex to help draft and revise the translations, check
terminology and prepare the patch descriptions. DeepSeek also helped
review the eCryptfs translation.

Changes in v4:
- Identify the English source commits in patches 2-4.
- Keep the AI disclosure in this cover letter and remove the
  duplicate paragraph from the commit message of patch 1.
- No changes to the translated files or index since v3.

The v3 HTML build covered all four translations, their index and
the English trusted-encrypted page together. It passed with Sphinx
9.1.1 and warnings treated as errors.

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

