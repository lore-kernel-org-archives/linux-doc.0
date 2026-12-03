Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796260391;
	b=X4MXHTBIcOi3rqaSmQ0OOyjROaIbm0IYLPZyETGftGcuNura6QAocRNgCt3uGAmEYxAI
	 ddDM+IdaxejMxLzF8KF9dNVA1D/MaieDgJ/gIFCxJQcb4KrVwuwCddStNaITQaKWoxR1F
	 VqybZYYjncgGYTZEexATaBm98UN85ODweXbKIvDpXsWma2e2Ffz6Fa1HvXO6O3iO3Mf/e
	 f9rKl85Fo3llyS6dNOkSeJhcAv/Q9thuvNFWd5jLGWng+UNFaKF02FYrTgAzTbHIetmKQ
	 qwFymJnN2jFS29fJa138hyvAu/vYK75uJD3YDOVgU1/sgf9av2gyCJMPuDph4WAGPBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
	b=VUFVuT4Lx2qm5dW/7Zx4LYlvSFaQYCXpCwDgUiZDp6ReR9afN8W0Mqv35nMKAA3LG8GS
	 dguUmZpJpVVwrHshYloyHkSAcDwcCo9LdJbKwMK0Pyi7SJzvUDt/Hhpb4KogDIVjod9FS
	 pdwxofuc1E7OX7B8nZcbmp64uSHSMR1KpvKI9Pm7TvSs3pL20ivU2f9hnmKQV8NT8ewdR
	 6C9Yha4uriz3RXwJC+DLlIxtc1T6SXAionI+6tFHZW+PC+SBHClDkJUM4Dw/i5++rZ+ru
	 wkpJ5x5pl5rbv+vhWhGF5jMQVC5r/9OkUI3QNcTkVgQdHHs7TnT8pKGGHWHO1TfyI/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qExL/I/k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC192606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 01:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC192606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qExL/I/k
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ab1e5a01a1so10425691fa.2
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 17:13:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796260389; cv=none;
        d=google.com; s=arc-20260327;
        b=LL+VGb7sGS4UjaU2S3bQjzSmhlU5vJGDl9G8v9rUe+7UtFWo651R0/9ra63dYhJeAy
         cstrTkRh1Qrqa26nUU+NcDTx76aqzjLiGmUM05bHbQmX7oc8uFRH3G4ZqpJfKLlAMsla
         F3ONr8AWsm5BwDf7VKSB4QEBQIh0MCRZYFQxBajhp7+zgtqM6IY6krAldBHjnPRq68kA
         mLLZJ5rcPXMuxdN9DwlOC/IKRrbim2BiKlFl9seGr76U62t+xy0hMoi6DwEGP1UEOO+l
         ZmskQzy0r7SwSQuA5nOLjSsSIGluaBf1gSlLSnOc2SmNpe+7C9zfYI3s66RswopciPCF
         WIcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
        fh=jJdk9aVoklEuJdr79t5pHtKT477aLA/YoTiAYGvHKmI=;
        b=PSQDXudAddqvNBz4k5FnPYJ2sHGA4AL5682RgjeSr8Fpl3Blnb0EuPqePhG8tNoFhk
         Mm3mBtxPtVYPnkDy3HN+J9OJShi+CBR6pP0ViS7JdzRp5jFeHcBaw/ipSK3rkP1201Yd
         MRiGszsZYnTV571nvlHNAVvIfxSfPCCp2AdZgUvMly9r8cFR1u0kZ1Pgl0grfE/Z5vBi
         H3udEPzKm+uGv2VrTTq730KKK2f8NaxVxsjsSY5mhoAC22uLs/fZ0eY81PBqMkiStFyy
         yNlJ1oPs1tannXDXSCAwQb145OiH7sLacF2HPMgpCFsUGUenCfDxqlniexHA5GENds9N
         CtWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260389; x=1796865189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
        b=qExL/I/k2WEoDsV5a4I7xkGX8Fxg7ncTOKDSPkwj5xeYNFNQx2BEJTciKEFToWMCPQ
         MbaWYA+C/D4AHKPihGUs895KNTJ2PaJdqT/Pj+T4PZMnzpGAqlrXD2BPUjHGpLc1otgG
         gULFDcmm5GUSWMyd+JvBJBaRxrcYOblTG2j1j+Rqrp5npajaAg9hYJwRQc39Ld1WtMzo
         MR9TqxZlP7ZLPZHDN3jXxLRa8rMLvSGfY6hnG8WzugyQgIXgrwKOyFbWWSI5OjjuQRPG
         oTEN08nbauKGBPwPo7CSv9X9PQDtfPwgRlwaDPmSTl2g1yN2zJCBGwXx55aoPcelz1OF
         T6rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260389; x=1796865189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
        b=pfBTy8d1ZGbwoikcrtL6PGdf67Kon5cx709gUpiOCp7zbaaXOMbCm9w3QR03nVoW7m
         SZ2UjZejLnKsmUWphFKGFfUngjrDxxJ37vlLDW3d+cCszAG6Aml0pb19GWecCHVNzg59
         65rE5g98cN5rLz8GMSNfs7z9VsxgPPvpC7TEY2aLfVSsF1OazI++fP6Ghw9g4MyVdG8a
         i0CnqAZqnmtN0gLllkEQwi90KVAXvSqDUcGXTYCB/emLg3N3Kpssxvk92IoEGRL2TwMJ
         dL0E10rrkvUDeK3U9j+jdCQ7mPfToKisbFnjKyNJehD6L7GJmFzJK5MDBMtGh1BLdDk9
         YJ0Q==
X-Forwarded-Encrypted: i=1; AL+hErGKmobVibSV8Wqd6dDZi2NETFDFxKd8lEDkJCXYCrrAOls8W9rNs+fEe0/NA+bfKksfnjeOFmMeP/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fIhQuDo2mnOaChnUxdBOPjvltIZ2MGq/aJOGypk7RzytiJbzx
	vooAneJO4yrsC4Sn/IdjZL23sAUGRMgEhW8KP9h5PJuAIivuDfHVO0/gXCLy+8oCqYErnwFws3C
	xu8P6nbDAVRHPwGXzmRNSF0bX+mxp48k=
X-Gm-Gg: AZFdTZfbN8InO0tsePELkn6XogISie8w/+IZivR3OMi0TYOiRvqtEgCss8YbZcd5YJz
	F+K9lNRQw3ctXvonDy4ncGmXNUl7XlgHnfHy+RN3T94VG1oWMAR2/74bd9PMxZqQBd81/3P/MsB
	qRnpAVD48eQl7g4gWqqQ1nOVfGQ8IQNsTd+jDbxTaOwYzBSha2G/bx7kzWQZBDxx1OFiv99VhWQ
	wBLRUvsg3a/Jk0LCElJz/X5cxWnvVjd98u/ohiLcm0IItNpjjqS+izQhBQ71ZDYjMK8GXxZRKe6
	b7kT+viXVEXh3R4PNUhGHCyz2l5eMOLlrgrSHypGag3stuZunwCKiYLyVdJ89OdF5QvY57d3iVA
	yO8Qxj7n1363Gnc8QoQ7ROCD1fwXspKxaLk/+g6eqE2rca8dCSHlNx9eMBQw=
X-Received: by 2002:a05:6512:234a:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c37aeaf196mr62526e87.0.1796260388653; Wed, 02 Dec 2026
 17:13:08 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com> <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
In-Reply-To: <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Thu, 3 Dec 2026 09:12:57 +0800
X-Gm-Features: Aa3M54p474g3IyZvOFhABwVTZ-Bzw1YvVeUF0zlBsd4niFj_7xbeMWmYhbzs9Kw
Message-ID: <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Randy Dunlap <rdunlap@infradead.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Shuah Khan <skhan@linuxfoundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Barry,

Thanks for the review!

On Thu, Dec 3, 2026 at 5:36=E2=80=AFAM Barry Song <baohua@kernel.org> wrote=
:
>
> On Wed, Dec 2, 2026 at 8:14=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail=
.com> wrote:
> >
> > The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> > documented as can_swap, but lru_gen_seq_write() parses it as a
> > swappiness value, the same as for the eviction command.
> > Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> > anonymous memory only") added "max" to this field, but documented it
> > only for eviction.
> >
> > For aging, the value decides which pages the page table walk scans: 0
> > skips anon pages, "max" skips file pages, and any value in [1, 200]
> > scans both. Document the field as swappiness.
>
> The description is correct, but the subject is misleading. You're
> fixing the documentation, not documenting swappiness for the aging
> command.

Agreed. I'll change it to "mm/mglru: fix the swappiness description
of the aging command" in v2.

>
> Also, please fix your Git configuration so that the From and
> Signed-off-by email addresses match.

Sorry about that. Gmail rewrote the From header. I'll add an in-body
From line in v2 so the author matches the Signed-off-by.

>
> >
> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > ---
> > Tested under QEMU x86_64 without swap. A task in a new memcg touched
> > 64 MB of anon memory and 64 MB of a mapped ext2 file, leaving the anon
> > pages in generation 2 and the file pages in generation 1. After
> > "+ memcg_id 0 3 swappiness", lru_gen showed (seq age_in_ms
> > nr_anon_pages nr_file_pages):
> >
> >   swappiness 0, only file pages scanned:
> >             1       1013          0          82
> >             2       1013      16394           0
> >             3       1013          5       16448
> >   file pages moved from gen 1 to gen 3, anon pages stayed in gen 2.
> >
> >   swappiness 1, both scanned (200 gave the same):
> >             1       1017          0          82
> >             2       1017          1           0
> >             3       1017      16398       16448
> >   anon pages moved from gen 2 and file pages from gen 1, both to gen 3.
> >
> >   swappiness max, only anon pages scanned:
> >             1       1028          0       16530
> >             2       1028          6           0
> >             3       1028      16391           0
> >   anon pages moved from gen 2 to gen 3, file pages stayed in gen 1.
>
> These words don't seem relevant at all. Please drop them in v2.

Will do.

>
> >
> >  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentat=
ion/admin-guide/mm/multigen_lru.rst
> > index 9cb54b4ff5d9..431013f098de 100644
> > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > @@ -122,10 +122,12 @@ the former is the largest and that of the latter =
is the smallest.
> >  Users can write the following command to ``lru_gen`` to create a new
> >  generation ``max_gen_nr+1``:
> >
> > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> >
> > -``can_swap`` defaults to the swap setting and, if it is set to ``1``,
> > -it forces the scan of anon pages when swap is off, and vice versa.
> > +``swappiness`` overrides the default value in ``/proc/sys/vm/swappines=
s``
> > +and the valid range is [0-200, max]. If it is set to ``0``, the page
> > +table walk skips anon pages; if it is set to ``max``, it skips file
> > +pages; otherwise, it scans both, even when swap is off.
>
> I'm pretty sure we don't scan anon when swap is off, as
> can_reclaim_anon_pages() returns false. So please drop the phrase
> "even when swap is off."

I'll drop the phrase. As far as I can tell, though, the aging command
doesn't go through lruvec_evictable_size(). When swappiness is given
explicitly, run_cmd() passes it straight to run_aging() ->
try_to_inc_max_seq(), and the page table walk only checks
walk->swappiness in should_skip_vma(). can_reclaim_anon_pages() isn't
checked on this path. My test ran without swap, and with swappiness 1
the anon pages were still moved to the new generation. The old
can_swap text ("forces the scan of anon pages when swap is off")
described the same behavior.

So the phrase isn't wrong, but it isn't needed either. I'll remove it
to keep the text simple.


--
Thanks,
Chuanhua
