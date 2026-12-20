Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=0a8ZW9BiRgAwXgSL3JWMQ9JcttuPs+7j2nNER8qO4LJmxxAvlzmmLrXTvQQItA42zr4h
	 EHpL32sqGbz2N+aTDJ5sTmOQMAchK/g8LvMi9r15wImbhshQmkoom4AFSHlow/EheO22a
	 t2jxhqSXdw9jfb1YMRjZWx2a49Z5s3gVs/OkQFlZz1nUYYSl/9gDGZSf1FGNJC3iwWxeH
	 xrrSMuClT5JomR/PmLe8S775wEtoLtvx5Ti2FdYgEEX9KGC/09ORr2s9CnyS0IaegpBGh
	 bJvgHsAYObPJ9i/RT0XiDzKSAtxRHWfkd6GplxBTquIUvuttyJJqXtm/BLRHa1XFieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=gUvdsNoJO9/4q5AfgUr10DsRJWFcIfZ1WHrytgWkS5bslfu9KdOYLi+gGtMIqO4+S1L/
	 nskl9uW86yBgO9QTCz2hyufFSzCyHCL1ghjJYxxPyYKv1PDPpkY0Ktzg9O0F1ACN5fnRD
	 bZEa562TJaM2AMs5xXp6OdPmzQqc+gCik9RhT7meULWJKbQEvNi3yFVOiLO/rCJvnC2c6
	 akTBauysa7cv9q0eh8Xm2Cipu7jMsiAOjdewOwWKFw5XcQ75WN+/8BT7TDNc/i8MZhUX/
	 22Wo6wFAajSAXE2myyHPf3sLMPgaT0vxKdN+XXBqBzvCu9poCSNry/Os4NPD3xO8flw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F7D606A339
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 23:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F7D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=Okbg6FGtMm9RR81MjxarWRXdQgl73tBKX3ZuuFsGAOM/tlOjmlyBrKt8AhjTOAzQ6d6Kfq
	EssQIARnr/uT20z8LPXvo9iy9vaNiXVt1eEj4ZwtvD8Nu1Z7H0XgaJjhj3Lk7ChoFfwiO7
	3jpC7JZcQTMo32XjMVCbp+puLGDYym0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-180-HkNrgs9ON02DuY2EqorjGQ-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: HkNrgs9ON02DuY2EqorjGQ-1
X-Mimecast-MFC-AGG-ID: HkNrgs9ON02DuY2EqorjGQ_1797809425
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so30551695e9.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797809425; x=1798414225; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=iDNZzVhjOFxQCZzEp5Ai+CtmiLDLXzfdIb+IdyCtgCsJoCQIV/3YM8XXGkN+sEQ8iB
         T6I8vZ6EI/6enU8m98VqnZ9Zj+j807Oa28Becjl1lHOBjiLuMayvWh4CkMbAoVhwr3vh
         n0mKrcsjTZvoUW0UuaFQPGnygbCxQLzw1OtqXufG8a8h/e+PBEpm1a42Z80ghA3CzBJw
         /7v9zE3NFM7yK962KHap7wQ9/IgNyVhQkBt6hFCFY/L/jF1AIk8EUkJIrhxfgIDWmqGj
         yzvoBjD5X+Yy401oxfFn3BVELYmuaKEQcT2Uyca13ir0czzgDv2CSkfBQIkbdj/zzgfc
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=PNfI0JZg6pEpILLXn6DFJEMZYRJ5VfU5oWTt35STKt5i7EdXPMc1d33XBTZkxAlz6Q
         NL03vqazmnjuIK5TO6XWCHCkW09WBGwZlz+v6amXOrhLtgFlvdhcJ2Ddu9UJ0nmkNR87
         kQbuVSa5vuNIZH6sgI25hgD6iD1PZ/5+sXDwK3TMnT4tmONNKpTiT692W8X7xJmhJZBr
         reqmPdgvLo0KLz0cacbVyvcO2gS3TB0yYMemlEJ7Vw0bRIA1+a82+g24Bc8Ljh974DiH
         z6/MhYNK2fQub5vvItW0lHsPRhDughFFBYGei8xbFvpHtziBpWqCNOE/qdirQkQ66NmX
         fWOQ==
X-Forwarded-Encrypted: i=1; AL+hErFx4mPrxA3RVUVblKctN3HLRAjTorpwRRD6rGZtTUZEhA8mbV/rxWb74S4JcDcEqg8vTTChbCqn35M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiNq02srpkGDFS3a7Du+zQlcTwk77k02FYfloH467zk0UuCKyj
	qYsPOKzYEurzJdKDiN5Bp4mbGzh/OuVUdAmjpPT+EzOUM4LPObovuoBNrDj0hAWDE8zRdZVZEO1
	DD4hEcAXG+2lJvX6EKqUIejTRBXy/yEhqIGhf/+j7u9lt2yYmD+sQSINhKx5KTQ==
X-Gm-Gg: AZFdTZfybnacf+G127hwhrMhvJSRA12iiz1AxWTyCAy9OryKOYuU/lRgmqIzBu1nlY1
	gmaW4UJXyRQC0NRCFRLLZFdMtTV2NLqLuXNLO32hiXYXOql7Rr6WosJWzGW49swR7r9BWKYEkX5
	zDpx4byUQnlCRjaZMHjMMCiI3GO34ncNqCaUTbdVOZL3hc/U3dBbPuI2wLJbWmEuNLdpEDfyZUc
	r6zKa6MSK2bQJCID6uwlUy+Y2HhRCWAJFwwbKZ1t1LFDvQYfNxf3Dl2PCrzIwZGfSLT0Z8ZHVAD
	4J07WpsgWwDIzM2ew99elBSqg5Ds67Qrf7+8MUG0y9qE95iY3wbVmkoGruxHkFwFwf0K+uBDABX
	PgtXkyzRkGbhwyfw4mPG/MEfwwkH6JuRUlIESWDKHuCXZebXCmt+deg==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281835e9.10.1797809424805;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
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
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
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
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
