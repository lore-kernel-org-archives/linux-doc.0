Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241283;
	b=ed0+Rn9xBt79ExNGE5aTpIEYJ56jbc0tVKkXbZ4p3GOmrgOm1jLVQDnZu4ofH7wgkpf8
	 RkKAnpZUXJoH/bRoyKW6PWGWiy1LgXPqSq6RrLBYs4L6hmsFOd6vcmwxHKN3a7+DySx8T
	 YWVnhhmEK2wqNaY0j1+bDpjzWKwbnwCL9f4StnB1/I7WziLIkJocJLfYaJBZdqjvqUi+F
	 LfysJZKsp9cNW/Ca4IszMrVSX7RTxog5mbmnb8ApPGt2b/hpvsgawHIBdLkqIraUDJD1i
	 1poTj3Ox5OwwrWX3OjI9uxMz8Hbd8Kly1iNhUxdAOOJmSh1VAhl1g35fWvUMHgMNUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
	b=YErwHEOZ18x0OGGMVXQr4a7Udr3Lgvc55TTZQ7qah0Z2dMuPItcWDGjmd4bDIQA7v0wL
	 S6BrTnxpKDwYiji66jMv6K0DB35HNQvHZVrjBL2KstntH5Bt3E6+HQog4jCizWqwgPPIh
	 PUXByPfONqR9m3FBXMJzG9VjbPj6q6mjJXsmrKfXoOY1MHyvF1tyC/FDom+bmSz0D2dXI
	 2H+dacYU7qAC6t8TwR2rUU2RFyG1LZ6ktuicCJExFwLI4iTIlBoQY5hS6u77Zy4swVdww
	 N6bWfBObTV/tKyjqndyaPKwOHFt6BPnFyHfA+sVOuBkyDFAL5bLQpxyTVZNfMhCunXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eb0GEjdR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2732F606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 19:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2732F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eb0GEjdR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IusA12497648
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 19:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=; b=KgTLQcBU1MojGgQL
	Hc1BZjV4Y7AqskLbcSDsV8NW+UtN1HxSp2rvMaGIgvavK1FRUjI8FDiw5+mP/oNI
	kIKZYhUAavd0rwWrfOusSbg9vEV6YawUF5GtTaGj8d5MuMUd5Wq/f1XGTLWvjmwa
	VoqupZoOzXMMlK8oIOdOlQ49uDJAh1XII055A3eaRwjmDGO5S8n1tXVV5eXGUzJj
	Z5XJNB9mTdqAXvn/smJWRas/kGvq9iaoukf8MkUOGJqyxQXqJqDfVeaHAGQLGlV4
	MBqdXrDcJi/W7Kk2Qjm3UJ0PbP+koJ2/+MAyvKX7LuXgC+GfuS0dqwwdLEL9NYOv
	E/JAsg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1y5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 19:54:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so20825811c88.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 11:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796241281; x=1796846081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=Eb0GEjdRJBCt8qQw1vhZVHy8WoujKorc+8gkRYZh903IMnZOa36St2y4U2Wg/Mzbaw
         0Xhux95Rp83pbPg8ft++bqe403oyt4AhZHi9M+Dc+IFdr24sxXgwn1oug/RHtglT2BWA
         8y533cmuSxd5UK84+ED10UyiCnqHUIBf5V+3pLBQ6qPLtytaeMR+nxOqtVpGXKTjZqFh
         Lks+oha+YL8sUYCNF1vwLUNmc7SGc4djXhSI9NpYZMQJ2RffVtMYpYMikQio8tByiBiR
         M6E/gzXCzhrMO2jcodr/4svwkvjpzK50DJYjpbykr9Ld4PWcK6yidv8DRF8rFnYuG4Hs
         7i8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241281; x=1796846081;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=XmRgJoogIFx18lMFgsRVoYZO/wqDIzetQiwzerFxdY8Vq0xYV4hncxBCvNS4VmFMir
         8UOEjTTFEAB3cdYK36+9K9fe7JCRWd4p5KteHrAcoAVXnA1ckFMHUyS7PKkMymWkWGTl
         262duj6K/Uq83gtgTXouUaOQPYyA1JpE/MlfVMSv7o0IeU/mmHxVvDOQWPkcHS2u4mAh
         3QUqkxgAs6+KgBHgHUirqQb7CY3crVsbLpP4TUt3nUCI+jcW5Q/yhXcdbwKHJ0Fqypqy
         JoUyh9fogKq1E34Os9dIsZAJhbQbdW0LNkXv2/Wq8Bq+LkhfTvQzR8ghuLXtlivlVjjL
         iWSw==
X-Forwarded-Encrypted: i=1; AL+hErG3XOVdIwRNUZHF5jk1mHXhlhkO3YjAD1GyN8U9kiMhYYLrF+JNzi0x5tYB3KrJy7ZIPsOutBbwtKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zjUK8nxG+PANohBy6HtllY3a7TqlqwwOeaew4EWcZJVq0Cg52
	EQ1zBTQSF71bo0ufOerZ9aPnuY+fFcxYwcea8i7IjTcNcdRJSnfOO/8msmXP87xPyW0fVlT9bPY
	WMKv/FXOzQ8yo7R/5fBTd/f0UeEYYBrHpyEW++Md0pBSZ/U4jRqW7ss9EwmP6P0U=
X-Gm-Gg: AZFdTZczRWbvXCmk2B41xGMoAhj9EH2hacnZgt+W2b+Q+tRvq+BgWXLq7WAV26EiCZ7
	YfDDJ4Ompl92nLBWAgTPm2qjIzL6JiQr02qQNSMD+Xd6W8sOM556Hu43jeC3OZxrMBw8lNMOKjW
	W6uBfUkYiANY9rWzMONog21WGXuCs9PxAXx2ZtVKTx+gyS0ImTxomY33nkpnDt6NaHMfLQ6y+sf
	5deSLcT2eO/aQT0mBj+2cQMzC+lO/gv8NjrNbhyIc/5s8zwxuVIMK2X7UjzzrAR1g7dxv0iFm9B
	OfhFyqJFv/CN6hlfLt4ahxasTO2FI8N6GxToUCnpu42fiBOjr7ST5UH9QGmqRA6HnBK3B2l8c/4
	xegemnwtgBJvvIX+Icyun9e/ftJ8553Ftm8Gs5AXEpc77fVw/2iZObGIk2YGbsYOx9Hvnq2R0Ku
	vnyyGlZ5TFu+0QS/YrvVyfPys/3sQ=
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046127c88.21.1796241281090;
        Wed, 02 Dec 2026 11:54:41 -0800 (PST)
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046067c88.21.1796241280113;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm150370677c88.14.2026.12.02.11.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:54:39 -0800 (PST)
Date: Wed, 2 Dec 2026 11:54:35 -0800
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
Subject: Re: [PATCH v3 09/11] arm64: drtm: Call UNPROTECT_MEMORY
Message-ID: <20261202115435.0000430c@oss.qualcomm.com>
In-Reply-To: <9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b107782 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=mMb7A8rjthaqvPkL_QoA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX5/QZh2SXl9H6
 6tlgxl5d3RendH49O1zm627NdQOK7FpGlhnQs/d/yqOBaC9C+oV6H5Wc5h2dSXzUkTeVckQot8T
 z9XyrSr6Xw0gw+zxVCGG8dTqcKQ1Yys=
X-Proofpoint-ORIG-GUID: F6eJYGsGMOf01_U9Fajzk7-AEBw1opj7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX5dv2EdLHW+f2
 mhMlljRifysBhhQryi+zrkh9rk2asf+w199pvW3FvqnviNNVe4n+E5FeFjKDxE9I133HSvah6fV
 4zZic0VlI0Bh/1Yjh9Ki4JdSkbjn2QVbO78DalluoUi7SoHX0ojIcJtP25N7yr9z901M+QSn/4i
 zYnXGh4XGFvA5hiOpTQeblmR/d29KmoLpI/6RtO+EdYplbPthIlKwxsEFI9GF10IPRH5w/PjvXs
 g4xytR2N2Mp5rRA1TWYbb8l3hSze55eR7wItUgbJaI9JOX4LYnn6MlNfFFdj3AzmT2jeCrflnmr
 lDSZB1x+EjWVBdfLIkY33ARlxqqOpnHrKF9aaHA+tf3ZmuPgpqfT3HhZZ8BN6JGTbi2VQ2vUEBD
 a/2qNb2m2IlZZ2/eFX80c+SnWRAzobBo5HMZ7ldrIXJyMxUAI2kizD63HOjYpoPvgAiFu56qmiy
 cMNn18m1qgXkfSauG5Q==
X-Proofpoint-GUID: F6eJYGsGMOf01_U9Fajzk7-AEBw1opj7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020079

On Fri, 20 Nov 2026 13:52:02 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The stub always requests ARM_DRTM_LAUNCH_DMA_COMPLETE. On a system
> with an SMMU the COMPLETE option is sanely implemented using the SMMU
> global abort register. DMA_COMPLETE should be mostly a no-op. It
> seems to be designed for the region protection mode that Linux does
> not use.
> 
> However, the FW can still do something interesting under it and we
> should call it. Choose late_initcall as we know the SMMU drivers are
> loaded by then. If some platform does actually block DMA beyond the
> SMMU, then this would result in a noisy failure of built-in driver
> DMA, not a silent security gap.
> 
> The platforms I'm aware of are OK with this placement, and it is a
> reasonable place to start.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

I didn't comment on 4-8. Whilst they look fine to me, they sit out of
my normal playground so I don't feel tagging would be appropriate.

Given the essay below on when this works and when it doesn't this seems
as good as it can be for now.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/firmware/drtm/arm64.c | 39 +++++++++++++++++++++++++++++++++++
>  1 file changed, 39 insertions(+)
> 
> diff --git a/drivers/firmware/drtm/arm64.c b/drivers/firmware/drtm/arm64.c
> index bf736ceb7f0368..07783d55275fd0 100644
> --- a/drivers/firmware/drtm/arm64.c
> +++ b/drivers/firmware/drtm/arm64.c
> @@ -3,8 +3,47 @@
>   *
>   * Support functions for ARM DEN 0113 "DRTM Architecture for Arm"
>   */
> +#include <linux/bug.h>
>  #include <linux/efi.h>
> +#include <linux/init.h>
> +#include <linux/printk.h>
>  
>  #include <asm/drtm.h>
>  
>  struct arm64_drtm_handoff drtm_handoff __efi_data_handoff;
> +
> +static int __init arm64_drtm_unprotect_memory(void)
> +{
> +	s64 status;
> +
> +	if (!drtm_handoff.drtm_enabled)
> +		return 0;
> +
> +	/*
> +	 * Currently Linux can only fully support a DRTM implementation that
> +	 * relies only on the SMMU. This should be called directly after
> +	 * attaching a driver to every SMMU but before binding any drivers that
> +	 * want to use devices attached to the SMMU. Our boot flow does not have
> +	 * a way to do that, so for now call it here.
> +	 *
> +	 * For SMMU based implementations their UNPROTECT_MEMORY is probably a
> +	 * NOP since touching the SMMU here is forbidden by spec, but they may
> +	 * still do something interesting so be sure to still call it.
> +	 *
> +	 * The stub excludes the most likely case of non-SMMU by only using
> +	 * ARM_DRTM_DMA_PROTECTION_COMPLETE, which is defined as:
> +	 *    Complete DMA protection is hardware-based enforcement at the SMMU
> +	 *    that blocks all DMA from Non- secure devices."
> +	 *
> +	 * For now if people have such systems they cannot include built-in
> +	 * drivers for any DMA devices, those have to be modules to be ordered
> +	 * after this.
> +	 */
> +	status = arm_drtm_unprotect_memory();
> +	WARN(status != ARM_DRTM_SUCCESS,
> +	     "DRTM: failed to unprotect memory (x0=%lld)", status);
> +	if (status == ARM_DRTM_SUCCESS)
> +		pr_info("DRTM: launch completed\n");
> +	return 0;
> +}
> +late_initcall_sync(arm64_drtm_unprotect_memory);

