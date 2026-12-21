Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811686;
	b=kUPwDFocoyYUA4AQ3fPABmDWjkVLD+wu9nGnvh6ljrmndHleWumPvEDU1vG7f45nvuSB
	 IhP4BlXcsMEhFGkf1xt1YYt8bp/kua/zX0vdY5e9Vi5tAQ6o5zyuXoGLDJCmjS5U+cXs0
	 UovhguS6Q3eB1HJXR10PpgrpIKOaAHSTi6j5Uq4oxP21nUvEyf50MR01438RpBuwmrbuS
	 hReFE8uli57KlgTjMcDH03qm8gexyjIOuW/YOgFrtJIwe6P6dajRC17wlq4HfIn9ypmpW
	 79DpaP0daIyybN6U5+2gW0mvT5w8HtYR4ZrQeuMDSKBBMarqOCYg1FppR3a0lT3zkNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811686;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=17wK1Clx6vwioNSuEoFfKGBdqq8XC34yCKTF/cvjF0BGj5TfCrudGkkl/BpsTfsbcvxh
	 HDA5lr3sbLTvhys+46rasW1lQRXe7fDZfJ4Vo53d+JsTH0WfQXyH4N/TXumLbfemZX9Bc
	 WbEkZOzX1SN01UQWW29g6Q6kkJ2lOsrJNY9fn/8nAlx2NkRRvlq12bj7wHcj6Yi8gXw6M
	 u9sH37LI+FlLWGATK/Dbs1FYkwgpBvLVgTItQWdr+iZXFc77Axb2gL37mM+xFUAmQHtzJ
	 oomM1r+gOOmOb5pVa2JXWjnnnksm7Bmp2av38agDnxJNiT3aJ5KhuEqvOHAmzhscJkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpA4D+JE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC1D606A6BC
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 00:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC1D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpA4D+JE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811682;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=HpA4D+JELETYbNL2eZ8gNCgvH0NqUFvwySmkgq9//yQLwCV+q1uf2pTgTL0Azr/rDuiuOq
	xBBhkMAx5MCrUOvTpLjdi5MJQrjhLBTBZ5cUfqPrHYTPgXAo7IiqZJ704qyAk3kawHNFJl
	4IF7the0HXNAhi0i1rmg7f7iQzy597U=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-6TIJLnlZPz6-g8ev-aOqvg-1; Mon, 21 Dec 2026 00:07:55 +0000
X-MC-Unique: 6TIJLnlZPz6-g8ev-aOqvg-1
X-Mimecast-MFC-AGG-ID: 6TIJLnlZPz6-g8ev-aOqvg_1797811670
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bdbc44a234so4878005e9.3
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797811670; x=1798416470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=GXBIqfLzG7ZNnVolM9yR1ybCjvA7I78iijUl3LWI+/A2dYNIiKhemcWGNLo6sKcmnF
         Ik6jbJsHo+N5jsZlbVJcJnGpUQHSmY0FXhbRR96d65iBYDTi3UUJOUmqhaKtJKhhxMFY
         EngqV6fEcPrvuZ51rt9QJhlYvxZKMJWlymwtK8YlQALRLRoE+V6N94Ik9UsG9LBCwMRr
         abUO4XZ3KdKfC+DLDXttbyLUTqWPGICfrdvNwHc16UsD9JMAG170idHEWpkTpVDjUgI5
         qB3ExP2xT1lMiFaBEqEm8yvaYHQgVUYLkYzDb6sT6uNRm1nm5SM4StxI9HADwXzaJBQ/
         9uHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=IM7nKNS4qlMGkWKePION8jL/z9AxYqMK7gB6ico1RQdunG7hal++GjvjOjrqf7qVxi
         8ErOmaR5p2rnNcCJFP/1UV7TlRZXOLX9JoaRvGWmsSvlWLxA33rCffcpbWryacfDUAR6
         /a3EvzYBB1ORuELMqDS2Jv3WpHhmx7fsDmbJl4k3kgceyFA3Fkp/YXUwRC5dJdJFlXew
         dGuEowDmTgkFAYLQlAKZ1ognLFuJI6usdfSdWpkYwalJnZwurhbNxO85dOJXMcufjfxo
         8WLetBFBTupB7eeLACzbfGnQtr7dBSREr1DoCJ5DvPvbOP9uRakxKx0O9SiWiTjX0evg
         lyYg==
X-Forwarded-Encrypted: i=1; AL+hErEz5Wqv22OlKDjpKrBm/CxAQHzmmyAcflESMmbzsPyOTEH4RpDlApYTodOopQYZYVHlAD+oZuVe5wU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEriKELvICSDxTJFaPw11O1v2vl7eo72qPwrbhdze1QBuhNwyIp
	NTP/kCcHXBt/ZYefuARyzKk5p9Z3z4mRHP18u1tK75s/sr34v/i6H0Q0TQSFWd6yyjgoT5LacH7
	lhK1DsMiw9JrlWt72y6t3mHQcEbPjEQ3KlRQRgikkLRpP17EraAJHBP7UARd3Mg==
X-Gm-Gg: AZFdTZekw6obeAvabU5IwwBcMYcBcsATJBUG5wDLOEn1Zo+zSaf2BLFbV6N0py9Xsbn
	qFDwJIT1HKywd53Zu12Fo2SiFnAPQjYCeiBTKp0sglIvy68p5CAnuNUvur7IB+a/PhX3ZzeWhsg
	8LAIV3DDlfJ9QH/okE6or6caRdqZZh5kDSp/Zf9N7wYIcr2IGLbT+RjpvbJ73uUGGKWKpdlwREz
	684xmpRg3FzRMi0lITp67PDp8BdPvEX2BnvGO7rFLckFVRrczO8O9TlXJKR16LWIhy8Z1afDTyK
	mq/varwnG/sO5EDLw3cxvcrknX9tsVpcS+e4iQSEkI4enMd1adyO+jTuKEN3Cgsf0DCnfUWS3R+
	giNCXbNpca4PDeou001DI7sSDC7OO7W47DOSZ2HGt2cwKlC9Y7HONUQ==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662095e9.6.1797811670201;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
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
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

