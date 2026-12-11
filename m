Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015979;
	b=cib+C+ZdJiBTnuElpL9PjCNQALP6BZ2CFZJ+mtE6JdOigt2fxZ9Gt/NXzMK8cIQcfN4q
	 cb1khQuD2qrUx7dmK+mFLQ0zuqZRHMEqJKn+O3HV3gABxUFNlmDOKIN+yCcBqN+7CHxIo
	 yKIRfokIUlDlZ4DframUrmi1alZJzaosuidL7XLYrkrD/+/PsQ10lB4oUtEF1qpUkHeNq
	 z1NXx3ki/A32M0/9YLFK30ZYtzypYjaDG0xaTM32rCZ0WzlpFgWz6nBOeDwPFHnivwa2E
	 5RR6DUqm+oi85f2o535+ky9EIMjXQte7fP8nqnpVi1FuIs05Eqwp4jfTTADXKpvWTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
	b=ZSHnvnIcxBWyUW7c/zswXK8VIZVSFfEeESq5zlyw/kmA6vvS9ZyPvKqM5E6nM0zuBqG1
	 r1l6ZZmw1d7XZqiOpNCQ8SnaTd+GsoJcU5Mf1EcE6ZpXETZ7lLnWlyJ5UlG7fuGrn02kE
	 4eJiWqYc4N/xaAnRZoN2uKhAiEExtI0/wdFFGGLfllZQyCwPI4bzP9S3V1pgpPIB+I4k+
	 AoNJqv4eR2VFhS+n96BQyi1uNd7CcqhVR5QqzcksA4WRNzHtjKGTobsbQ7zGw/98gDICP
	 n24bFbp/5kUy/mkmM1I88/Y58CODbnak9hg1OVWvAJ9hd/YZ2211ao4VJfbdfUUinLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88978606A32E
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88978606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so813138a91.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015979; x=1797620779; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=XU31C7xLyzftPfCV5SVYu24dtTBNcvoA8knWxryOqSV0r17YS7Djcwn/nT3UkzNpsN
         Lyo7r8O/Zuwzx16FvCSGOvaIatKALQ1DessAQUPSBsqL+3CkcxXWC76SV6BHWdADWI3r
         yhhDz6795qvXMEaVq+sJAMXON172aRRHMLjy+obBtmWB/e3w5PzYr/zKsgV+M73izdJS
         DTV0duneV55T3XW//ZQV6GiH7jbHQqbNwVGZqOvp/4850G6P89Cq8lZusCB2cv/7E933
         7INv4q82tk6RTr+vkVqKVEN0unDbwIT42PnsemYMoEdf6WQAXwI2+kFBap6Ma4JjzHbg
         8wkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015979; x=1797620779;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=TCnoBZn4Mfb3fdm92qPpk9QOXzeCQCoiD3uL9g06MdWvbvq18OOzWHovbxx5i7/EiX
         IgI0fqVyUcPk+76fwlGcSj/3ZqhCAan3RSLiwnZ6jdZ0VvI7vfAdOHzrtXbX+ouDt0N8
         n8HfkOZRMdEh40Rhz8+bIIOfYxicR3Alsl3Rnr35VNijzf4nMh3g5ck6+870L0jwDehE
         ba8XB7ezYIa24MQqw+VQUn7X1nitoDZTdL0anGsyF2Tj6fRN7MWTNztuAvdl15GAyEno
         TLVcvnFLo+egkn6LGRzhkx0XVhb/i4ZK3deRgUAfeMOH8lESXwHFYLcJ37vZkB4xI+kE
         2ovw==
X-Forwarded-Encrypted: i=1; AL+hErHXEbE1R44E8AzInjxQig2CKA0Ltk6ETaJ6XDMEDN+EomrCrecN5iM7hA358EazFu/9Nbcx9rmVEgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy26jkl7OMcBVu2U4FA7w2oAPhNk9Jq7zQA+EqyZNYa31kUL+H
	eFr5CLCm3Xv3G8/JX9YmPvGvy7E6lWL7nkNWYSaX2/2Najmorjt60vRSoBpA1AWWAg==
X-Gm-Gg: AZFdTZdwqlZI0t2T7oDRP5E14AcY5b79JBrzw1OMjJuYhPufFoMzfhocEBggBAgN9gr
	htLhE2cLbJzdNAdX6a/rtazBvdMFP+6AgvlUw7tLdXNboVWxA94zOmSqvqdnJ6p4kfra0yh7Qqx
	sWoENtdahhefu64fKC6RpGRkCn3ZWozefY+awwBRTDJdPpV3RtmcEGk14elbr8Ho3HSRpfklxnK
	7wF39kV1Xhy7qOq+RgF9RQD2h3goNGq0mzXFShdqZlUzgz3jIXfDqHzgwRnMqMhiwdRocwO6QS0
	yI/wMzq8tKVK2e0COTJxmyJwrBVlbUqdypgbzjVv7CQ2vRBKawVe44VSqWSk+A3GAOIPoRAtdL3
	cHS8Vi0BtYSfQxqn86m+ziSHW+T1pio+/1uhN1ANwAiClsnE+8rIXTZWYj00Eg+rJB/W/cyBzvw
	Xs1RldcSiKb4aNNLLI3hu6GcFHLiZHZvEhhcW4Flgb8Us+04j87zNEMKUqDq0/J1UNj0qtun1Pi
	qxH05COcyAviwerjgewg6Sczl9RxoqfxcMZwsg6+VK+2MuBqvtdiRSjXgP+kWIL1D4GcP0/bHQQ
	MMAzJpgG4NtWeOtC4tK1RkqbgiwF2f6RG8KTsc8DjcoLIGm0o4sOfSb3ttuujf8icxaBg8y41Ac
	JT7YqDgobTA==
X-Received: by 2002:a17:90b:35c7:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b8ba1c734dmr2801764a91.2.1797015978399;
        Fri, 11 Dec 2026 11:06:18 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm4899854a91.10.2026.12.11.11.06.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:17 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:06:17 -0800
Message-Id: <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>,
 "Josh Hilke" <jrhilke@google.com>, "Keith Busch" <kbusch@kernel.org>, "Sagi
 Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
 <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Jens Axboe" <axboe@kernel.dk>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
 <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
In-Reply-To: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>

On Fri Dec 11, 2026 at 10:38 AM PST, Jens Axboe wrote:
> Going to agree with Christoph on this one, what's the point of this? I
> checked the commit message, that also doesn't explain WHY this is useful
> at all. That's where I'd expect to see it. Also puzzled why networking
> has added a bunch of those, but don't see that at all as a reason to
> proliferate that.

That's fair, the commit message could do a better job explaining why
this is needed.

The goal of VFIO selftests is to test VFIO, IOMMUFD, IOMMU drivers
(Intel VT-d, AMD-Vi, ARM SMMUv3), interrupt remapping, and interactions
with KVM. Basic tests (config space, resets, mapping/unmapping) work
with any PCI device, but PCI has no generic way to trigger DMA or
interrupts. To actually test DMA, IOMMU page tables/IOTLB invalidation,
DMA faults, and MSI-X delivery, we need a minimal device-specific driver
to program the device to issue DMA and raise an interrupt. The reason
we've been adding more drivers in general is to enable more developers
and CI systems to run these tests on the hardware they have, rather than
limiting to a specific NIC or accelerator [1].

NVMe is a standard PCIe device that is present on almost every modern
server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
Without it, most bare-metal machines, especially AMD and ARM64 hosts
without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
or KVM's irq_test at all.

[1] https://www.kernel.org/doc/html/latest/driver-api/vfio-selftests.html
