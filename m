Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669677;
	b=Q9/3OYJli4A5QG62q3VhkA1WTfzxUxSTpwIRMLKxmz35112LwT5+T53xOqVtqIO4jtzb
	 kh/c+PVCKtEBYZExrRIXCyI2N26kJAlGa6wBKoAdIRqSqI1pQcVZEaeLm9kRFrXL6fOOL
	 t9ScJP0HRDQU27+IHvT0CRP63qiybsdeXtiqYPKdiR+pw8T3cXF87in0xXDcOOIypFEkv
	 MCQthyLLQdJnBACay7RQssZoclyi0ULB53lDTeRxPkydAdQIsqhC0dfEnbae+xh+4kKGa
	 GGktLWw0o/GOxdlz9/sJ6VbaI55bnd6pvoLnF1nrICS+tLPNHV+blwc7KXSi+5Y/TNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
	b=Ae7f474ZozuxLauB4og2KGvtJCyYv2DAhDSOInYTAxUCkbO8N+nomBwrjm8lclDK4ulZ
	 eV+zX8XJxJeEgsAJGBJEY5F82q9OVFaqMpZMV/3bzfwlKFpzkzF9rgPl6P/esSYcQ4xej
	 B2dzZfmaiIIjptNb0+l78/C5EPQye8CWQhZqzmuM54ziW8ZKCS7eqNlPvO5bXfQet/ukF
	 9hCa3CceD2R4c0zYoJj9Wlt48/k61tSGsP2TDeGmfYG10XSKC4cZMis4W3PxmTOUj6w7i
	 3DszOVj7FwQFYiC8vrxpEyLtkIgw+iiy0FKrgdGG8dIq7Rp/RVEKxVSm6c4dK7P3eTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CkIn4+5N;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A524B606A33F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 18:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A524B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CkIn4+5N
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so632794b3a.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 10:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796669676; x=1797274476; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
        b=CkIn4+5NFRmaBiY59YHThVGK7rnCFI+c3hSLHn3JxDDXmYB4Qlhl5QF/za2ZGm0U0j
         +wdEJcy41elTYLSLRNgtuwDJpX6SlK958ImmH1Gy/4Qy3qtETZNPyQdr6Rb8Uv7RQ1Sk
         eIANoSwuW1rdsackkMV5kDjUa6IpO8lyrncJLZoLDKhiEhr4mLDz+TQMj1mDLFbqB0E8
         hQIy320lgFdOHW4MhE3qA+0O47t8OPOlOa8lfC3a/qgh2JIF1NCozCCzi7TbGctdXrmK
         UlEz8SprkGV924joqwPnLzL7M5FOctNMrIqJeZydWeOtZBrqLvyLRbhgYxG+SaQfVWxl
         22Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669676; x=1797274476;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
        b=ZmYhbre5iAB+ysSd5mCuKqB+AzF0tow1+symCjY8fWyU0Ek5hb5ZGeT9BwuToOAeDi
         y2I9x6YD6z1cgHiEq+zkVPeFsA5SqHB5W6qBod3r9NC98v8yVF6r5rA0gfBu4c1Szcht
         UNeBK2tjN5VX18m3kRe6ND0jjqXlEZByxua5h1dmTJKEt5u5+CEJzmd84UuerHObT21J
         7X5HxBINrlqIOGqOkntNLuH3Yn36ytC1aH7SynTvXLYaQpMBrtKxt2ix5I1YMgeBe6KJ
         DqHrVSkEuLOaM3IXr8OEgCYjNQA2+WsobNOeK6nXC2a4lIXizhTfipRe+pzGx/MrZWsF
         76nQ==
X-Forwarded-Encrypted: i=1; AL+hErF1K06SRORbJiX/ejlZ4wKxqL3kfyW4ygH5MD6C1BHCa4K0oc2gU9A2f/0KkbDnenrLMvTJ8MBOYoA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zMmzkWDN/rgXdIqdZKmBy8lflH4RoasVCa8LPdOxLpbpfWqZB
	sTr5BZrUbK6Q3YLO2f0qCupQNAgwkd75vgEOU1t+9q7KHY0PS3c5Amx8UirjdIKzQw==
X-Gm-Gg: AZFdTZcPq9VTDxhI0C6KBc7CSPNZCd7KWtq0DYPhqY7IBViKC/UI9AIOFvdwCht7lGF
	vREz3siHmNR9n7ElFyT79kZTq4Amf56/fEv2egLM5dQ3Z/o+1cfgiTmvqD8mJarSm7LE06aTvVD
	UKhd0xwkqxG24isVaGiyXA7lRUfuVvrMB0NMnY9f8OB4r3C2zAUyEDp8mnItkZFVjGnWlVeBcuQ
	kfXGQuSOJ9gVS+pAoUGw0APbsZNVZ/ExSQpIanSIgG5aCXMgGtks9r5i9WbRwCac+AUeD9q6zED
	aj0ROutJ+6JC7J41EAa2K+SpaiJD5PrlgE3xNQHYM3CVziWkW0ayg13yaJl7w+yU2hFsDb8OXRe
	dHTDgEhSgcFtweuj+KrKQUpxClqxw5PCO9urmy1zsO6nYon/wymzOq6I+umj6zW9mUZcdqKop0q
	1fFwQRGd4hq+IdbcYbeFbNMGsUBiE8yI7V6WLi4oWj3a+eg/EC/Le0sAX7IEVVXHAX3dPhTTxEd
	AGMKx48aHd7SYMed9fwr9HrU7jXfSEr/xTMBS70Kl7gS1dHAGZoVmvHCoGf9ylBopH6snVfV3WU
	/L4KIXvZOFxaoTcmi+CW8lbRnB/Ni/2LECcmfO4JWYv4aup/E7mMgll7yp7J6ZSl
X-Received: by 2002:a05:6a00:a213:b0:881:158b:ea8c with SMTP id d2e1a72fcca58-8de2d915297mr10046361b3a.26.1796669675252;
        Mon, 07 Dec 2026 10:54:35 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm6478790b3a.31.2026.12.07.10.54.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:54:34 -0800 (PST)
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
Date: Mon, 07 Dec 2026 10:54:33 -0800
Message-Id: <DNEQ8TOH2D0W.BLLHFV01LIKM@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com> <axSAst7RrbhjpzKg@wunner.de>
In-Reply-To: <axSAst7RrbhjpzKg@wunner.de>

On Sat Dec 5, 2026 at 1:22 PM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
>> +static void pci_reserve_pcie_state(struct pci_dev *dev)
>> +{
>> +	unsigned int i;
>> +	int rc;
>> +
>> +	if (!pci_is_pcie(dev))
>> +		return;
>> +
>> +	for (i =3D 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
>> +		unsigned int off =3D dev->pcie_cap + pcie_saved_regs[i];
>> +
>> +		rc =3D pci_reserve_saved_cap(dev, off, sizeof(u16));
>> +		if (rc) {
>> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
>> +				ERR_PTR(rc));
>> +			return;
>> +		}
>> +	}
>>  }
>
> The code comment in pci_reserve_saved_cap() says that in the
> "off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
> "silently", but here it fails with an error message?
>
> The other two error cases in pci_reserve_saved_cap() are both
> caused by programming errors which result in a WARN splat.
> An additional error message probably doesn't add much value.
>
> So maybe get rid of the error message?

I'll drop the error messages from all of the per-capability reserve
helpers.

The comment was meant to say that the store fails quietly and leaves
reporting to the caller, but a capability name doesn't add much. In v3
the store will print a single warning itself, with the offending offset,
the first time a device describes a register past the end of its config
space. And with the bitmap allocated in v3, an allocation failure will
be reported once during device setup rather than by every capability.

>> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_de=
v *dev)
>>  	 */
>>  	pci_bridge_reconfigure_ltr(dev);
>> =20
>> -	cap =3D (u16 *)&save_state->cap.data[0];
>> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
>> +	for (i =3D 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
>> +		u16 reg =3D pcie_saved_regs[i];
>> +		u16 val;
>> +
>> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
>> +			pcie_capability_write_word(dev, reg, val);
>> +	}
>>  }
>
> The API would be more fun to use if the return value wouldn't have
> to be checked, e.g. if the following was possible:
>
> 	pcie_capability_write_word(dev, reg,
> 				   pci_read_saved_cap_word(dev,
> 							   dev->pcie_cap + reg);
>
> Or alternatively:
>
> 	val =3D pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
> 	pcie_capability_write_word(dev, reg, val);
>
> Naively, one would assume that the purpose of the if-condition is to
> check whether the word has actually been saved before.  But that's
> not what the if-condition does.  It once again checks for programming
> errors or a nonsensical location of the PCIe Capability.  Perhaps
> it's okay to just return 0 in that case and emit a WARN splat
> (or fail silently for the nonsensical location).

The if-condition also covers the case where the store couldn't be
allocated, where returning 0 would mean writing zeros to Device Control,
Link Control, etc. on restore. But that's better handled once per
function than once per register.

So in v3 the get accessors will return the value, and the few callers
that write a saved value back (PCIe, L1SS, VC and the Device Control
update in pcie_set_mps()) will check a new pci_saved_config_available()
once up front. Trying to get a value that was never reserved, or getting
one when the store isn't available, will WARN since both indicate a
kernel bug.

Eventually I'd like to fail creating the pci_dev if allocating the
saved state fails, at which point pci_saved_config_available() can go
away too.

>> +++ b/drivers/pci/quirks.c
>> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev=
 *pdev)
>>  		ret =3D pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>>  		if ((ret !=3D PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>>  			pdev->cfg_size =3D PCI_CFG_SPACE_SIZE;
>> -
>> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
>> -			return;
>> -
>> -		/* Save PCIe cap */
>> -		state =3D kzalloc(sizeof(*state) + size, GFP_KERNEL);
>> -		if (!state)
>> -			return;
>> -
>> -		state->cap.cap_nr =3D PCI_CAP_ID_EXP;
>> -		state->cap.cap_extended =3D 0;
>> -		state->cap.size =3D size;
>> -		cap =3D (u16 *)&state->cap.data[0];
>> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
>> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>>  	}
>>  }
>
> Took me a while to understand why these lines are no longer needed
> (the explanation is buried in the commit message) but this is a neat
> simplification.  Same for the ASPM changes.

Thanks. I'll move the explanation into its own paragraph near the top of
the commit message in v3, here and in the ASPM patches.
