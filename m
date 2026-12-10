Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905494;
	b=0HrOMGMUb/Qnb5PR0qxjZbZDQWetw+lvAfi59yi4c6oz7CYJzedUkDPhOGPlIlXVngPU
	 VQ/ISt9Ob++xmdpbGj/QeGiP1lidqDqSygdgX8+ZTN/aWMzQm2X/g7i+Z2/1YQSfYfGq7
	 e6qJMS+mOogdg0k5Wglo3RExivVBKnMGXVqyKnGux8OpLB7dYsvwAQWVWRNgnz8RzkuPL
	 XIlK4mZGIMGuyG9dCmfD11fgwjbsGbybIPFdVCaLDu+x5b/TYoQjW/MkuCQpAzLVfNCMa
	 oJ0KGBxZ9yvtvQ0qrRttJNv41G038VAyxWGkko1zKHzUQjDBKk3VPa89t8dl0cocmHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
	b=e9xCVpqR+TtV9gpz/l9mWNBu4HWSrxFvbPsYy8ERYD2kJzIUatM5fb+FoUovpdhBOBu6
	 aCyd/9GDMoyrMYjnZZuWYEby6kuf35rjupe9LcogUhgB+VE8uNjHNl7HhQOg/YNQWCosF
	 SgcCiVlLwGqEJfMhyPcA8M4CRX7Py+eDW5MWruVa/Sv/eRDAaeAZFgtkqEQrV8dFMQbzr
	 njlJgW5YBm+hmVZICbtPNQa8JYS5el345oWhmFX699aVZz5f2/BGzWbg5FNUbCJsCB8YO
	 u2IJGg3+dy4bE1w5Z+YrNpref7y/XO8g6qdJ23lOR8vHxrPw0JHnelLx0988fm+BO/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=ThsEJd4a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6CF606A31A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=ThsEJd4a
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2dbe5c4b0so555783137.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905493; cv=none;
        d=google.com; s=arc-20260327;
        b=AGS3amoj3lh4AtYOoIHPiS3wzG0H5DjDdue+xfZTtXiCsMsmlDeDhpYCOuBrzgKObR
         vf3/KOpuzvql9yXU6rR/Nv3Ei9IAyMqMqUj2alwA1U5SDkqer108xGTVfO8vNqeqOWPl
         /DPggGbApiDUGsBbbMpZouunKhISnRK9VSczZphpUe7sL4vJxNMJoZREdHcJIvub+DHN
         hMWZToHi6j0jN+fYEl9+tE+GRrk6eAyY8qCL8p+AAalKSTSwgrRzUYf1xCCcaQuwAu1+
         rIHy7lIoCDu9gTb0rQef/ZPregX5b8Qtpt7v8YaJZjvDchlErkzNq02/at4eWJkeHztJ
         cKiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        fh=4KYWOKlPCSCqay3HMgOnyzAghMemHBGlayGcvcHPYik=;
        b=fV/73LmKJ4hbRPNnqKtnhGYYqdTMS5Z7AW7/BvLxQku7gtyS1bZFaE4EA+YELw6cUQ
         XzeDscH2H7R//Jnv8OIkThQfN+TR5Hj51b0cp0dixEchpqMWPWhtorWH1tqEshWRTtdZ
         u5S3asHwRS8lfuxxm1kVzG8aDFWxiQGpoFjm5IzJJawTxNXYNaTroURneO0OrlQ1GLhg
         PeG9GNmMhwtfRxHWyVHYRMff7wHEcOF+//TODRzIFkGQze/l1n6KKzRFD+b6E8nBOtfW
         FXXZteBoFK79RYgm0f2lc6vdOmRT/B8IZNBDespFhcDIaWDDJng/cnzKI8xGQn1N82hB
         6AmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796905493; x=1797510293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=ThsEJd4a+RX80slL6n7HCD0B0EfIRdxN11ZO2UsIE7dDSF3TUKdkM2Utw4mQOGEFlL
         Yh9eVJ+ezUIaLzKWhHElAj8aCHyohM37NdSI8o+XrSd/NZZs8TJhshuWJ4kcT7FGLlcR
         CKiuKOg1nTmSItFoTrwRAjZ5gG1DcU8dIHNPkvZCnKsDXb0rhP+dvAhwS/tPlUi9LNu0
         zwoSetQvphPtmJMdtbIdsPHPDXZzFBlXEdIcDn27ahIKg0wgT8+F3s2dk1EaSS4B5/jo
         JZAQbTUC0lX9KBhDbZrqB7CX2etK7+9+gC3VQjqsUNsgLUaADqEe8fzfPXMhp+bOFwxH
         jyVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905493; x=1797510293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=zHJodx7eUHEGxOkuLEy1orfpFbPHg7oVZ3ErfDwQShmjv2PkDkRThv794a9vRz2gcE
         NU4mhfGUv+CytFZGneIIy1CWrcYS8PZgIEL/k8x8/svSHC+CO+XepaQI1L2uea/S6Onc
         7qHvPs1o0zH0sScVQLcWxVBz6y5xOLq7wU4X2jT1HwWBjhqAdzEyGc93XXVQ0Gjjw3mj
         pbW7c7AdtiFCL7/iPQUmRebl03dNQLU8qZhqGzcRm8ZkTXVoxIHB8DvRg657uJABJwbc
         Tez9/bVNaLyFb645sBRbCYn0liImIdMWg4Ae1e1kt62UxNoJc/CuvKFgHr1IXChiQrw8
         MnhQ==
X-Forwarded-Encrypted: i=1; AL+hErGkz8J5g0nrS8gu4mjbbg9vx+6VI4nETcRsLHBuZV53QrZj1bhV0VFr1jsLQw+R/tyF+oiNS7gBLZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8SmG1wx+Si5M+Dvaq6D0LjaRB8/YVE0MtOoLoJPpGSN2kzYp9
	HqC+4OZtQQ+0sf2ATzQUwmhd9OTo9QmVEjsZagCdZEwXRvVJu7MxVdFb0UIMEMIA+PalU7wxo8w
	TkKc8qJANS8INbMJzdyWO/0E6frsy93Yy5HOC+pWxpw==
X-Gm-Gg: AZFdTZcBybadiWdtb0aw/0KdwXpy0CI25xzHiR55uz+iDopAQGJewCJDZ4sMjvlbo++
	ci2McIDUBKUHPFf68BC0I5bEd34IVnDx2G7tmuHO34MtTKfp1O+Z2QFetEhQa4jDuN53fMrdmxy
	AR5INXAtbnq95J4WvkI5Gd7KQH9ZNo6AQvKvVtLu+DdohF342BdBtkSBQEdf6L6AuNEfTDYrf5Z
	Vc3EI2A7SuIDZmxBzQ5zSzEoO4Dz/NNOQF95XbkswMtmhB4e5mfZ1zjbKvHaXwKV5GNlrY75+W0
	aV3N+pPF3Ctbcry3GaYrmktxPE2glgIOFhYbWX5JSe2HXZLO5FMbRMyEyyRQKKxdim1lxMwFUpW
	qjV2eE5YmpIFdO3Pof4zr97kWaXPaN/Tm5ULG+b7J1I2neMXeIe7GtmcVrxPaL/kYKvKV1ql7pv
	oc76oWISvvDA==
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id
 ada2fe7eead31-7db49030c30mr2996317137.26.1796905493225; Thu, 10 Dec 2026
 04:24:53 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:24:40 +0200
X-Gm-Features: Aa3M54pJQl-9fNjTgp8KlDxxOXE_9f-cSYrkg2CTPyp15JQEIrRSMFxNFQsgUWo
Message-ID: <CAF950WJO-8gKZk7cA8MFsnj0oBVRgq3E641GSOKeVg9fnc_3mA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.
>
> We won't hack around kho problems in core-mm.

I posted a v4 that makes the release an undo of the initialization. I
think it's cleaner. It does however add more code.

>
> --
> Cheers,
>
> David
