Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934094;
	b=nkiiHwNL7EJK9eDEs48/R8+0JLHZY9abegFDB94ZzFu4r38H6DL0yW4icH7fp+v4heMw
	 mX1TtcEHgbCEc1EN2CoEd55mNVTHyka7D8vomSHLWPogNZTm9fO2fmm5k3FzB52VXGH+Q
	 NmANljab98XlxqSnHjmJJsLEY2xi6oJMZcgnHMvylqKE7QvQEZSA9fHslSfmwVgoGX58e
	 CMi1hDIFij5a083A4uN6u+sRAXZNp+XH8t9IMlCGx3Dk8zFjqin/+vHk7atFO6ToSh/n/
	 8J/Txgu0U2aW1DMF0hAO/nlFBfqaKnE0qgluBIhMojef+ZIYyY9w2m5kVRp7OdG9IBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=sQrvBp1pj7XZEMHMGToyEqh7GzqKRVIOAkHthV1CsdE=;
	b=FayGpH2yvcU+Q7ItzasUnWmBboKyq/TKq5EGbt//+c7RgFhunHj2jCleaJWjvRm41Teq
	 lQ/m34geAPgrz4RZWGPQo9P7YkQnOuxljNdHQHUT40L827X3BbOldAUIh5SIpZjqC+3Q+
	 1xGzSwa+OgmurQCamSI517i9bfQruW2zkk7iucUOzEdbqknlxmYCHHlGy1tjgCo9XLL4K
	 jlmD0i8VCo7+LfnIS9bxIaGp8xEDfi6+B5JEswdsjYqKzdWlguzJKTwKNsyV/NTlEpeDx
	 mHV8HdUjw/3wLFmjKwiaPAbhSFLsVBLrUV8XAg1ULi9o6u/axXBHCYjpmurwzAvK/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=ebsnVg+i;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B75D606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 06:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B75D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=ebsnVg+i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=sQrvBp1pj7XZEMHMGToyEqh7GzqKRVIOAkHthV1CsdE=;
	b=ebsnVg+icEfv8bBceLt40gSj+xkUtGfsZDLpCh9BiXaC3ctLFJwEAnSSJENiFm
	1b+c6HIDGxLaX+YtCVXSDNWUTS5D8YVtO5A2lC13Wg1seFM0P3rD0be1hLCIF6IK
	1zsGfW61hkCGMe2lps2FrMVJfzQTuYmYfeWQADh7yLFII=
Received: from peter-desktop.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PikvCgDnN+1rxwtrvb94EQ--.37949S2;
	Sun, 29 Nov 2026 14:34:20 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: wy@wyuan.org
Cc: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: Re: [PATCH v2 0/4] docs/zh_CN: Add four process translations
Date: Sun, 29 Nov 2026 14:34:15 +0800
Message-ID: <20261129063417.19170-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <avxh6NCMrsJI3f_x@wyuan.org>
References: <20261117115527.27937-1-YikunWei@126.com> <avxh6NCMrsJI3f_x@wyuan.org>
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
X-CM-TRANSID:PikvCgDnN+1rxwtrvb94EQ--.37949S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1xKr1UJryfZw4fCFy3urg_yoW5JFyDpF
	WYgF4jkw1kCFn2ga4xZa1xG34kZrs5Ja9xtF15KF1DA3W5Gw1DtrWUKrn0qa4xCFnag34U
	tFs0934kZF4qvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRCD7sUUUUU=
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBqQyqrGsLx2xW3QAA3j

From: Yikun Wei <YikunWei@126.com>

Hi Weijie,

Thanks for the review and for the follow-up. You are right that an updated
series alone is not much of a reply, so let me give my take on each of your
comments before we go further.

Sphinx warnings (backporting.rst:227/246/415, deprecated.rst:103/172/182/336)
- I agree with all of them. These are objective warnings, not a matter of
  taste. The mistake was mine: I sized the underlines by character count,
  while docutils measures display width and counts each CJK character as
  two columns. In v3 all seven underlines are matched to the title's
  display width, and I re-scanned the four files to confirm no heading is
  short.

Overlong document-title underline
- I agree it looks untidy. RST permits a longer underline and, as you
  noticed, Sphinx does not warn about it, so it is cosmetic only. I align
  the document titles in v3 anyway; carrying over the English title's
  length buys nothing.

"backporting"
- I agree with "向后移植". I checked the references you linked and it is
  indeed the more established rendering, and it reads better than my
  "回填". v3 uses "向后移植" throughout (the first occurrence still carries
  the "（backporting）" gloss).

"changelog"
- Agreed: "变更日志" is both more accurate and more natural here than
  "改变日志". Replaced in all occurrences.

"incidental patches"
- This one needed some thought, thanks for pushing on it. I also considered
  "无关补丁" and "附带补丁": "无关" overstates it (the patch does touch the
  same code), and "附带" loses the point that it can be skipped. "非必要补丁"
  matches the definition given in that section best -- same code, no
  semantic change, hence not a prerequisite for the backport -- and it
  pairs neatly with "前置补丁" for "prerequisite patches". I have adopted it
  in both the heading and the paragraph. If someone on the thread prefers a
  rendering closer to the original, I am happy to change it.

"这些邮件" line break
- Agreed, it reads better on its own line. Trivial fix, included in v3.

So yes, I agree with all of your points, with the two translation choices
made on their merits rather than simply to close the review. I have v3
prepared locally but will hold it for now, as you suggested. I would
appreciate a look from Alex, Yanteng, Dongliang and anyone else on the list,
particularly on "向后移植" and "非必要补丁", which are the subjective ones.
Once there is agreement or no objection, I will send v3.

Thanks again for the careful read.

Best regards,
Yikun Wei

