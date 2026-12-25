Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198502;
	b=3zY/cWqzNKu/yd8439bTfdeh84gW6ynJY6fhDRlNQeJOp5dLLgterb270AeS2LjETC8X
	 gDwXRsq+D0YRXgGVaITd905NC2+6kanAAZ2TyBuy/Cg4pba/e0ejt4jvEkMjUpbs9IOnq
	 IJERMvT3bNt6ZZNmatM6URzG8pYondJuRbuc9mXfF7WHonhSQUbTNhOWoPmMcH56RWRX3
	 /O0NEDJpkzTiCTDy6ybopHI8IlnnScr6+syZvyop/w/Odp4K7+L9vfJCVcpJvn5iHJVZ2
	 1VtjK6yfEZu1qFMdMfZ2eIzE8suAMY19JC9wn0e1lRvX3DMC6pl0XMzjey2jrLPGxKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198502;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Wzxv8ePf2A0T8LvvdOmQdNXETv4i4ZCTYUXE1amNXfs=;
	b=LeSmiZlNVaX33JGm4X5fnxgmGdm12XDbmN8DJC1SuFVNnwuuEgy260E8If9CtJbG0fpM
	 GIS0aI7JvKJuKxMEnHcvurAn0nHOQqf0/kf9AtcOYckXRMZHMLzhKkBIs3FChzEuIo/lw
	 xbYiyA0Ul4+mvxeo5e9BZ6PWcpF/rwWtbeUHJyC2cwWJ8jqlZ1wXKO9nqRj3vhhW6mFSS
	 2L1Uan1Mc4Xq4qNjRVNlJKc/eSqHPcnV2LfORPWfaOZrUmpw0nmsQ/M6GnXeopGRp2Oeg
	 xg/wgDI+mA8XeZN8wXKhhuLhLeY8gb5ZMXLEAIBXsbr9Y1D0fWazSUnBgN1vopkG1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fk2TTWxq;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF08606A31A
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 11:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fk2TTWxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Wzxv8ePf2A0T8LvvdOmQdNXETv4i4ZCTYUXE1amNXfs=;
	b=fk2TTWxqdAWddmHs18rJZi2twvHkBCZZriKdV3gFc6z/QHvWrK82x1Qwkj3nGt
	DLKaGmzNk/bZcKWo71o2YKGZq+3u3nKGbnF5thtTVgayVXtsLk5Q1DaDCKhRB1Sq
	TebtuA5nLipwNh8GSPf1txA1skueYUDBAkCjDrIyC5Hvk=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD316TVVC5rGTmCFw--.5329S2;
	Fri, 25 Dec 2026 19:34:45 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: Dongliang Mu <dzm91@hust.edu.cn>,
	Alex Shi <alexs@kernel.org>
Cc: Yikun Wei <YikunWei@126.com>,
	si.yanteng@linux.dev,
	wy@wyuan.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 2/4] docs/zh_CN: Add deprecated translation
Date: Fri, 25 Dec 2026 19:34:44 +0800
Message-ID: <20261225113445.33-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2fee51d3-9fad-44b5-8985-19215d9bf115@hust.edu.cn>
References: <20261219053319.6-3-YikunWei@126.com> <2fee51d3-9fad-44b5-8985-19215d9bf115@hust.edu.cn>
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
X-CM-TRANSID:_____wD316TVVC5rGTmCFw--.5329S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUjb18UUUUU
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBqRawsmsuVNZMjgAA34

From: Yikun Wei <YikunWei@126.com>

Hi Dongliang,

Fixed in v7: the struct_size() note now references the Chinese subsection
"零长度数组与单元素数组" instead of the English anchor.

Thanks,
Yikun Wei

