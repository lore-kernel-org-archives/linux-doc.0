Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904029;
	b=cJyMkj1yHuU9F2PJhFkY2FpL2DPoCkQbtAId9rM8T4a+gVjn0QTHb3d4vwVk0C61IWeg
	 uv5DVUSp3hLkszFtz/0vCMhbdnP8Pkuwhs2VnTnBZz1GOxy9aOBAUmX1rN7rgH/lQMNZU
	 hZTREa3h4+CBbxqkVsfF77i5Rq5/sBeoe75W6g/QDPXkVbPMvU8mZoiHM7Zs+vYfpGKvU
	 0lqeYDUs39Y/XHWSl9ERyBs141r6+DTOJX6fYeCE3TdJXs6zxNASPVr9IxwwKQo7ucVEF
	 ChwhU7eDRAjvlqiTOfdj3PYGutH9nHZvrHFdFPpWnqXo5kIkhqpJFj3roLTzRrYcePg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
	b=1abUetKwXGxa2i10mDIZ3Vwto7Wn+fiDZvmA2sUTUIjJhG/XYAYDscEDcWEHqEMwHIDR
	 SQXVGh6+7HfhAiu2RaC122LwxjOcXtvbE5CDQqnxmtGTuwBXNQNZyGAuhZgB2G+3Omp3T
	 ESdbo0EML2IsgQbdDgceAH561Q8Y+8+Win5fU9xa90wKejZwVZrAwL1oH72JybGFRp4yq
	 jUt+us1pVTgeKU2oWT+7UOCEpcR1QNMeOmA1oh2b13fjXnkOdfy7itmOYbFmGxmq0Kp94
	 XcR0yhqU7d672pk2JumkilAHmGRXzQVo42iCZV8ubOsh4XgGmiUjX3LhJM8mdVPFaNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=bViFMNuU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC20606A32D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC20606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=bViFMNuU
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f0253fb411so170596e0c.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904028; cv=none;
        d=google.com; s=arc-20260327;
        b=P7SDSsd7pAEOG4ZaRpbLnDIjUjI8/6Bm1dsQTnqtqwZc9BMQT07ECMw1Hnx+gxGAgn
         QA3B1P4AS4Ju5od34qZtLvxDw8FfvjkqipzdLsPmzEF2EEiktG8MuLlIOxLurjTh6Iz2
         z8RW/Bjk6ePO28xzqdLRMva7/TDExN5xveThcNod895tFLASY1We61rWKWYr2UFbKCaR
         H939pUe2LD5bgkRBz3B7SwtG1NTU2/ubYXpCUYJ3htWDICj72IBLjHB/Uy6aeN/MZVtW
         Gl0oxgXGdrutqg7+eGEXn9qC+hcHmH0ygExbUubrUUBDOduPo9DzoLu7GmSegWQQq3CR
         RKyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        fh=1g3XRs4+Qu+hHMLy7MFCbGa1CxZGZk5x1gkx2a/FWtQ=;
        b=eV1hoprsFhl2AArivqcwzB6ry15Tjoaa+59Ou5/IfcRszk3FZUlzAmyD3mqpYSqmm4
         AF8ZriwEd5PeCNUQcLlPzl1s+4QzJ7qeqmvD9L8ztr4Szytazagp1L2rq5nwFfvIUoMQ
         rAfexELlmwCL7KaXF3uGOSoThYLlBujtDorbY/yxef/2PseRXU1OUThy6AXZzmfmiwx4
         QPW56ID74Xrf2YpjuIX+CPbYmrM7f6qSohQ9fY1FoSWT3g3eczV5d5qqaeLAK+Vy/qf6
         z9I9OL0nU468JmapZt8mSbexIx8KGDh9AiA8nlOUzgfrd2HuCUZWfbudnkRwwXkJ6bXV
         1ZVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796904027; x=1797508827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=bViFMNuUwlbsl6hGYhpMWlbV40h6cDiB/ciasIUnXsYPO1AtOaZeMCEqgxjnTH5c84
         NIiQLma0y3LZD+FuH7J/R85idcmAClYB+RlY8gtmTsxvEmMO6f0FS2KjEQnc1fqnf65M
         uF/Y6h6hNEgV/HtlANPyzuJ1/pRvwoEds7KPBOM13B0ioio4kEcipEOneZPTaL7ckY3z
         +XOd9W2T9PmPLGnMahc6FviMEnjOOrYlKIaIn/6EV8Ktzp17XB3LY7gAqTqD4nA2tziI
         OMSlKoz15sejbf2vNca3h5dICiVkqyc0FVlFLykoQHv0iLarqncvGAdcVfekCzczeOG7
         chnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904028; x=1797508828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=f9GaE6uDHAIJAPcM9lo62yLXZFM/UmpUesj3RvuIond7P34nUosOXN0zVr048XD3+X
         2W4D6JW0/VaHgz+wQTWplog5EfYDqnL6FCgytyj3k1eS1keGavd+xdCVPoqbno3tWmtk
         G0sFiIjSQsQTthE5q1SL2uPGdKg0NpoKjuwNQ6Yx2sYeG23cDl7TrS5rw9clox4Oi8uc
         Xx/cBcTSCZrAjlDeIxLLJuPySYzQHYCVYMbvds0KyVUrCC6lTPF2fl2UKCuNeKHE6iFC
         ASkUjo87QcdXX7U+iksbtgSIqksf/djeCjCoCKV7xZzd8B3e/QCUqjN/AH5KH9tWOLxY
         7BAQ==
X-Forwarded-Encrypted: i=1; AL+hErHBDLhVaVheVV+VQ2heI/pKPihPgiT4CH9+fb/yblI4NJq2e2dvrnPplZlkqP/quNuq4T8ON8ygdLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhYri6x9hJD+r5mKCwgLLWLL0CdHvaTe5mWQRmXhH9i0tRCmKb
	czPRpX+akHQsGg/ct9o+58DRUW0b10DA5yQCkWXeYEYIwU0OdWXHKpiF9Vm/BKrLG4JMnf9cFZn
	KrAYOPa+USp1f/7/l82FF5vbYN34oxEQmiSJLOfA0DQ==
X-Gm-Gg: AZFdTZeVFeDEgB5V7aVBqVtbYq8LLanfenCufhz7y18tGUWWxFBWmJFI3zEIeyUmz9z
	UWZRR4niwFAoCrMGCnDRNzF/AslYor/MCfMy9m8ldIizSkD5y190WU7+DokFkL2lxGjHkWMSoGY
	fVNrams3/RkEewck0O0UOPaskzi/Vp6v1S97v6eSkj8Nb3TcePeLeiHPkWZb8a7v3lsq6feW6GM
	VT3WhTiV7DCP8XLBDPiil/5PWxD2Zgzmpov4UMTZsEj5IAavcko+AVs8wHf4eJrIj+W2eZUUNwO
	x7Orl4L5xbsqyTQ7HhY5blHcr7CzCMayPNxqSWTlrPI8Vzw05jxAZ6rG/zqYTtXZ83nsE9L+JlQ
	NC0nKyI58phit0zciKz1N6/CiSNGVmnMU0QkpnrCuDW5tyaA+4B1J4fwrwVQ1ccUHvI82O2x4UP
	D77olq5QqI4vPNxjE0TP+90c/JbgMjbmk=
X-Received: by 2002:a05:6122:310c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f053337368mr2716409e0c.19.1796904027606; Thu, 10 Dec 2026
 04:00:27 -0800 (PST)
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
Date: Thu, 10 Dec 2026 14:00:15 +0200
X-Gm-Features: Aa3M54rT6CpOAfoDia5N-ifbC0tYgHowmFBV9-fGpX0NnvMNJvF_0Ng-d_fRcME
Message-ID: <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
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

A command line parameter exists, I'm trying to avoid the associated reboot.


>
> We won't hack around kho problems in core-mm.

I'm trying to have initialization return a handle so teardown can just undo=
 it.

>
> --
> Cheers,
>
> David
