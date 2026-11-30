Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796014654;
	b=eR5lW6RUtNHaZnAbc2rJV0L0nde1YCNaw3y9Db0CabpEgVIZAgmuZMcYWK7bGvjjpmMK
	 AME19pz7u1bzZuHvaa2ryVgc6VUMX3+mx3bbi2ljvOzsrxUSJv5saBQDtwlI7untQWEpt
	 R3tBcct1ttuas4OFnlgjU55QaAGuYBNgEgfBQ490FrrCFr9QkwBSFMCq27bavRBeTygwi
	 DE5tK/2K+wSgD7D0P43eMMA0RstLVIOhf2ChVafUhFsOyVsy/LbRnVwW+L8Jzuc0G2LSx
	 kGDzHgN5hAwFfMd5RP+TYgA5APsRrixd/ARo0HEbt49OFOlg4cxYVvu5lsraG4jDBnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
	b=agoiW2nGuSgHoW3Um3cXaqm9OREjJ5g4vSl04CL8Gj9lhobBrdIlB41HC8jM4cIxkz05
	 WgXRGawFeDc7sHodR4/2NLx/5m3Q4R4WG8fjVcE6aOL2t/nU/R7ZanddMmJ/wt4TADkCZ
	 +U3zwRlVPZeeRwk00kTfsitTuiDW1Nc++v71KSG/uQkQGu2jSTspYuDgVk0nHzMbQwVMq
	 sWpPtKmGlvXSA3LF4MHkI19i8FB/mAcPhpRK0SD7Ftf33WxSOlaHealrsqaaa2oJ4r7Bp
	 yTXc77Nm/2tQo+vei/onRXk8fgCpenvr5T64Oj0D7dDujbaz+hR574h+TSvi8YqLKLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4719A606A329
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4719A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4283404f8f.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 20:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014652; cv=none;
        d=google.com; s=arc-20260327;
        b=PW+oAco5QtjPBsAWleg/5ost7qEhHu9ncmb/vu76VshDsta89AQLWf+cTr5sXTb85S
         F9+EPkTMhJD/2f6ph1Hm3H19D6PtkoUAdM4TMRpqQ1djvq6XfkMjFO92oCqAFVXqd7lP
         HvCiBv8urTWeyS7FB0ZskRJ5mrYcD89G1JzjiLRzvUX2kwdYQa70GSY+2IbarIhTtvfJ
         EWqqDNDwLO6kVb/w3fms6n2MWE4n87LzrvlM9JYWXT8gsy9EFLBfSwiNrBf3FYiFcN4j
         z7PvMC16bZy4zToXKdcth/tzQ34+qsVlPRK50KQQTDbf+RQsZ0Ls2zcAZlMN2yaK7BJL
         624g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        fh=ehy7qXX6AeZr0SRrnZZGn9JnFio5wX/oTWAvDcSYqFM=;
        b=FTFFdo7SdzFkt3yT6jWAD7hr0RLS7pQN+5jBZXelZ2yVhQ3F3EOdvYoJn/U1pr6EjU
         Y/6j2NYeCrd6wQSFpiXlvpOYK+KeTE+q5om0XAcJxujCUSaEy/FknpMHa2a7deYRL0DE
         1K2wSHDIPlHkd5ncw+P/maYcTEx281Gv9zsH99RFVPU6fhFnxj+TPNO/0u9ibX2b/EDC
         xqTiWH+/B7iwklmKeoCT5Wsv5Ei/GTkRrRlxpebGOf8qL7QeqmP7dycq53jty8kwQE4A
         111XX+gGwX+j9UiDe7M5wwoIBnxpXEN32VS4yiiZ6lLMjPP75HcRK+4h2MDif/mhbV1g
         iKUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796014652; x=1796619452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=gHozJM9XvTF4W+B5uFhT2KvXfTRK7oFClIH8ubUSypsYXM6l7EErd2pIo5boNGNX3N
         mthHOWXYybyJyhn7PoVFhw2uv69YOtesC219I1ZdGyajUNjXjlDABInxoneXncFIy09e
         +9jzyoYK9Bw1XNVFItmq0mY3xJT6+ewYPjdVe7kJSnL0BckRYTp09Am44YhhlRcL1U4g
         +iJMb82rCK0kYjHj9rNPdare8E3vcBHI0115PSYd9DZBODPtXRK5d1I1LOkuhrLGIrKK
         Tm17oq7mRnu8ehJUNIpaHVzEM6lwaJO7ZzPl13sKi4iFmLHbwsh3dNBqurfHX02EU6ru
         jnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014652; x=1796619452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=BToPfjft6bQV2PAXI8PQoMD+P0IbjrSEXZPqF90N/TKScDAj9RqB6Nz4G9rqJ/4go2
         vNDpD2keCXpm/G4nGONzffKnwc08runPLjp/WD0jqS+wnpREDRur3I/dJ4j69W4ckqY4
         +gPxGSDHEoZKl4cjISPEEPfUHMqnX7DnIgXV4TzNS4Ta2dlaORrT3W2UEJTQ0yh3K7dZ
         70WARDa1RNLy9cYf8r6dXTU52rSfbjyq1E82ErRYbtLcMvOEqa9/o1O43L6F/yLJHvUQ
         0gG6WMSV206WlAVEYWtLqPaxr/01ctWG5ys5OzOpP4yRH9Bhu86HLX7/jvUyFGDFMOdm
         jvTA==
X-Forwarded-Encrypted: i=1; AL+hErHV7qF/gPjD0rp3UUgERRjDgV6/zGGlc7H9S4MOCrXp/8FwtOO41MgHqgL4uuVKpf7mWQkn9vbYwCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z99vm6SJbYgn5AgsJXMut9F874OLQEZrhIs31jh07ylN8ss/U+U
	ah6W06Tot9fFSWAdaCYaH0Ro+wP+AVJfKOWpaCnb2kSMukUw50KIxajBKQOJoW7gJ2j5TNpKwEX
	syHWXWHaN5CI1242jNss+GahCaa5LhuNAMjYXx42v3A==
X-Gm-Gg: AZFdTZeOpQxLYeDHi4jab3e29rkkaNExvtahLndndMhhAeDeQFqs5bfcFSb/fbkKZtn
	/KcvyocR12NmL6++1yr8vy8oR8GwF6xv4NK+qmZjHK0up75uDtpMMa7ZuKQGXykOMo+RdssAFN7
	JpEpgFuluIJeRoJs54Tynk16m0iis5Pb6ZcsvX/Mgi8en3n3Mz+7af0vvSTI7EhCsJc7bO5zEI6
	mDmWTdiAfja1/fzCKjw/AHEIe9IjpMBABI3WmqfzNb0v6unpj5hcUzz7p6mRQw56RCYxWFun1Fa
	BTdkvxlzUdFFA/8ks9zOYxgLMxdNussZ+ZOLVLxEsNMx3qPVlPwBNAsqfcjcyhp6zGeOt+sT1qJ
	VEe3uqtDboceGxGtMC7+VOmsRMZXCk/WfTAS8TyGE87o1R/gbtnNMCNcLyYtJSYPOSoySNAF/Yk
	no85V7XoheYL1JkGjmcMiWWvq1bcDxB8ZzNoewQYDBs0m5mFm2k0/BoOu+
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4aa545e244fmr86326747f8f.7.1796014652567; Sun, 29 Nov 2026
 20:57:32 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 10:27:21 +0530
X-Gm-Features: Aa3M54oIrBjCoEOJ-cFo7n5d8rciUVe-wcl8LjcBX5Byr3CKBw90d_8bUGeIIyo
Message-ID: <CAAhSdy2L+ZSV8n77J7-XNbKSFbqbqbuh8f-cT=DWEe-K6P-21g@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 7:07=E2=80=AFAM Tan Chi <tanchi25@mails.ucas.ac.cn>=
 wrote:
>
> RISC-V KVM currently does not account G-stage page table memory
> in NR_SECONDARY_PAGETABLE.
>
> Use kvm_account_pgtable_pages() to account for the allocation and
> freeing of the root and lower-level page tables, including those
> allocated when splitting huge page mappings.
>
> This makes G-stage page table memory usage visible through
> SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
> memory.stat interface.
>
> Update the documentation accordingly.
>
> Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
> The observed G-stage page table memory usage was:
>
>   100 empty VMs:                         1600 KiB
>   8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
>   256 MiB mapped with 2 MiB pages:          36 KiB
>   After enabling dirty logging:           548 KiB
>
> The accounting in /proc/meminfo, /proc/vmstat and cgroup
> memory.stat matched the expected values and returned to zero
> after destroying the VMs.
>
> This reimplements the work originally proposed by Yosry Ahmed
> in 2022, adapted to the current G-stage MMU code.
>
> Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@googl=
e.com
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

Please rebase this on latest riscv_kvm_queue and send v3

Regards,
Anup

> ---
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst |  4 ++--
>  Documentation/filesystems/proc.rst      |  2 +-
>  arch/riscv/kvm/gstage.c                 |  6 +++++-
>  arch/riscv/kvm/mmu.c                    | 12 ++++++++----
>  4 files changed, 16 insertions(+), 8 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admi=
n-guide/cgroup-v2.rst
> index 9e3c67b02ae2..c79d6432ecc3 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1591,8 +1591,8 @@ The following nested keys are defined.
>
>           sec_pagetables
>                 Amount of memory allocated for secondary page tables,
> -               this currently includes KVM mmu allocations on x86
> -               and arm64 and IOMMU page tables.
> +               this currently includes KVM mmu allocations on x86,
> +               arm64 and riscv and IOMMU page tables.
>
>           percpu (npn)
>                 Amount of memory used for storing per-cpu kernel
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index fa7a468e8edf..cd1a74da287c 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1208,7 +1208,7 @@ PageTables
>                Memory consumed by userspace page tables
>  SecPageTables
>                Memory consumed by secondary page tables, this currently i=
ncludes
> -              KVM mmu and IOMMU allocations on x86 and arm64.
> +              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
>  NFS_Unstable
>                Always zero. Previously counted pages which had been writt=
en to
>                the server, but has not been committed to stable storage.
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 0aace3215d3e..f8841136d852 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -162,6 +162,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         if (gstage_pte_leaf(ptep))
>                                 return -EEXIST;
> @@ -357,6 +358,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> @@ -399,8 +401,10 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gsta=
ge, gpa_t addr,
>                 for (i =3D 0; i < PTRS_PER_PTE; i++)
>                         flush |=3D kvm_riscv_gstage_op_pte(gstage, addr +=
 i * next_page_size,
>                                                          &next_ptep[i], n=
ext_ptep_level, op);
> -               if (op =3D=3D GSTAGE_OP_CLEAR)
> +               if (op =3D=3D GSTAGE_OP_CLEAR) {
> +                       kvm_account_pgtable_pages(next_ptep, -1);
>                         put_page(virt_to_page(next_ptep));
> +               }
>         } else {
>                 old_pte =3D *ptep;
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6861c0e2728d..ab8d8c94a866 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -805,17 +805,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
 *vcpu,
>  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  {
>         struct page *pgd_page;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         if (kvm->arch.pgd !=3D NULL) {
>                 kvm_err("kvm_arch already initialized?\n");
>                 return -EINVAL;
>         }
>
> -       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
> -                              get_order(kvm_riscv_gstage_pgd_size));
> +       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
>         if (!pgd_page)
>                 return -ENOMEM;
>         kvm->arch.pgd =3D page_to_virt(pgd_page);
> +       kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
>         kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
>         kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
> @@ -828,6 +829,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
>         bool flush =3D false;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         write_lock(&kvm->mmu_lock);
>         if (kvm->arch.pgd) {
> @@ -843,8 +845,10 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         if (flush)
>                 kvm_flush_remote_tlbs(kvm);
>
> -       if (pgd)
> -               free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage=
_pgd_size));
> +       if (pgd) {
> +               kvm_account_pgtable_pages(pgd, -(1 << order));
> +               free_pages((unsigned long)pgd, order);
> +       }
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.53.0
>
