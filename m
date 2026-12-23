Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016329;
	b=ZSh6/1jSSnP3ZbEhzsxYn+WTmyardron9PafDa70KfZ4d9J/w8awO5hSsV1E79YtJduv
	 gTzUH/kH0FPZ8ivR8s8U5UsRaEbxh1A4dVeDkCTsXjH35pf/PX7zio46WKuFatnL5YkAc
	 Fwjf2DqAa+1cLntF7eYc+D99/NdAYuI/btZffkY0UVno0w9qenk1ZgJIPVrPaney0LbZx
	 Or6b/gkk8P+oNZPYswa4k7iR9kUz5YcDmfrPss1e0ruOcZCO8v/9voDA24/xaxUAmXnc2
	 Suxk65fG7AKm+mNBv/39e+aQYC1ow/eCOA5tbzrq6BxUJPSzWWyUjRc2T0sZ2zrgaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9q8zGMAgeKqoOXOx8WWOj0wIWAc4QLKoX2F13GvRn88=;
	b=kXBjoQndMeDdtmLuQ3dn/QdQdnJ/hLKoSrZSbxRkm9w5ApdOWpCRq1bSIhV8K214Thiy
	 whSHQkKRG2P20k3mjo4njtXLvbxo23NvKRwWo2w0b3f7WVOyU1uxWRJBdXO8iA/uVYtjp
	 AvDq+kqgRqwYmtgPQXk+6DAuYkCikDsjT9llGB1K8ek4pWIGoGjS0W0Z0OfrhgBdBiu6x
	 TUk9GJdbRa3vHAY+rPGAAsIhYj0EYUzOahVFl23r16QOB1rFSuzTeho5r2IQdB+FKxXQC
	 kjvVlTdDRxeromHyqTrnytuPaPawQjbl1uN4mYEqRn89nAh3TPlNVF//4CK0bi0IxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CppoUMbF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1s4KlZT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36555606A336
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36555606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CppoUMbF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1s4KlZT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qUwr1631338
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:58:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9q8zGMAgeKqoOXOx8WWOj0
	wIWAc4QLKoX2F13GvRn88=; b=CppoUMbFcyQNTEUSI7ME4XweQRrCB9Vh75GF/Z
	1Bdicl/72VMDZND1KNemSKM7PQWthTDRcMLw/qU4UHNM9HEnTxQca6QIhLJDByMO
	PBv6wfrJLtPaTyFM5YOy2uz2vDTE4Gj3/Pyk6pMqpLMxmp2q1wXpxr0+VXzKxrag
	nGsbqn7qYejpxiNWgfwlwzgQ0mH8GZA3eOe65vndrZy2dIfFwJnmv6ZZwEwDk+/5
	9uSqit4t8TiRsPEQvmRg/0oVhMqXrHDNN6z2AblDJyv7sR5m//nYQvktgN3zSxgU
	vf0TjrtqDJthTHJXdEzpTZvfrQAKMv1V1n8yMj+MGBkcGZfQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb3bdc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:58:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so26790245ad.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016326; x=1798621126; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9q8zGMAgeKqoOXOx8WWOj0wIWAc4QLKoX2F13GvRn88=;
        b=R1s4KlZTkETuq8sL0Wf/Rc6UsHdUnqRyHbhYQzL1fv8N3z7yH6TnN3JI0eoUQUcyF2
         VJFwlHHRNL06nCT22krzmOXYTYM2dEprtL4hh2MWuN3PhWEffiKu5oVNYA9SBjtPsAar
         cDjvE76icv1fmpTdSRfb2PeLujtvN+t93HfP9BUM0sDnHQh9Ku+ADou2wf9s1KF3RlbB
         ytvURmG4FKonuTeHKtT4tRROQ1R7chrOVaCcC2RgMXocEwooDYnNbCf64LsFuYS30Szl
         1JFboIiA1N2yAjY4oQKZ79meAFAqBDKi6hIsJK1Ff1FhXo19m2RLyyBFkJuEloGkvccs
         Zjqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016326; x=1798621126;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9q8zGMAgeKqoOXOx8WWOj0wIWAc4QLKoX2F13GvRn88=;
        b=Ivf4DYL24aobNsmTrFMUG40+kgbyL8vDMlTBXNPd1TdO2lW73l1p7gq/YgzCAhE/KF
         7BdTs7ryHg/PM7HBIuIqFEyQ1+/rAygG8Ctufcg+0GXZeSRQyuQ/tESE3QahLiffz9u/
         2Xomd3T4KAPeSHye5YjF9yt72bQOxMeRZWEuB7qvc72xD3SE6PafJSi5v7gIiEjakJLR
         UNUt9tXU46HhgfZxtbZhcfXps45vp70CxtGnAOxMrikS57EhNLTLIMfLCDu8NKF8zw9n
         y2HyWINAVIE4wNQ5yveJY+BHe8pN5CNv6Khu6kLp+puOxwt3qou2kbktiWDZMUDRWzFH
         SRLw==
X-Forwarded-Encrypted: i=1; AL+hErHxhUglpCh0AEvLU4N9ROfIabJuA4uBX4N4XfX4tGf8oywlnJwWGbDeIPkAV2FHT6ncaG0WDKxfBYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwTsi9rmb0ZxuZLkULhS5QB9qWLwtECvBJ1VN0bYSN/EJ7lF/
	sNFH5FtH6kadrlxwJB50vl0NPtf+tbOibl2HcalDfMWJTjj4VagkiDDcpdLJCNq9mHfSILv+21y
	ae6/kgX7irJdL2RGAS6ZEaeAvX89bUeAQuLb9xFuNQnnwRuvGcHwsGmwElGRpJ4iL5XjNqYV6jw
	==
X-Gm-Gg: AZFdTZdB+XSydafB+VdZslfJNfOwEYq0yoBeyxi4ol48b5Z2XqjZHvYEBW+R1bKy9pU
	uYf4i9yl5mtgZERqjFKFkjPu5VxTKLTrMIBXbW/RgNodcCEshHdw4DcPMTBlkHQXB7gVitH5Z7P
	TsmQuJgjvb6O8FhOPvb+zBVEY4xgHyBBrQw0eTArB7StC1dZnZlwbxYmTEfTeZs78nBr3hAJMwa
	Ecs9femNuGh73hFmUXbArr/xVmgaxPGKvDA1UuzXGpB6JBU7YIWynNn2DlUQSaxpne7/yZfWhV7
	0SU5/cap9+Fw+ssEsrPSzrXvQjUhjZjdCnhn3D1DeixnctK1HDj0z3dmBw9TSDqJuD8AVlAy1hH
	RECa8qfFbsZBR4peSSRp/UqW+x5ArKGH+JttUUC6xo19qkTXb+94dkiNtTwBqWuuZEKD+FMLQ9F
	TS3XuSXclkYiT3V2UZANx5mkLb2AfILF70+HjhTT8BkApPwMEY3g==
X-Received: by 2002:a17:902:d2c2:b0:2f7:158f:460 with SMTP id d9443c01a7336-2f772378353mr44448025ad.47.1798016325943;
        Wed, 23 Dec 2026 00:58:45 -0800 (PST)
X-Received: by 2002:a17:902:d2c2:b0:2f7:158f:460 with SMTP id d9443c01a7336-2f772378353mr44447645ad.47.1798016325398;
        Wed, 23 Dec 2026 00:58:45 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:45 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Subject: [PATCH 0/9] Add Qualcomm dump table support
Date: Wed, 23 Dec 2026 16:57:01 +0800
Message-Id: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN+MK2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzMDS0NT3dzU3PyiyviU0twC3VQDQ2Nj8xQLQzNTAyWgjoKi1LTMCrBp0bG
 1tQC9rx21XQAAAA==
X-Change-ID: 20260915-memory_dump-e01337d81650
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016319; l=7683;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=D+BLG9rXqk2VDif/l1nJSP45LTKTUtV6/cPoOWfcP5k=;
 b=Msq8QH8k5O8HWYKQD0gsxzrqD2kGgZ19c2789e0NgVwzowx3n7rdJaLCXIl3nL2W6JV/xQ1yS
 RKEEojBTEjlAkBv3fihLAyrZzf3e5r34dJC3K74XQ18aMTKkpmLUEdb
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: z2asKOKcfsi6HN41weCTW2nG3I-Romu9
X-Proofpoint-ORIG-GUID: z2asKOKcfsi6HN41weCTW2nG3I-Romu9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXyF7wVZvZruF8
 yRClGcK/INZo5QVaeIP9AG/Fjw2mnacnYNUMUAGXMD8KLpfmV9CuJXQYGZ5kF88gvYvy+Bf6Y+N
 bOhArsf/1tJUa2HL4p7qlg1eA2VnRUE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX3efhbuQ2Nzgq
 04xt880pS5LNLUvyd4jBzvmgQ7fgvLazbpDIlRLqXJ317gBygcqbvhqtUXu5LeDDXX4CvBbPqPW
 knTmSvp0NDKmj0FuR++strtZuaH5F0yierP3zpjVcx7JdqOSfZFoQl/P7SxxgIdTn4Lge2KZ0Qf
 J0LISoFcw1cGKzeafoNH9AkmIxQafOCeG2F4xme1TqUTaUr0S0/F0XwMIj/GRwu4h2UpRdBDxIv
 B34rW0NpGXqk0F5BenLnARJqOwl5q/9a4I2tl6nHilWiKtlm8WgQwfT8oQ47e124DNzMyrsyP9F
 oB11FCnguMJ9finDHce0hy/9I1gdbSGLSdtIa5LgsPakoavg1gplg9gcgy+1+uqbPej3I+9swhh
 gMCAPkousfnwcGpQ5wucDHpzJ1ozhD4BmD5ldRaDx5w3YVEP/Pm41mO6RyOUxchEpguhLrCBh1V
 wl3heqqcRCEbnc88Fvg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b8d47 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=P8U3gxMPCv0yUlewgj0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

On Qualcomm SoCs, the kernel can already enable download mode through
the qcom_scm download_mode parameter, so that firmware captures the
contents of DDR following a warm reset triggered by a system failure.
Since the dump is captured by firmware, this mechanism does not rely
on a kernel panic handler or a functioning kernel at crash time, making
it useful for debugging failures even when the kernel can no longer
execute normally.

That dump does not contain state which never lives in DDR, such as CPU
context, cache and TLB contents, trace buffer registers or PMIC and RPMh
state. Firmware can capture such state, but it cannot capture every possible
region unconditionally, as each one needs a preallocated destination buffer,
and which regions are useful differs between platforms and with what is being
debugged.

This series enhances the existing ramdump mechanism by letting the kernel
tell firmware which of these additional regions to capture and how large
each one is. Without it, post-mortem analysis of a crash is limited to what
is in DDR. With it, the saved per-CPU context and other hardware state can
be examined together with the DDR dump.

Design
------
The regions to capture are given by the regions= parameter of the
qcom_dump_table driver, as a list of <name>:<id>:<size> entries. On SoCs
whose dump table entries are 56 bytes, each entry also carries an
instance number, <name>:<id>:<size>:<instance>. The parameter can be set
on the kernel command line or, as below, through bootconfig:

	kernel.qcom_dump_table.regions="c0-context:0x0:0x800",
				       "etr-reg:0x100:0x1000"

On probe, the driver:

- allocates one DMA-coherent buffer large enough for all regions,
- builds the two-level dump table that firmware expects: a base table
  pointing to an apps table, whose entries each describe one region
  as a struct qcom_dump_data header followed by its buffer,
- shares the buffer with the secure world through a SHM bridge,
- writes the base table's physical address and total size to two fixed
  locations in SRAM, which are described in the devicetree.

The kernel does not fill the regions. At crash time firmware reads the
table, captures the registered regions into the buffer and the buffer
ends up in the DDR dump.

Usage
-----
1. Build with CONFIG_QCOM_DUMP_TABLE=y or =m. The decoding tool resolves
   the dump table layout from debug information, so CONFIG_DEBUG_INFO=y
   and CONFIG_DEBUG_INFO_REDUCED=n are needed as well.

2. Set the regions= parameter. Either put it on the kernel command line
   as qcom_dump_table.regions=<regions>, or through bootconfig.

3. Enable download mode with qcom_scm.download_mode=1, make sure the
   watchdog is enabled and set cma= large enough, as the dump buffer is
   allocated from the default CMA.

4. After a crash, extract the dump with QDL [1]:

	qdl ramdump -o <ramdump_path>

5. Decode it with the crash utility and the dbi plugin [2]. The upstream
   plugin cannot parse the dump table of this driver yet, as the
   structure and symbol names are still under discussion. It will be
   updated once they are settled. The output below comes from a local
   version of the plugin adapted to this driver.

   The plugin currently supports decoding the dump table and CPU contexts.
   Support for additional regions will follow once the kernel-side approach
   has been discussed.

   Start crash with the vmlinux of the crashed kernel. <ramdump_images>
   is the comma-separated list of the files extracted in step 4, each
   given as <file>@<physical_address>. The -m and --kaslr values
   describe the memory layout of the crashed kernel.

	crash <path-to>/vmlinux <ramdump_images> \
	      -m kimage_voffset=<kimage_voffset> \
	      -m vabits_actual=<va_bits> \
	      -m phys_offset=<ddr_base> \
	      --kaslr=<kaslr_offset>

   If the driver is built as a module, load its symbols first, using the
   unstripped qcom_dump_table.ko from the build tree:

	crash> mod -s qcom_dump_table <path-to>/qcom_dump_table.ko

   Then load the plugin and list the dump table entries:

	crash> extend <path-to>/dbi.so
	crash> dbi -a
	Id   Dump_entry    version    magic         DataAddr   DataLen    Name
	0    ...           20         42445953      ...        2048       c0-cont

   Finally, print the call stack of each CPU recovered from its
   saved context:

	crash> dbi -s
	Core0 
	PC: <ffff8000813d5010>: __delay+0x58
	LR: <ffff8000813d5014>: __delay+0x5c

	PID: 298      TASK: ffff000098fca740  CPU/NUMA:    0/0    COMMAND: "sh"
	#0 [ffff80008312bd80] (null) at 7df68000813d50b0
	#1 [ffff80008312bd90] vpanic at ffff8000800e38bc
	...

[1] https://github.com/linux-msm/qdl
[2] https://github.com/qualcomm/crash-plugins

Dependencies
------------
This driver only builds and exposes the dump table; it does not capture
or parse data itself. The implementation relies on:
- Firmware's dump table ABI, including the dump table layout and the
  fixed SRAM offsets used to publish the table location and size.
- The TrustZone memory allocator's SHM bridge interface (part of
  QCOM_SCM), which is used to share the dump buffer with firmware.

Patch 1 adds the qcom,dump-table binding and allows it as a
dump-table-sram subnode of qcom,imem.
Patch 2 allows the dump-table subnode in the generic mmio-sram schema.
Patch 3 adds the driver that allocates the dump buffer and populates
the dump table from the regions= parameter.
Patch 4 adds the dump-table-sram node to the lemans SRAM.
Patch 5 adds the dump-table-sram node to the kaanapali SRAM.
Patch 6 adds the dump-table-sram node to the kodiak SRAM.
Patch 7 adds the dump-table-sram node to the shikra SRAM.
Patch 8 adds the dump-table-sram node to the talos SRAM.
Patch 9 adds the dump-table-sram node to the glymur SRAM.

---
Yushan Li (9):
      dt-bindings: sram: qcom,imem: Add dump-table-sram subnode
      dt-bindings: sram: Allow dump-table subnode in mmio-sram
      firmware: qcom: Add dump table driver
      arm64: dts: qcom: lemans: Add dump-table node to SRAM
      arm64: dts: qcom: kaanapali: Add dump-table node to SRAM
      arm64: dts: qcom: kodiak: Add dump-table node to SRAM
      arm64: dts: qcom: shikra: Add dump-table node to SRAM
      arm64: dts: qcom: talos: Add dump-table node to SRAM
      arm64: dts: qcom: glymur: Add dump-table node to SRAM

 Documentation/admin-guide/index.rst                |   1 +
 Documentation/admin-guide/qcom-dump-table.rst      | 152 +++++
 .../bindings/soc/qcom/qcom,dump-table.yaml         |  66 +++
 .../devicetree/bindings/sram/qcom,imem.yaml        |  13 +
 Documentation/devicetree/bindings/sram/sram.yaml   |  22 +-
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   7 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   7 +
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |   7 +
 arch/arm64/boot/dts/qcom/lemans.dtsi               |   7 +
 arch/arm64/boot/dts/qcom/shikra.dtsi               |   7 +
 arch/arm64/boot/dts/qcom/talos.dtsi                |   7 +
 drivers/firmware/qcom/Kconfig                      |  15 +
 drivers/firmware/qcom/Makefile                     |   1 +
 drivers/firmware/qcom/qcom_dump_table.c            | 635 +++++++++++++++++++++
 include/linux/firmware/qcom/qcom_dump_table.h      |  89 +++
 16 files changed, 1036 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260915-memory_dump-e01337d81650

Best regards,
-- 
Yushan Li <yushan.li@oss.qualcomm.com>

