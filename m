Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033060;
	b=VgIh/fqqt+x20lln3U3KexcXb2CPYgxILaBrJNd4AeZ7UN09U0OLlY+zIBIFA6iu8jRC
	 vIy6tQznA64xLvIi6kgOYLrGvUSwUvqCdSw9lx6k9pLxFYoh2iXAAM5lv2+O2qMkQ2JdV
	 s2bW0cT0htn6KiIlm1ZKbUalUrXInxfVOkWubVD6+7fIuCELUZuDvcFDoQtiBbqx5HSLS
	 eLcSYC6/244jcQVw469zQHQMYfIwJnyU9wNKVWBvJFDd/1F0/2R3ZVu7Wda1pMqoGQQlx
	 7tjJJSx0WBWs91esuJNdIjOVvx+NRa2oQ/0wae81JEeqSg4P0AupFkQ2oMlNyz6ak7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033060;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=Nwfz2N6C8k/AoUISK+NgsmC6QoOeNJOCjoefyEOLdHk=;
	b=D6XuQpoGUReA7ZhPEi0TKN2nIfQvnH0FOdkazjVJrvn2dO5AGPMv4sTqoRGzwwekZeEp
	 1+FFWzlBxn95O9lzbRul6w4xXjRVAUL4Aq+1ch2EwjvpUG6p/sJ5u6zICZ6zPTc2BubRl
	 3NMRN8cHtdGF9vBTgvbY649+U9ZEdz+TfG4gScjXayjXckfvw212KfhiQjgtBG5ukQNP4
	 h5zCGwnN3lbtfteQFpkCq5ipQ9vCj0/uSS19aUd/LOhTR5u5EcxGR/A3SQbxl1fU62meA
	 WK6hafML+QBYa/LIbK7XF8xKZTAt513Cf763lxNepIIVHQMR7XU8dftOtBrI/4r6izA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Gjvczv34;
	arc=none smtp.remote-ip=95.215.58.88
Received: from mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DC6606A327
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 10:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DC6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Gjvczv34
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=I8naScpqiBzxW1WwkuDE2YJLKGMFdnh6bqmWVsqfHgs=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796033057; v=1; x=1796637857;
 b=Gjvczv34whHnRAG8NJRgWTn7qz5sbvVYmvIkQ7OBLnhmketFhBySkWi0G9EOClmy+w63rTnZ
 0aGJDzer+bYjH7wA+hiG56hRjxWxvJ+Mob5K9UrX8N2PEbibs/nyjTIyHq9P+GdTMkqFvfYHzLa
 Jg9/v+LX6VEm8TiPclQJe3WF46/Xb1GRgTScjdTBVttwvs6SVz6TCGmXQCCQrsl/sU75IyQhfWu
 nZf2rYSot3v8U7GHCfp0CAsD2ERxJCjJZ1aOFVBtcflVWun0Y4P+KaSd+w4N1hN2UhYDLw8ITyS
 L8Hw6cu+WllHSE26/pc8x42XbIJbI9f7lt5abcqigAEvA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1d18844692f3dca1;
	Mon, 30 Nov 2026 10:04:17 +0000
X-Mizu-Trace-ID: 1d18844692f3dca1
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 18:04:09 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] docs/zh_CN: remove Translator field in header template
Message-ID: <20261130092548.650153000@wyuan.org>
References: <20261130092246.922704000@wyuan.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130092246.922704000@wyuan.org>
User-Agent: quilt/0.69

The credits of the contributors are saved in the commit logs, thus we
don't need to repeat these names in the main text.

Remove the Translator template so that we will not sprinkle our names
throughout the source for every change we make later.

Suggested-by: Jonathan Corbet <corbet@lwn.net>
Signed-off-by: Weijie Yuan <wy@wyuan.org>
Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
Link: https://lore.kernel.org/linux-doc/87o6cvrs27.fsf@trenco.lwn.net/
---
 Documentation/translations/zh_CN/how-to.rst |    4 ----
 1 file changed, 4 deletions(-)

--- linux.orig/Documentation/translations/zh_CN/how-to.rst
+++ linux/Documentation/translations/zh_CN/how-to.rst
@@ -203,10 +203,6 @@
 
 	:Original: Documentation/xxx/xxx.rst  #替换为您翻译的英文文档路径
 
-	:翻译:
-
-	 司延腾 Yanteng Si <si.yanteng@linux.dev> #替换为您自己的联系方式
-
 翻译技巧
 --------
 


