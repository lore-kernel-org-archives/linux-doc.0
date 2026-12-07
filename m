Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=ElXjVASqfULCjH9911hJseMGOrbIHr8SRebKlYpDW3Z1995Ti17L5rjK+XE1HoLv8bNc
	 pFAhuWwZWLGbDI2jdhOvZ00jUzRAgRRKejU8X0yM+gjqj9oiuAjmZb43ie//IbNcRS4ip
	 9chRIlFNWLBfET7jIQUp1fA+7+Iyx3gEJYU7tU3XcEngWwqWtM07/dX+km/hYGkDKN2dZ
	 EmXOZ4icVb3gClqbrt8jTAY4HEkPyRimKG0b1aT7bkbkrmps8qE+bPOSNf14Sb/7Ed2Ia
	 Hrt7J65sGRM2+20WTFyDJUDby9Q3d/qGR4Gtspr1TGq/wgkgCdZVV4X3GEID1r/Shqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=CQyrflr9djug8dzz7IAV80wGRsrn0lcpn/l7SbUN8AHc5e3Ol4H/HtFmkKWt3RklnivE
	 KlOpEb2//EZnXAjHFyIcEpGiJheQu87S2X14shCbtZjcTbMpN8CYDKXcoW+iZSEaNBFzG
	 8BvfHPNiKMoALMOzCAKHqMk5yNx8S2LLwMAm2gLaDWq93aFum0Z6nEtl4SjL7bFuAe1GF
	 vC8YpIV02Q6nb1SRdD844yxEJMaNexbk7tWT8VWFuHjj/bb5z/aCfM2S9k/3p4ezuSrLp
	 l3egezdarWADtQ+kWepPCZhV7w8QTw3EYch89n6LkVfGQfFUe2dp9kUnU+Y4T2DvYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D35606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921cf98f9e4so18801156d6.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=dirTr2RZEi9WQPWQlarE019j0da7VKZueODvqZoKAhaSMbiy5PTDb7fM8ufmEwFfyF
         3Lnoauj6xWN1vYmJvrIpFNsRGhQQFxzs7aFzgOcSFyc6EW7XdQkEQgXTnxmA3+XvYsqG
         dWHjDAXnjXeLc+kAf1+VC8CEnOPjgpx5WbqfBgScjphS1lEiKJOAiRNm6g2t1ZUqVHG5
         uhBVp1XWwcOo85oz1FcvsEakOkgqcEvf1P49EpZ17UGWoLE7lE4sVDTXLp2VyrVud4Ve
         VDj4h8AoGt3GYrbCJO0r5yrwJPWzuvlezxesXyKbBkedtxgMLtYuIiNXut8benH2dXyD
         7trw==
X-Forwarded-Encrypted: i=1; AL+hErFwTun9WcHOGQsFYDsZAjyH0ROw6UPD6gJqMYznYcOHlWD+1TRZnvxYJ+A0nl7C3SEc6UZek1yR4fQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOlTCN0tJXjGyQG3xN0GfP23XbbRRuSwV5E/0pHTBLIB25Y/Kb
	k4WwISSPvk7EdfJEg0KY+9KhK6gl1Hxl1CJgxd6gVEffsfIWprs8OS/v7jVOr5VdaJA=
X-Gm-Gg: AZFdTZeyTD77YqH4DFtiCeKDPXuqRp2THSgWhRIn0ErDKlkCK2DpkCX1fXkOiJNfRZx
	f0l+j0z2RwdL36MOsdp1J9EbsDn5JXp2O7utw1SwQsDfNz3gLqL+04QSfMqzlk8Zvh+a0FWyQ5u
	J1AYFHOxP2dC0x04MDd72+3J1ZFhntWQ0NTCVWjxBQV03Eu7OuLr8aLu06j9OtfbuIRYrMQcEGn
	N4yjhs1QqYNjqhCtEP2plk0/8eVifVtDzOeUYMoA/2403u7E568ee4IH4VjQiJNQT4WRVjvPNf0
	hZ3eY1DGHJ0YoL1xTZ3cCFOXEvj6ULgC/yfAYP+t4M305FkTrwpsl6VyAB3DbX5OAqi4AQYgoka
	4lcPAS7FjoQGjS8MKHPtFPwLektQtWjazc30LReTk9KuEi7EYTYo8kHwqn8XJ5p5bjJ9xBdxxhF
	hkYAzA5ibjTPwNTKEoOhprMxcBWBIqDKvZInfDXNtWAa9n+j6vgMAE4JFT++B2/QcpFvMC4afKO
	7xq1cOzXOfUw0RclyhG6BuvEsU9jnK/qyTS44cUmb+mxDSUqQBZod9eshu/guYffPojgsPEf/9Z
	MiYOnkN85+v05K0VTYogrQHXyHRo555KVu6anB/1zyNYUH+CU0xHQmGuJr2feTDJX9IJbqq6bcN
	bHRbsyDAiMApqHqeraE10zicB+wnf0PE=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
