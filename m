Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633592;
	b=qSCL7lKmuF1f/w9crmE7U5cRsqyV/15joKTbR4jUqZgPD4rx1jJeSZdjc866DcJJ6eLg
	 p78yS7Z7I7577+NuGGAf8LgFPaDgTO0KbDBFXa6lg5HqvMITPyM/jtM6VQAAWLYnY5KYW
	 Q9wKZsX9gezuFFfRuBr0NU6UG/uddVFSKC36UwFx059HDuqW5hLL/DHVWL+Q212P3bPRo
	 9WSWMlbsc1DHz5KIls8ZDFFANnZ8EvyKqwSUZsmsnsMZQKh5yfJA7LsyRMNJQwK6BdNj7
	 xnAEmmm8u5WRFcLGzcbp0MTSiYjkRVsVHS4/Vbh7zQrou6XnElEOLVq/8WdLKC4XukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633592;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=mEQ1AtQTzZkfhtq0tV0D56CfBhY58LKyxo3kL8GBd9I=;
	b=v7wVE/1Q7StRLfBmRxUwhddW8zDXv8YS7M6I8p54L/U8ajOT9gw6OjJN9v3aM2wF8ptx
	 x25b2HWQ3AjJll5z5+EqDjC4pkynoJw2wl+4a7aY+WbhkGxSCA1l6/58rbxA/CorX6GzL
	 jog+uFPG7vPTGb86Xe0tgcR9qkmIwYsN0o4YQtbNVd25+pyZa9iH7CUpD2lfxJNIQqM0A
	 uAN8fUS1cKxzfcBwB6WPtzC1eIuVnu5eFgbEcYeXzlHLflhuvRyKCv4edWENeyk5y9FhF
	 cpC//RH0uWhiZIx/bZdfMykN7Zzjq0pENxg/k4dGl3rSnniR+WrQaWnCK+mmgCN7iPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="iwwm1Pb/";
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECB0606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 08:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=iwwm1Pb/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796633546;
	bh=mEQ1AtQTzZkfhtq0tV0D56CfBhY58LKyxo3kL8GBd9I=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=iwwm1Pb/1Mjoqi1b/EEzjQwSB3nz9oMXTY7RhrjEgBi1Vteineu62U2/PebpgTcqn
	 eC94rUrOpfdYeyv0Dk0Xt3Tn23icZTK3vEX3G1PvOoPN30Ip0R9SPMIMYCUrmP2f+z
	 L40YH0tYG56m8bR4+hdOSsDcDVCOF32YrAzkYLaE=
X-QQ-mid: esmtpsz11t1796633541tc656c106
X-QQ-Originating-IP: VzWpNd/URW7j1r+18lJb/2aEH+olrOhaJIBoaGCAH6A=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 16:51:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 1491536306664406038
EX-QQ-RecipientCnt: 7
From: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME typo
Date: Mon,  7 Dec 2026 16:51:06 +0800
Message-ID: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: Mf+wQkWJ2TuY/InCumzVqN/6j1JPq23dXUlQu8HQAObRbWGrZHE7wdjZ
	k+Me3mFM2O0xIkk4we8nDuvjmcWXXot1h5awSDgNND4Oh1aeBiilqjZiUY/AHtBSFbRqLDz
	AinzQuO3i7jJEnRwis1QGLRJHPuFUNLRf/4S2Bp8Dqr5oENuxLgVITZsMS3zx3cBrLPND7U
	9UeXDqe7DqWr2oKidBJgDymLQbg5GduUe0ur37JApYo5vW0W6+EZFA2lgEYlnYJWayQPoM2
	RSHwceDdr594GbDLJ4AHV1T2qo7SlYub0c8zy3i1AvFOU5dtR+aDZKVJ4u232qQJnJG2Qxb
	O6N8yxSMuoEsIg0Ye0u4dGeOctN0B1cuy7XnTBU19Y+t5t5Ey4CUqd1e8mtX4yYaFZrnwJV
	VJcmYZsG5BLIG3lOv8pmOG6pyspsteQd5dpTE0QjbAv+LUXWhpO8Jl72szRRyLjKNKbE4y/
	VzvHnhPZHLLQH2+SZ4iONKG2o8jI/C3keZn4h4UxIZiGg1YIVAig0MLAoHi6imML/UN/Jj/
	Ia9jhtbkCP0Lwycm933VWeymtlBrBgYUEDmOGp8uaTszTrbAvdTtX3YTcBQG1vLU7L8mm1F
	+sZSiDc4BPCZxGZgjfLx6Ru2CP7yssD324g88mP6+TCH5BHJAeTj16apQjV1pRZQu9zzspU
	thcgkde0kTj08Ayn05sLjpdw79x0NXtlPsR1/7LucXbwWF1dVHVlk5ZCEtu2ocb4fERORaW
	hVE2nXk867l1aSrn3hqgI9m7/69MWcnYA6/apFv6mEAdKHS2+bI9y2idGBPWL/kNt6qB9z+
	iYBql5PU3apUcN6tubO+dR+WrSEzRRR530ki1jOOz75oOzKN+zkgueZL3xsvtP9+FuDgeqc
	9dxEIWLYvy6k/lYapu0OBlZTCnLXrfCRzmRm3TwCKg2hf+3d/bDJ8j7SAsaOtNzpU1hrN9X
	RW/BxWLPuN6R9hd3r+vyLcBpby41aQZlvocv+I8fGOodV1e7vKzuxmxjOPqxsL/u8AErYve
	miochZ7PB/ZLPFqVJpt3Jj164ukXJLRaRMHv388jmOLfVnzDgHK4qQrnfYdkg=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
while the same paragraph already uses the correct spelling below.

Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
---
 Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
index c0c5d8ecd880..2f3627bc3dca 100644
--- a/Documentation/translations/zh_CN/mm/memory-model.rst
+++ b/Documentation/translations/zh_CN/mm/memory-model.rst
@@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
    NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
 
 `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
-大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
+大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
 
 * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
   `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。
-- 
2.50.1

