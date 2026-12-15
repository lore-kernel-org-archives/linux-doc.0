Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325087;
	b=ycJy/Hf3j+2Q8rthtcF2iP/iEWLUNFIqE1m4+guA4AcjkBoK9wJVTvsoyYACdSIyF3Gd
	 HmsUDWSPqnlk8ygMf/zuPJBxd1VawHKx5XFCYRsRLzPWPxwC8K0GUmCUKoTEdfFHi84e/
	 W2jEiCRNoiCZT5vVwXeRDEtIdZ8GsfjWRuzQQPnS3ZnU5we5gjomp48nZZ62ZlHu/dX0b
	 aviyWpMAhd+ciEHb5jrescrHndQwRcp8u5pvmwFsLVc4GodzRrlkSNNGB+AkKbvaGde9B
	 hvVc/+SQ4fAs2HZDRzYkbBBzJnxzXjqtS3sALVhweKC+PSkdF++/WKGZ3SLN5pUJVlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
	b=kR7ujkBsr7VwpQ/iyGPQJ/3YfOr7iHwGT037dgxCa9K3cC7o3QUQ8WYGEJiiOQSwtXTs
	 M23EseOkOpy23EhoqpRXw/8OlLJHpGpJVcRs7P2pqHG4ZWEah7c++t+pfa0DmrqMx2pO+
	 bQ8Bzy54VtSlcyXxViy9vnO2JB8NcjAOIZqIYfvHkwrSAVu3kN5YIXNtRnYaJRIvm2CY7
	 Bajsm1ZWd/H3QwwU1ifdvSJJiNEC7HlHipUPtjzm6uHJMGsRQYD+FF1dgD3rB4q1Oy25p
	 65MMr/ibOwDUsLww2QTUobKqy+v+1OwfGfoFU+91sqoUU8tdbeoOR5uxX3xpbKjkIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8F5606A324
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 08:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F8F5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8qFzKI0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so2618175e9.0
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 00:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325085; x=1797929885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=G8qFzKI0dpeLgVZTYEygX1W0fcPSwWZ0JysdYQDapWGC2V6FHuv2fY3Ed9AfQ/MKxn
         lXj1dJDNvGi7aMw7Zpn+8xMzFrLvKT85QS4SKz72DEWWl2JhNTF0mX9cRd6kyoUVR8YT
         xbgMBoqH5o3gBndQuhjnMFRPeRZnDcDvhZNwFEt6NoKa3Ad0W62xyA9A+Is+169a8AA7
         Jn1neN4V3fKZnYaEKKxTYxhqowCuUCn8ca5u4t81jb+p/lAjDCQy63hdFy6JP+hkT46v
         l6Bvv7/6vkAdKpgVcYWOOJPkkoAZzXZV8Vr6xA9SvcGK7i3Uod3dFENL3yP9dlXUcdu3
         Eg/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325085; x=1797929885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIUrtD9XWsrtjTBaiK4y+1zmrR1VTN+Nw4st6hTIkRI=;
        b=CRKx9Egq4US6g3A45brnLFB6cYcKLgu0nKpoGsfrzDQ6IBFyCxraeq/CyVaj1nGblS
         s7J6GSIMhRPDQWHPZWo69FqK+ofZ8DOaPrIv2CIyYWLvdyTG7nnq6q0WLswHFfsRVjCM
         w50ZAu7YNBn60dkftEnWCFrjWftx5sayOh3bXtQdq3TTRPEy4Kbx1A365rB009LyhSJZ
         CfU32UQ+fwvlqlzVslAFLXD9NGf8YTr1M/BCRj/ElEhQjE1y0c66lyJCa2iGkAwjHMqx
         6rBNGPXgil7CtLHFoccZ2majGVQgZWLYdCyKOh+5Zfzi0kFsEwwkYuZZRZBY+wb3Iinc
         LlqA==
X-Forwarded-Encrypted: i=1; AL+hErHOaUM42AqwCb0bmuy2I5WJtrLwN9agHRv7kRuTkBXVPUU2gBoSboWXjez5MeW3FsXxBx2HejotRD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NEDMsAtml+VvqmZwMiAmIW51Vlkcyy71a+qzP0qFZMCjsSdJQ
	LKzxduEn6vTZW8YHbUtSLFVkxhhmyOp8doY3lrrjcIqjff55tQuWKuym
X-Gm-Gg: AZFdTZedBvIhyfQZnup011E7L6mjJ3KOhK+qCVGDI9yH6wNIo/3aEDA9FIZ62Y6YcT6
	6N3oXcV161aJroEzKZmhL6vBnJUyBjWMz+SkVQ3wBk/v9aXaz2z0RDH4dxeRbsCX0T4MMTylmqB
	7KGxRy4p5dAtZtqWE3rIz6ZHQdhXHMBuYcXBTPeeLp8YMjQybINCUjgG83ddf5gzQ6O1aQQBcTD
	l6T4qz5akXXB0T5YevHnMbqaxpE4PFHfdeI9f3Zk7/iJEcZ12xe7nIeFG/A/BPpROaluR+u5Pak
	SZZ292ESlSF+AAv69oX9p03L4khNfeC6XCRVgUyR1J4qenkdfxmd3mJukHIWW1bExslfmB1zLjj
	3sA61StgiOlCH3QBGvwu7QAaNAiwFliLAf94vwXORKAXKDBc2CpFwhACTqmxEI5DWAw98lKddqT
	zQZPAMiacphZhXqMIgmTYX9dwrrJ4j0aiMRtjrmO4Ak6aLGv8W5DW+BWRiF2ME5Jk6d0/freIZF
	1A+qQtiKnaOWYaEP+qMfRW5lbN90hqeWqkLERl1y6X7HZWCgIDBJ5flvSBbXbpctgSZFNUh+sBg
	kCEgW7dhv9e8FDe5Udmlgtxsam5kuK0bmB5VqH1z9wluAxwadyiR2Efe2THYUo7dEMP84vMtSy5
	Juz2dTfUcnPPjf38612Vtnrph1UQt1ivIdKMu7V6OPXb4Yx7KJts=
X-Received: by 2002:a05:600c:4f83:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bc368cb864mr151457325e9.23.1797325084807;
        Tue, 15 Dec 2026 00:58:04 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e51e8a1sm2259931f8f.17.2026.12.15.00.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:03 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 08:58:01 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <kfm3rmlpr62yitcwhoh6jqrqpretsbe4u35blb2r6mdbrjwxuv@yzojepsz2mgd>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
 <20261214041146.48b5f226@jic23-hlaptop>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214041146.48b5f226@jic23-hlaptop>

On 14/12/26 04:11, Jonathan Cameron wrote:
> > +  clocks:
> > +    description:
> > +      LO input clock. The clock rate must represent the actual frequency at
> > +      the LO input pin. If the clock source is divided before reaching the
> > +      device, the divider should be modeled with a fixed-factor-clock node.
> > +      When absent, the LO input is driven by a source that is not described
> > +      as a clock, and its frequency is provided by other means.
> Other means?  How?

Well, it could be a PLL or a DDS output or simply a test instrument. The LO input
could be hopping in frequency as well. Will have this description text adjusted.
 
> > +    maxItems: 1
> > +
> > +  clock-names:
> > +    items:
> > +      - const: lo-input

-- 
Kind regards,

Rodrigo Alencar
