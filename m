Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078618;
	b=3ftUE+lOTZ4ltPGiUPYl6g20CEsBitef5pVRwljfkgkOgo78OZWnZ9r7+rXMrWrFo5aM
	 14IQBdPE0lmNDBE83IO86chSR0/xCymvzV2jqhieVSJvlH50e62nvqwJ8gygLE1vIQX71
	 yUJ8ymuu6FgVofW356sJsqwWSM2iv56bce0Y0TEtIm6k2OoShOZJBabwqi+k0e0RtoCiO
	 vEJ7K0jiJCICFPxnepRCGc7WvQCitUGjBPk0Z3+1TGk2fTQm2pNS02Z8MggPZpfR+O3yP
	 Lz9DjkZc3DXr97YoShqPic2Jj17eZKn8sRgKa/2meBfqB23KXLF35bK2a6GMsGE0qiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=p3XAGXkDFe/aYlis6b3vZBGhudTHE0ksHWcO9+Nb9HM=;
	b=NbMBxq5tZfuPCOjw+X6mjo/cjJLznODtbqPtHbLgnnORiB+cvjI165UvwXy+xZ4mL/hq
	 cfZMhk8ZzkxDcfHA5NURPOvQ2ctN07KgGXJFbyiOngHlK4iXa0vQRP1Ud8zylAYlds4MV
	 iiR/yEE+L6Zm4aENEf9wcnF2NHNsWImxAcg/z8e6Zz6CtdIlp1t3KUJu3FwayL2Z8j6J/
	 5KfeB3R19D0wVcWc6xftGylkb4VTTAGwHKXmicmvZ2PVhJPIwHSkvt6XxoKVltQilv5ZN
	 sW5ic+/39YzsUsg4KswOykreZgKpyaqSa9AzTrHDqEqpdbo478gcbCNmqRnuxRaHhfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/1+wom1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB402606A31A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB402606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/1+wom1
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d2b4a99d4so106646571cf.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:43:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796078616; cv=none;
        d=google.com; s=arc-20260327;
        b=METJaL9Pgq3sOJbMw4yNSsJUmEgxFCtobjWEDa89gA8Z9DPDn6S2Oi6K5EM8qtr29b
         bMDyNAtMi0YkV/B7CgYJ9s/W08AG2JujVRkEK5ep7ZpEgsEg73MpoRupODi0DOS8Wrz7
         EAc8uRlVzWFq61xTD3LLmCnHeVvhHMPsTtdkEQCoYdywsBxaQu2VAUlRp9CVw14VzxFy
         djadCC6VeJmv69riupgwUujp76xtlChITuA5ulm0klu3BCGBQLVDEtDqhmUIEWW6WM45
         PTzUkOPLxCKtbucbrqEkVyyLRauVXJpIF3lDBV8fqaYogrN0zgbrgbNYqYVwEqS4qMm3
         FRfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=p3XAGXkDFe/aYlis6b3vZBGhudTHE0ksHWcO9+Nb9HM=;
        fh=MrEuju4FK4iljCFH2UsbVJfCW/CGquxOlTBW2d+x2J4=;
        b=H0eZrVkV8lVPi1qTH6bkcPATQFSSD10i0N76cno9XIqEQ/dyOF4VNaudAAz/Y5z6WF
         9fldR401NqOaukqV3MHG/0Wv/TrjbP6O0HFRkivt4aWCfMUjgwT6T60EkOJykUu8DOeq
         RIIrQHGLALaP/Tcnbhb28q+zVLAASW67dg155HU4ZBKkbpC6/92dNQQm9PNJk3Qc1Xvo
         nhpXSpGhbqFVxIcCquNiACjx820jj64vuI+60A/ePXq+g1HblupU5EwX26/Tta5kIHx9
         72AMZ9CIiTQbLktRr1n7Rl0kofiCekbAEcOMb3RHh/wxNEXaVBCUHuap2HVvNwpkJJ6t
         o2Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796078616; x=1796683416; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3XAGXkDFe/aYlis6b3vZBGhudTHE0ksHWcO9+Nb9HM=;
        b=N/1+wom1qzsHTkGpB3PgQctVygE19FLPLiVt0BgnfKSx2+GaAVU2WwVMGxVETj7aRV
         ovY4vsuqREpdk2ztggMpuiIBzXW/dGpyCOvDSJ9OclhNqsDabkcMDyB4HTw61jO9yD/f
         q+avK5sEPPqOkrPffr4x5WX/uXLJQHr7yrWVl44I1YBo8zNzcT6bGONcjHKEBjyrqoYq
         M5XLxBLnwjErODd3o7N5twHwB79t3kuM7AjPGdIzB6iq/0FqZo/Q61x24A0CPldB9KIu
         a77q2EsG0vP9X4fhQXzggt3S9ciGhOqSVQQNb/uskrXXjKd2rRojkwuUNjtFMfpvbi+f
         OYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078616; x=1796683416;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p3XAGXkDFe/aYlis6b3vZBGhudTHE0ksHWcO9+Nb9HM=;
        b=K3WAV0pazFCinN88dVHJxFdJ8FOKXJ45N13fuz3MaZU1tZ1ykPtSOdya2YjYd3v3IQ
         XSpnxoL6Ex+e895yt9C7Bbb/ngjCp/dfqsVmaBOZKS5+Q8XKhF9SeQqxJHErTEVZJcqK
         CgTTyriQcZMuf9xF3OUhm8qP/9RcWMx/sj0AVi67RIyOqslzDHu3GEWJPhf/3Rmhs7Pq
         M5FrF6YZFMDoafVRHyInuHpLlUmQXxHabItVUeV7RlVbjQzByZzz211BT+MiwlV0VHoa
         hEfbK8is+nZ6KG684muGpbPjaESzL6wxQ+LnemR+mrMpwQv0IUvwpKf3wU/HV6x+snHO
         JsIw==
X-Gm-Message-State: APuU4Z9uq9S8Sc7/YrzlDBEAfycU/44uaguFQx8N40382/WO686dikbC
	p1ykwKpcj1wSDnJuFfH1uMrxq94VF2XxDI82ZLApMgKaxAlsvuMUlX+His5rcODfye0iLEbmAAE
	g3C1zD39hgLCqfteXReIaUgv51R9XeHE=
X-Gm-Gg: AZFdTZc+CtB86Mo3wi4R/8yQ26c73TXBWyWZztpEzhWemJNNY8Mn9Ma/BqTKRIybuKL
	iCNkWVqNMLRgG1Uxk3sSsdB7X29rD14yenEu5Kn/3IjbaIO1AEbi82WqYy1foBtG4T3G88YHROa
	vZQ7TDGetU5HRSh3VmvO0SYelCD102WHq+dOxOghCbOzlTsRPsic29i2u+uCjXiDP4eaP5r8i2q
	0HcIZPFlttoD6GEXigq5Fs09V55Lr5XaD36i3WTViJFZigT6d+o8oyCC1cyVnNotdUhkUnxmiG/
	0oeVEVsR1xZvXbAqRBqbkZv/LNcMBz/InWC1B6OAt++LPqhiY7g4OilvX+EiH5xYO6n8Q4uNiFI
	7ZRVfkU6Np8In7hHIdlZEGYjPmqxNO/WgTDkcfQJ2/U2uoZgEfaizrxGq2OAKOCWcabAmHFwWB/
	6APTqOFZnRkJ9tJPEkxJc5GNca9CldM05IzR2CCk8SUY3UYQOllc850HcPE5RU+16f6P5abbj9e
	OQeDjlqdUtQkVotN6JimJeNiKvwfg5VoY05qp8o8WrRCncXwWmWHw==
X-Received: by 2002:a05:622a:5a17:b0:537:a19d:40e0 with SMTP id
 d75a77b69052e-55d76a50bd5mr585276821cf.35.1796078616600; Mon, 30 Nov 2026
 14:43:36 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116115605.174735-1-danielmaraboo@gmail.com> <87cxrsykc7.fsf@trenco.lwn.net>
In-Reply-To: <87cxrsykc7.fsf@trenco.lwn.net>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Mon, 30 Nov 2026 19:43:25 -0300
X-Gm-Features: Aa3M54q1_TMTJUYwO7xKXNEWOV_Odc5Z7sSvMrOV_voWXF9TtPSzzgY5trexl14
Message-ID: <CAMAsx6dUw1AEzFQHLp3yN-Z9dwBUBJrTihxNJrycZ3_t45e0VA@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] docs: translations: pt_BR: wording fixes and plain
 process index
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jonathan Corbet <corbet@lwn.net> writes:

> I can't get this set to apply; what was it generated against?

Sorry about that, it was generated against docs-next at 2138148bf
("docs/zh_CN: PCI: Update the pci_device_id header reference"), which
has moved on since. I'll send a v2 rebased onto the current docs-next,
with the base-commit included this time.

Thanks,
Daniel
