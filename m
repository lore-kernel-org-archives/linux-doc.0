Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484787;
	b=M8zDQWm7q8M2uzq7LbMzCJ6sQSPot3KVmUEotMFBB3m/01zSY0kSvhhsrjJRBTbtTjle
	 oYXgXXutgwjV/Gv1B3yw6YqrYVpmTxjitBKZHscYW2weqr0+SitFinU8DtBZn6Or3pG8g
	 DNG93JsT/scz+oP+/UGPe5UKBBNXKQyS/o6pOl0bJdc6yzK1clKdDUVjowifiGuvD5aZY
	 bCBOV6aZ6c84Dex4CIB659RW4FQuMaTwiZci4UkXJZBNTJVajz/AoPE04i2vKEvEbIWig
	 Pi6y5Tslu8TIqfAyG1a1Ggbx86f8PHStw88csmUzKcC0uURyw3aN/unT2tSqwpKExsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484787;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-JNJ;
	bh=BAKt0FmodnJGRW6IrUx5HDH7oNkoOl2xBnejxqvLnRA=;
	b=RQbBU7WK6ZTPqpFMD5NuAzZC6mdjkC4Wnwesdl2x8VGiiuNeIUB7y+Za0yPRreUmSknF
	 XM9vOTM4QotRCCz7tj+QuF3ChSGBeh/b40HOwulKF8F0qvYkvHc/MZp742gGTWfInhRtj
	 0MFFbvfRznSk+LIBiOf0bgz8D3RCdfaoxCk3n5WhOf8ccMfxYWpz0WgHgqM7ZI11x+GL3
	 s5gF4kxX9B0yA1d21FzDeh9+EaqLCOXko2rtn3XmzpgY00ZKTS0xOV9qadnh7sG175cuy
	 NuDbLCngjFfan5cfL5gO9rrN6V7WVncsopaGLaHXkYJjoghhoZumlF3c2fvX6qGsJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shixiaoshi0417.com;
	spf=pass smtp.mailfrom=shixiaoshi0417.com;
	dkim=pass header.d=shixiaoshi0417.com header.i=@shixiaoshi0417.com header.a=rsa-sha256 header.s=sig1 header.b=tL5IXgMd;
	arc=none smtp.remote-ip=57.103.87.63
Received: from outbound.qs.icloud.com (qs-2001f-snip4-11.eps.apple.com [57.103.87.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EAC606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 15:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shixiaoshi0417.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shixiaoshi0417.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shixiaoshi0417.com header.i=@shixiaoshi0417.com header.a=rsa-sha256 header.s=sig1 header.b=tL5IXgMd
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-4 (Postfix) with ESMTPS id D728C3000211;
	Sat, 05 Dec 2026 15:33:02 +0000 (UTC)
X-ICL-RepId: 01a246d6-5a70-798b-80a3-2931820a2aad
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shixiaoshi0417.com; s=sig1; t=1796484785; x=1828020785; bh=BAKt0FmodnJGRW6IrUx5HDH7oNkoOl2xBnejxqvLnRA=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=tL5IXgMdZNlx/XcjKmW0OkNh2dAxOPvIxeMoY1kCqm/3zN1yRFuBykhH1Ag8xhSeCkebk3mFImkEjsZpJ/MqjVnvtVnq/1y6mKuhTPd0VDJViEhDxNZsWB/BHr6pvZ31wCgZjrVIRZzkQzXg80fYJQym254NHDXNoaDQp8FFNI/TvL2iJTwgcOSjVETwtAq0YeRpr6920t8brzBW7I/osEyz9EwNJcAciTR6oo3F8CNXXJ4ZYmMo2Lr5IKa+fbbMrTDuinWNvo4Zym++KjloAkNYgyNn1Glkt/fNQN58NSjRA2lc6rrPd8P9wvkPBol3JI6gLGe1FfCPJWldfk//PQ==
mail-alias-created-date: 1795964910526
Received: from luotianyi (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-4 (Postfix) with ESMTPSA id BD19B3000569;
	Sat, 05 Dec 2026 15:32:57 +0000 (UTC)
From: Shixiaoshi <shixiaoshi@shixiaoshi0417.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Subject: [PATCH] docs/zh_CN: update parse-headers usage and example
Date: Sat,  5 Dec 2026 23:32:11 +0800
Message-ID: <20261205153211.12748-1-shixiaoshi@shixiaoshi0417.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2MSBTYWx0ZWRfX2tmZIA4WKvMq
 SklWFygxZABUIap82sisfflAj7qEGiHm+YjnTekcjyifdmyCYTDdKlf9f2eQZWugXDCVGlY3WSj
 HUES5ahYMbQPlPcppASCrgsS/rOCDFI=
X-Proofpoint-ORIG-GUID: --aBjvFzgHMO5HawdDyZ7kCMqR7RGrCV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2MSBTYWx0ZWRfX7loB1G3tFpyR
 7ZKptedV1o1w05I6g3ZfBVSqYdlk6AIMuptOtc4a36SSymhT1+XCC+8/sIWOg9Xm+fzTT/JTdiD
 smQiH6aWUi+bA8iXWI3TfkbhpSwN7y1/44gM9zHPXbdd4+LJb56Hu7YL53C8RefboJ8PK1n4lPj
 QIYKZLClG0zCNlecZ1vHjn9hGbgr0+yRyKJ1iMbhc9gzpj34J6no+LJXBisK7VRRfjkR/xMxeB1
 jAYRK/RRfu2MfFOJR3JjbFDB28XO0vInwanKJiGAV/Ak78atdT8+PPExyv3Gpwrt4fjkMpQqqai
 MfHJVG3+TgB/nhZlYsUx8XGacjVp0cIo6hk2uLYVENDwM5LCtb7yis2NeRxdzk=
X-Authority-Info-Out: v=2.4 cv=Ru5QvymK c=1 sm=1 tr=0 ts=6b142eaf
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22
 a=gcevSCXQAAAA:8 a=rjp8hoqGDGC-OS85vjUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=oqMsn9etzok6K27UFF1x:22
X-Proofpoint-GUID: --aBjvFzgHMO5HawdDyZ7kCMqR7RGrCV
X-JNJ: AAAAAAABwB/Fpb1SXLHZTBpLLMnARY7zNRUSbSidAuQzYJFFI6OHABB9du28r6ECHjCI4A
 ybtdZ21CNusuY2PmDEqvT1L29u/vYOeaVXnbiZQBATx0lku/88dQIfqRTmpIeab7IPSkK/
 NvdYq8d/vWX1XYdyIHHTgeFwSbRTsVhZxkW9yvySaw22LWCbsjK19qr7A2X6Yr0N/V09YR
 qCccWjOZhbRKSJLxwEKQ1hrBaKAq+xESKnDF7U3og7xjltQ1j+2UD/ri9CpIsReFSW1ido
 W0RbNJXL94oh3OT0AL/7q9vszDYYoXGZGmeqNnqsZyXXuTNS9yGa6wcywPfVbxR27pokl4
 2lgQHhzwicU7m21VsuFajee+XHl7vRLKotFKEsATbKw52GrMc10oUR8HUpfhCqWSpsdAVE
 Lp26cRrzdxiWx3bN+AzTw4sUV48Jc1IZgLdQwJC3WL8vUZVp3jjZ2fxcmzEvz/VIAXf28x
 aebc5GvfVic36Q1FH4Fq8syI/3atcoKdkVBGUgPF6L0Zc3x1SIYBHJjWlCFel537f+6O13
 cMvy9tEdXRmSYYUz+xAoFWQlMpdpTPNN/KcJ4v/C8f4ielojSHvPEZtjlFzcdN4NwquV6K
 0qVpuxyJ85WrmZzyaJ9slnWYUEsRH99QGZsLzLXHLKmx8D5qowDcqXazjjINQoT2G4Ad1q
 jDJoXmfeoskbTCDYvCJKR79+eFimS0W0kRr/uKaKS8b2fmHMY+sHCRD1Fjh94b6MUcQLGZ
 sf07k2pZ9GU6P/SY+YSJdRfLi29zqwUSf7utYWzuucse5cuZ5NJIa/c8jeKWMRxv32xqUG
 kxNwm5APXT8sPkBgriaXnvsH1UdnUY98yEo21iQ1+34SbvWXCh2XYL2n+W+9xK0gkk7YEO
 jtm9Kl9MbFs+gRlzHZTyQGoBLpVw3qHWcuH5eWr4sITmjAJdRn8gYr1NvgtDRRlryYzc/k
 AFc2ue3LOECbEE7dMDomRCeFnYa3ayqlvhdcOYbxAQm7gjga+jaLc16ASPoe3xiKvdn+GO
 cf9i3+LKwk72OHkf5zGWHi0fvrrE9BPyFSdmoHt1rV96LOJHFm1GcMgfad9EIzcLomqu3i
 xo8zdi+5TF84ATANNzMbsDVnbDMHhgIL37fdXuycFGJBwXz4VWq65e5utO7EmVUKeaECP4
 Yokpy8k5FzOtB+ZRSXQXsZ+K1bEwO+zkam6YTlrJOAZGTw+cfB5+s7258JQZFRVg8DqcK8
 bUH6NNVhtztAghhEei+uA68Lh6F4kiXGO5e5hbnBWw==

The Chinese guide still points to a removed media Makefile and
documents parse_headers.py and its obsolete --usage option.

Describe the kernel-include directive used by the documentation
build and point to the CEC example. Update the script name and
options to match tools/docs/parse-headers.py. Map the argument names to
the existing Chinese terms and document the namespace rule.

Base these translation updates on the English guide at
commit bb2e6adb4739 ("docs: parse-headers: Fix script name and
stale Makefile reference").

ChatGPT identified the stale reference using refcheckdocs and drafted
the translation and changelog against the upstream English guide.

Fixes: 8a298579cdfc ("scripts: sphinx-build-wrapper: get rid of uapi/media Makefile")
Signed-off-by: Shixiaoshi <shixiaoshi@shixiaoshi0417.com>
---
 .../zh_CN/doc-guide/parse-headers.rst         | 57 +++++++++----------
 1 file changed, 28 insertions(+), 29 deletions(-)

diff --git a/Documentation/translations/zh_CN/doc-guide/parse-headers.rst b/Documentation/translations/zh_CN/doc-guide/parse-headers.rst
index 65d9dc5143ff..865ff6eb2f6c 100644
--- a/Documentation/translations/zh_CN/doc-guide/parse-headers.rst
+++ b/Documentation/translations/zh_CN/doc-guide/parse-headers.rst
@@ -13,52 +13,44 @@
 有时，为了描述用户空间API并在代码和文档之间生成交叉引用，需要包含头文件和示例
 C代码。为用户空间API文件添加交叉引用还有一个好处：如果在文档中找不到相应符号，
 Sphinx将生成警告。这有助于保持用户空间API文档与内核更改同步。
-:ref:`parse_headers.py <parse_headers_zh>` 提供了生成此类交叉引用的一种方法。
-在构建文档时，必须通过Makefile调用它。有关如何在内核树中使用它的示例，请参阅
-``Documentation/userspace-api/media/Makefile`` 。
+使用\ :ref:`parse-headers.py <parse_headers_zh>`\ 可以生成这类交叉引用。
+构建文档时，``kernel-include``\ 指令启用\ ``:generate-cross-refs:``\ 选项后，
+也会使用同一个解析器。内核源码中的用法示例见
+``Documentation/userspace-api/media/cec/cec-header.rst``。
 
 .. _parse_headers_zh:
 
-parse_headers.py
-----------------
+tools/docs/parse-headers.py
+---------------------------
 
 脚本名称
 ~~~~~~~~
 
-
-parse_headers.py——解析一个C文件，识别函数、结构体、枚举、定义并对Sphinx文档
-创建交叉引用。
-
+``parse-headers.py``\ 解析C文件中的函数、结构体、枚举和宏定义，
+为Sphinx文档生成交叉引用。
 
 用法概要
 ~~~~~~~~
 
+::
 
-\ **parse_headers.py**\  [<选项>] <C文件> <输出文件> [<例外文件>]
-
-<选项> 可以是： --debug, --help 或 --usage 。
+    tools/docs/parse-headers.py [-h] [-d] [-t] FILE_IN FILE_OUT [FILE_RULES]
 
+``FILE_IN``\ 是输入的C文件（下文称<C文件>），
+``FILE_OUT``\ 是生成的RST文件（下文称<输出文件>），
+``FILE_RULES``\ 是可选的例外规则文件（下文称<例外文件>）。
 
 选项
 ~~~~
 
+``-h``、``--help``
+    显示帮助信息并退出。
 
+``-d``、``--debug``
+    提高调试输出的详细程度。可重复使用。
 
-\ **--debug**\
-
- 开启脚本详细模式，在调试时很有用。
-
-
-\ **--usage**\
-
- 打印简短的帮助信息并退出。
-
-
-
-\ **--help**\
-
- 打印更详细的帮助信息并退出。
-
+``-t``、``--toc``
+    在RST文件中生成目录表，而不是逐字文本块。
 
 说明
 ~~~~
@@ -72,7 +64,7 @@ parse_headers.py——解析一个C文件，识别函数、结构体、枚举、
 它能够识别定义、函数、结构体、typedef、枚举和枚举符号，并为它们创建交叉引用。
 它还能够区分用于指定Linux ioctl的 ``#define`` 。
 
-<例外文件> 包含两种类型的语句： \ **ignore**\  或 \ **replace**\ .
+<例外文件>支持三种语句：``ignore``、``replace``\ 和\ ``namespace``。
 
 ignore标记的语法为：
 
@@ -92,7 +84,14 @@ The \ **replace**\  味着它将为 \ **type**\ 类型的 \ **name**\ 符号生
 用，但是它将使用 \ **new_value**\ 来取代默认的替换规则。
 
 
-这两种语句中， \ **type**\ 可以是以下任一项：
+``namespace``\ 语句的语法为::
+
+    namespace <namespace>
+
+它设置生成交叉引用时使用的C命名空间，例如\ ``namespace MC``。
+``replace``\ 规则可以覆盖这个命名空间。
+
+``ignore``\ 和\ ``replace``\ 语句中的\ ``type``\ 可以是以下任一项：
 
 
 \ **ioctl**\
-- 
2.56.1

