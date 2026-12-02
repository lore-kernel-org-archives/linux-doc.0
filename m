Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247269;
	b=3z9olvcPsAAfbDQCnrsfpr9I+vQ7ZaBz5ce089drwLiiNXFyR3QNemUMCvRQJigkVJ0w
	 yhMWEyoBuvt1OrYUJd/ETJ8ScSe5VNqlazC2LDnQ3jxNRGWEd0I5qG782yipVz9vag6Ch
	 OTpENF6vZyKWcyo3TzMqflpZyG5mgkg48Tj8jOec+yOCNslkbnCTfEYhitYC514owQNsk
	 iJnUJD/ModZU+VIRCooincRNdKhmW47QZPOy0FOGjZaWd1ylwfstj2IgscD82Lw7PUmPG
	 OFnnlabxTvUVEMACInWkZebDWenM6Z6EPdDMgvdmODEpU+9OKEWzJid6SKNsw2TMwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=;
	b=lQyW+jjaXm2ereYE3oexDm9a93nySxzXsGGYarhg7V7zaL/s9r+22/ryK9KH/HGwdRod
	 reGvzrHc8SC2y3ymdFb1JHzD0WNzHb/eHQToXzYm0sebui4qbMqXX2oBlsnbWuJYNFQT9
	 kp9VeKsoByjX0ztY34kN73tMdHA3HhqyLpzqGuoNKTY+9XVGccc7eX+/rv1/+49wbMZiE
	 jLA3d5mHGP0aJFk5sRZXprIVzk7oTREu6UiJkkWW6o3cL9Hr7nGIaL8+9PbWZXjB3rVaQ
	 8eEQrQPN9ZbaEXT2KlmKCALtJjoLjPmCwRpaPDJnO+OIFpVuwNFIMWlYG4K3iuKOJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvGkwi2S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BbIJALJD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C37606A330
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 21:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C37606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvGkwi2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BbIJALJD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGxOJ125032
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 21:34:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=; b=gvGkwi2SR3qzO3WZ
	t1FnAT0htujBdlcOcrcWa8gI5WW+pCDOW8KUPk3NzsAjMenWbR5nQnjUYTeWZ2MZ
	M7kUP1ecLoTJk0eWaG6p7ChTB9ncssUYgVyGq0uDXikGwuAaUPkEX6kOJ4UGKtXD
	OlNGHru8wTg9FugIzFERTyGaYwXzK7Hw8av0ugjSBanzhiM5Hw4jjnp6DaXXCWMG
	/EtZPzBbun9qI94fAQjwxSsyXsV+41D8KQMOjwC+1C3sao+aV86qAF6YYL6QqgxW
	lq3lGVW1I+euUYIBneHIPPXH8nZ87jSwBoWql9DtUL0WDiB0JjGI3O0kHvvQNEsH
	21FEgg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ehvkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 21:34:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so11929205eec.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 13:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796247267; x=1796852067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=;
        b=BbIJALJDCKy6EpTnqMCExfnOmKCqYtmbzyCjN+oBL5b1ALxMw5iEHgDMtP9bfxAVg1
         Od3aFobOAykBq79hB2uphi9+VmK1oNvvJD1HYVFRGgI70s6WAucPKj9JdmgmnFuhM1W0
         PuvmB4jI6TpslQfKIcJK6wNcqDKBiyH2OfIoX72iYmVaFwIHljQK751qiuRQ9xbvCfLb
         dnSrCkDwE1j7T37MSrcje3E6WN8e2R4PV5kwWF/vDO9weShN8gCk+XQvTz6IrQzzMO/+
         bS+MAYNs6mMf5WoXXqbkWiRz+O8WKYM9JBqzkptJmrDWtlvFnzVibLqkytoxAfZz6DyC
         KVNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247267; x=1796852067;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=;
        b=13kcDjZ5be6K0vKOonTTJvaRBGgMwS98VnJfreB8FP1T0hvvQimj/w3ZXoAPlCZf07
         mK3iWImqUBFyo0//rpRU/PjXgERkN557y69s7k2KezYo1Lb0LxgqZ2JWmHTWugV/2uua
         Rab8y5L0Xhc9/y3rc+RiFyGmXTsxu8othy4XqSjEkICH/5MEtz1lP4aFAxG0hQ1B5Pa5
         6ixuW7lDcG+L11anKpmCI69Obo9Q+uszN1jlbxYnqMvU8xlyyXWmKwGZBFY7qUEZsMyw
         DccEodFxExuwKH9VEm6o5gGJc3X98QXp74Ethi0bXyPArv8fob6nroaZv8ebzJ2LWinK
         OXBA==
X-Forwarded-Encrypted: i=1; AL+hErFFs5RaVaMLYEb+3HlH9dstYNXMzFMtwpHZr9/LpgPnH8WKLhV1ylxfjiDyAhoHuZSoe3n/HIrTCZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X0XVnuQS5ZrJxtA0g0ZjhSZe4dEeJnoWiKvZG5du86mAtgVgi
	XIPJGowrZAiy/bofMC+SQSOoxn1KEh0L8ebSAuQ6CfOoFFDVWcYjUA5QFpkR/QOhxYnDEgiWRyW
	XzV92mE8NsQoGME99TF/BcQJneDHDfyp4J9+oLMR6VLN0q5+AnEECuK5dtrlGlz0=
X-Gm-Gg: AZFdTZcTf6MNgH5syzomcWnF5YgEB/cqLoSPxfXUzyhktfzpJrNQVvPyCJVCQVosmiE
	dTP/ovqRZiav4O0EZ6CEZQwh96prBbhyeS9ihuUSB9C/VnrESK9NC767xTDbOiJ5j2sAMYZI63K
	D3aTx72qr7QbFlhHKnMDDlihwJLoPXs5iXpZ+4QsFwzhVjplyeRCUNRsynNYsJzI4ANGlzb0F2O
	ibO4G4D52l8qHxszX6SPpF7ylbq4LZp0MBF7Vv+UJ7jxpTifEt7CSf3X33m6ju2mzkPNOiuslCv
	KuYLTaueg9PyQjNE4SSnycz2HixLH0daxg+rLyTqsXfsuBhMo16y4xmYCyleBijNSk8w9YkhkpG
	3HKaUHRjBZYAmyhzbSjGln1vPxLBpI6qxqbHZLRadtxZD80Y8Popuwun0kD1cruLpWEP0kSoELD
	mOfRuslYeMvesaznrC4N4lz7NNJZM=
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr26366023eec.41.1796247267424;
        Wed, 02 Dec 2026 13:34:27 -0800 (PST)
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr26366007eec.41.1796247266979;
        Wed, 02 Dec 2026 13:34:26 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm47454691eec.27.2026.12.02.13.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:34:26 -0800 (PST)
Date: Wed, 2 Dec 2026 13:34:21 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 11/11] efi/arm64: Implement ARM64 DRTM in the stub
Message-ID: <20261202133421.00005177@oss.qualcomm.com>
In-Reply-To: <11-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<11-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX1Mxr+hykV7r4
 pOBi9hjVAr4lssWWWfoj/jdrWLjpDJ1NFBzHWrNFrGdKmB5uJb0hZxvFKfebnNsnUujbHpPuI9U
 EvMzxVvpuzKb0OiHwmPaPsq8VyRRddI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXzgxOlrW2Wtto
 wDp4tLP0FC7UyWel41/NDRMy7gvp9Q7XNQNG0Tu3pgu0hKlxb4jWZNeKYVrydgLt7c6Tl9Es2gl
 eAj7fYzv5WQ1uPx6SoitV/2PWteOyAmc9L200SwueKwxrZKP8rY52mzvRNqp9udfAuRHVCTaqLH
 I7E0KwNDX3Tb7NP0Poz3izaLAULjPtZ5bCTk7LjIk6UeuhbvX812zi1geBSpNotcKeU7dEPfSPQ
 01xrOKjkOcYvFOwjmghl/pGxnklrjXIZMveOs7rlWAz2awqLosfkPC13EIjf8OFAZZy0pYdyTJd
 HStwsbh+kEx0OzF+Uvrj9lfy2eETlN4cTtySbHjf7YSSLCsjsYjkLckH2wwmLKCd+4Q4WRfnv50
 Iy4nYtoKdMq5OO1N8iGEfKvpWYPFB2610N1lBS5fjUAnqu7Etgtf9Oz3atOM/xFFkvweuQ3BcWu
 RyOH2NV8mhDifPbcunA==
X-Proofpoint-GUID: V9CLunZ9WW31YnvCUOQ6e4eBDjEdFg5D
X-Proofpoint-ORIG-GUID: V9CLunZ9WW31YnvCUOQ6e4eBDjEdFg5D
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b108ee4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=RkTgK740hJReAd0VgacA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020085

On Fri, 20 Nov 2026 13:52:04 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> Provide an implementation of the CONFIG_EFI_STUB_DRTM protocol for ARM64
> DEN0113 >= v1.1.
> 
> First, it queries the FW for support and collects all the
> information. This is needed to compute the extra_size, which comes
> from FW reporting how much memory it needs during the launch for the
> DLME Data and DCE-owned data. The generic stub ensures there is
> trailing memory after Image for this.
> 
> Then the DRTM_PARAMETERS launch structure is computed using the
> offsets in the efi_info.
> 
> Finally, the stub does ExitBootServices and calls the actual launch.
> 
> The feature discovery process is deliberately fairly verbose to help
> debug any FW weirdness in the field. Enable it with efi=debug
> 
> It looks something like:
> 
>  EFI stub: DRTM: interface version 1.4
>  EFI stub: DEBUG: DRTM: TPM algorithm 0xc, TPM hashing unavailable, PCR schemas 0x1
>  EFI stub: DEBUG: DRTM: minimum DLME data 73728 bytes, Normal-world DCE 0 bytes
>  EFI stub: Decompressing Linux Kernel...
>  EFI stub: Generating empty DTB
>  EFI stub: Exiting boot services...
>  EFI stub: DEBUG: DRTM: will launch, selected launch features 0x0
>  [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x000f0510]
> 
> Eventually the launch'd kernel is going to require built in crypto
> libraries that match what the FW is using so it can validate some of the
> information left behind during early boot. Refuse to launch if these are
> not built in and build in the most common ones from the ARM64_DRTM
> kconfig.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Naturally I focused on the important stuff - see below.


Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> +
> +efi_status_t efi_drtm_prepare_launch(const struct efi_image_info *image_info,
> +				     unsigned long fdt_addr)
> +{
> +	struct arm64_drtm_handoff *handoff =
> +		efistub_drtm_handoff(image_info);

That is under 80 chars on one line.

> +	struct arm_drtm_parameters *params;
> +	unsigned long measured_offset;



