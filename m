Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871501;
	b=H97O0QiT+KI5iC4ysAPUFEB54FN08QKVl8Nx3p+EXBphB1ezk+Gi8LWae5PZqiVqx43J
	 ZX3lNTMXF4Ge31E3+k/+cujD2tenBA71TJgmwXUR1oMLCeMcz+zXrJXokq1zC4f5R4A/5
	 UuTowdRhxa4x+7wI+bi/bIZrxwfCfJ3Cw3AbR+vpVURn/Pl0WbCScrIqC2YFo5OGo4xgv
	 vz7kx2HrxopvwECW3zsGwc7sV6e8omcVasNWtYxFK4bzoSDedFLPTHKEYRcM3zXnuYRPC
	 jnSH09gsUfTx1aCDBlm0714b4UnbOoqSpRy1zw2BqMXjN36uRIWCZ9dFpTShzFq6U3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
	b=U4eBt1NHCMfF6xc5jPRhwVBh07CytiL/XVU9a0fJ2LqaPfzEK8gcA5aDfHSOXMD5vl8Y
	 ZHT8CW0CI2RmbklvippwhSdb4N4sN1pB0iAULefIXwfVcI0NtkE34s1f9mRNfBsLujqB1
	 o+efTx88ZBOHs/HWcxbhpOlhdibmmcB4Fhqfmolv3QcwzVWBgDEgwDGWIZH2ICo33SDHM
	 FA9VLVZOnxIVlblR56lCDlkYNXwJvQbmgeFpkFMRjoR+Ytz5A4OWWznLWl43q0wTxcRxx
	 f+5lYkC4KcLWWHhB3qrvd7N6XPwY+6kZrW/57+7jlPjTyR8GomCzTwHtZ/1xV1ZWpyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uqR/ljrB";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F85606A31F
	for <linux-doc@vger.kernel.org>; Sat,  2 Jan 2027 06:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqR/ljrB
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so3013976f8f.3
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 22:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871500; x=1799476300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=uqR/ljrBZcrse/rSvNZqpPNhORsNhFhGIRKJ5hJ/q7YcKzchvb1bcjV0rklat++sQ/
         5sPXyt6fUVYlw+mGslE93rSeDV7seYKO7Xfnrs8yzM93d9n54NMoKGYGxV1H+DpKtoKE
         EoDseJnfyP5naFgynd73N5KxAG/3Flm8JYS4414dfQCWHO3sbhsd59AndQZIGwMIbnO1
         UcyT5D8p5tItyQg1yaYWhyrIUGoPsy09BWnXLfu7GewfIadGZi84oud0wWdCxjhm3udI
         D6HdKnlEnt+QJIKzpiSPileLRn5wryjo7mARwwFxQRZnYVqskohfP8+jBdAiTfBwAiIa
         +P8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871500; x=1799476300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=mZ0/XA67yz+Pe+0n+DcrTu80vJ8cCuXc/9Dr6j1UqjDczjiPbLxcOvXktdAgw+mK2G
         F1L4XPRuPhvIn2gY+FcXjwEKORoZfdqOK85hZN0oU/61F40xyDWWTedfKPqUy2mRfoWF
         Bgo+VjdCTbSsfDN/2rH5+H6zG5k4qnBW9SjdtGWotBLKW015o6qOM6Qgb4jYtSyppfbM
         Gsq8v0kt1opjEZpNKpjd8aqBq9BUfKL76bWaRIAGnppu/BPgfSfGPiNUI3/b4HHO8QJG
         Sp4zQe8AHGD6JuvwOD8FDD5dAwXjtpPid1S6qlBKWis6icqDat4kPkw1kxjqIRNS5LM8
         RBsA==
X-Forwarded-Encrypted: i=1; AL+hErEFBfee95sl8M/puZAUooUzncgOGEQ0JQQ3EDNcEp8tH7BD1i6srX010gOV/S2ZTvqhpPns34TnmoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhaNuo4zsQ+sRFuQtYJVU16tGl4bxce+Y7ohm3uH9LGw/eIRhr
	dEWGB+e7+XZhmYNBn9gYiwwSRCExd6o/tOcSBhHIKRuVhxaAZ3+A4HOh
X-Gm-Gg: AZFdTZdvH4uwvKGFX6Z/+bAikYHLceU4O9FckoupY+8jGyXpNGQzNJfy4DuqwjGOzTd
	CnBE4y3PMgl72UDkjht3WheS+0v1sXvP/LNBzqNcvYC9cWPAIxsKz0bRchuabje7lMNQBMYNNfe
	NS0p8q8m6uFFYtP7J4AqF+FLR366gCyv1+SwDR57xfjLHV5tTWxqS4iToRY4VwDFMu45DSMxYeC
	6fSszt05MDOilhvlf4Q79s8ZIhjiazrKzs9oMeOQeNp8lYyXTvw1VpNZVk+0fNWv2Xlyegw5rvi
	vFFJUipS0VloJoz53d1jkLkdEsRdZFMw9BRF28rTDt1quUPDqkvcJG7qJrqvffjmF1Ud3CeYjuQ
	UiNODCKS8eTSbNXrT4wEs1ygequD9+rSjEAR/e/mT0rPlzdE4c3+K9sWWbkAIRWZLcBoKy+mSWe
	pBlEPo4sNaC7aNNoQwwwx/7AIS8ONESExvdNanDFVNrz95nsoc6bh3qKCsf3C+LWhP0mDpkkigY
	m16teLuQYDmSg+yTug0MYqwNU3KsxpDS5EbwPq59lCNyTyE84mPnJjg+9z8vMiWKUpLRYyaZckW
	cFIArqHPf3cT53PhzQk4NhOcU4juqDr2qcMU8aUdbw1BYWYyhEz34nDDT0i3FeMhRHQUwVe9EG4
	AfUIynQmrCrWYwg==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr49081147f8f.3.1798871499844;
        Fri, 01 Jan 2027 22:31:39 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm68992526f8f.48.2027.01.01.22.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:38 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: sashiko-bot@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	haseeb.ashraf@siemens.com,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 11:31:28 +0500
Message-ID: <20270102063128.319905-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292595@kernel.org>
References: <sashiko-outbox-292595@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In the pKVM guest configuration HCR_EL2.TGE is 0, and then an EL0 access
that CNTKCTL_EL1.EL0VTEN denies traps to EL1, not to EL2, so the host is
never asked to emulate it. Arm ARM DDI 0487 N.a, CNTV_CTL_EL0 (D24.10.25),
MRS access, PDF page 11692: for an access from EL0 the EL0VTEN == '0'
check comes first and calls AArch64_SystemAccessTraptoEL1orEL2(0x18). That
helper takes the trap to EL1, or to EL2 only if HCR_EL2.TGE is 1
(page 16414), which is not the case for these guests. The
CNTHCTL_EL2.EL1TVT check is the following "elsif". CNTV_CVAL_EL0
(page 11696) and CNTV_TVAL_EL0 (page 11700) have the same order, and the
EL1TVT description says the trap to EL2 applies "unless they are trapped
by CNTKCTL_EL1.EL0VTEN" (D24.10.2, pages 11584 and 11592).

D1.4.5.6 (rule RZFGJP) is consistent: a configurable trap routed to EL1
(or to EL2 when HCR_EL2.TGE is 1) is priority 22 (page 7400), ahead of
a CNTHCTL_EL2 trap to EL2 at priority 26 (page 7401).
