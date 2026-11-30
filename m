Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052114;
	b=dmZU9ifUQLWk1I3eogcEVkguHi4LnLeP+RTUN5xsbO29rNjwRtoONeQ90ge8jmr5L0If
	 PLpcvLmzYAwXmp6cx7QxTzDMinmnYRFwzpt7BGcZIGeQkMSMq0u6iDDWaZWBpv0cWHjnX
	 WQ44m1ii+F9QZSGuyhz2/84Cz9woaOZl70r16qpykA0aENKpwyRx/pI6OsgsckfczGQ71
	 NNeu3aYqfllMs0v9921aky50K5h9eID95PJBcLWERa1VzIeezKaJVlnuavwt1Lj6K8IBd
	 zhwZoAVHhsVwP3vL458+vVq6eKQPqjTRmre7K/Gku75Rps9zFrq8Wbjd7OfGfK2djTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052114;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
	b=u4fvZ34OywbeN+AAHwaVC8ReTcDxQOchmdFSgdvzbmdGt24ikAY1mvuo25j+7997llVJ
	 ECl/9E9jeXiT/XWz04yX9Dghlf1BFv/4vEUruxp8Qf9CCFe1xbYAAg5SpEZqE+V+EtF8E
	 /0Jn5YzEY0ra2N+oeNTPsv5elRYoPYT00N+LJo9EbZh2tfUOIbCBiJdv/fVQOXZ3uSVIJ
	 EXD8r025vtQ60Fosvocj0L7vzNjpESnTjPGAAl69kJAE+Hv2WC8YA2ov0ME1fQ9P1eR8G
	 /oXEfTcQADFtzfC7wydHSm8dXffmQ7S4nU/ecnX9DaY1KG+gXmBhzbr7hsaCQoSIP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eus+xZZv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Lu9Meflt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D572606A329
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 15:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D572606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eus+xZZv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Lu9Meflt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796052114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
	b=eus+xZZv3vu9A6fC7Z9qBLvo9RIibs0+p0+omDX+VBf64h01PjIh9Xxs/LUDJbd82Uwc3k
	/Vt+QoWkuzYKdjNv23q3LVT/xN5tYkuyRnI+79/okO3qD9vbyIU4Fpu9id5K4pkgPCybkR
	NKhJDysEkvwBPmcjwmi+WA7nYmLHuYc=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-353-kfssCzoQMD-pCmt8BIkEWQ-1; Mon, 30 Nov 2026 15:21:50 +0000
X-MC-Unique: kfssCzoQMD-pCmt8BIkEWQ-1
X-Mimecast-MFC-AGG-ID: kfssCzoQMD-pCmt8BIkEWQ_1796052109
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c505eecba6cso799700366b.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796052109; x=1796656909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
        b=Lu9MefltAhcSNUm7tysaXdkVXkoQ/E+GCOosFq76AP+tZYcjGRhQloBa2+tTCa5xW/
         lZcBVwJmcAWr79Dc9Ji8Pg/lbKkgmV9Ws++bqQ2im6UTJGjYnO2aOeFZbUeFdZo1hmMb
         qUkgVHmz/hjraYxbkV9DmvzOU3vBU6slc/6EBOtWZfT0zZEf0MX8iN2VnL0NDecXsK1p
         yWT0+72dXqRtopUXDQ7UEmGu1a2SeTKYbMo5cx3TCu+hpl8mo8zRxhUhY0s9u3hv7/Ln
         kTd67tpmNXpje8AcNhuqRqtq/FQ4w9zbqMCxrAUn5+XFru3fXOD5ySs05seNcfPDSaBW
         rvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052109; x=1796656909;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnN69QVSg2lux0FUos1rPcnEjVrcuDiasQbnXYHb08w=;
        b=yIHaP5gH5rSec1/OMOmyYxAsv0ruHD02ccbuA6p3iemQb3dZtuXzwb1HUrcASgAv8w
         BMo6w7W8XG87aJt0k05V5Ifs3GLSXoeLMwt/vnnX269eD8lxCKwF3vnhTfOmtZ/dBkuQ
         5/ZY3+p2CrpSeF6IHmnF+3Sy5PTe/4Q4QEqdDs2OIFkw2QD58pCoKGiPWz7XRJMz3RtO
         J2avCT8JcdNt+peIpl9F1kIHzmTF6KbhchmWyHg7XKa1Ix2q87HRZCqYvxNIIWhl5z6w
         5BCH61sKBDiXTMY0AT2nwZa1VrdCzMnNjFBY6tYCP52aaZuiwB3VbX3YtELwHYI1F8Vx
         5Qjw==
X-Forwarded-Encrypted: i=1; AL+hErE4dQFUCctmBlrkrtSoPrQFwQslFidKjOb68Y1xu88QEpopcInSTXAxg4LvIw/6a27Jr2Nlj/CbGNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hnD0+N4rgzvtDDGD45B0Z1xB8IJC0+4STvrwDt5cmv2cGOURI
	as3pKr2Rg7wy5DhQrms2PbDEyire8uuRM+wd93XSWOpwdYo9s/WAQy9uj8vj839qZdSGMA6CDVi
	P4JOvk1DxUFFLhUmlRFd1fH3eYOKZoZdMmffuceP8PiirBWrpzHFx0iMTVdpQgzdojNsCB/6g
X-Gm-Gg: AZFdTZft2CjX1Ho0JQeuH0yStddJp4XFpl7Ra5B4hUVLzvkNfj88BhewT0f5MWZ/ABL
	sJifuMUJmmW+m3/l7Kisrx1EAc77owxDzyf5ykZBI8k7D2JsjwFP1ENIhWGNgrbfR+3CgxkzP+X
	HOuCUHYzTyro80cyA0Pg12QwvIRgy5lGkqYXAmIM73dZpuoq31easNbuSY84VX+YtkdXfauyEpQ
	VXeGtoLjTKhpG1Zg6CD7jKdemaKLdd0hOM1zp/8+/MgyoOmj2dCHNGnNzQD0I3aRCPVgTrWd8QZ
	RlGBLDcdDRRHlDYD8d47KykdrgKF9+RAOyRtSOVN2/aGhYpDt8vSQfEF4SyMYzR6dVZtQrkzIr4
	W6u4pgps7v7cqVdB75sREkMcG8gBc2JdJX7HM7ikq2YCbbXQIYKLi9K6XT9QDrC3x8RwPTOL8rn
	pS2qkzgZ3kQ6ToiaPArek5Z90kKewBgJO4NOo0JrxQsXjUd50fZjSG0j3tzzQ6xlr4FoyYUnm9i
	D8hQzNUdcsJpzsJkNT6R97dK3Eu28RdmCMIJ3h32tiIu/DL7/p8
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr2600259266b.3.1796052109244;
        Mon, 30 Nov 2026 07:21:49 -0800 (PST)
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr2600254566b.3.1796052108671;
        Mon, 30 Nov 2026 07:21:48 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1161116466b.80.2026.11.30.07.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:21:48 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ceph: add compression_hint mount option
Date: Mon, 30 Nov 2026 15:21:46 +0000
Message-Id: <20261130152146.4170099-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1795399963.6B03A118.004.4jXqGK1FBjz36gl@fangwg01>
References: <1795399963.6B03A118.004.4jXqGK1FBjz36gl@fangwg01>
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

Hi Daolong,

On the classic replicated OSD path, SETALLOCHINT can create an object
before WRITE handles a newer truncate sequence. WRITE then treats the
object as already present and can extend it to the truncate boundary
before writing the data.

For example, after a sparse file is shrunk, an absent object can have a
3 MiB object-local truncate boundary. The code path with the hint can
leave that object at 3 MiB after a 4 KiB direct write at the start of the
object; without the hint, the same write creates a 4 KiB object. The extra
logical bytes count toward the RADOS pool quota, so later CephFS writes
can hit ENOSPC sooner.

Please preserve the missing-object behavior for WRITE’s truncate
handling: the compression hint alone should not make WRITE treat the
object as already present.

Thanks,
Alex
