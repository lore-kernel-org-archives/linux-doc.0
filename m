Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138936;
	b=SIWT5fF6ypzy5Ql9y8CBzVxlLvUpmHJDHl2NXbC1tmP48s60Vv8eXlC0riDWw9JfYIbu
	 KF7J0GDNnjdpre1rXkcOHkJ0qSnK2HNNyMc3OoIOJzCKUcz9cpb/b3sLHDBnqJEk3ne6N
	 veXyznKSe2wmoxTCHcSJNqInA4aVnOJkdyF10q7zI2zRE7WPq/sCNeisr0s7Ll3flaUy4
	 ZsXGiq7odT9RsY8WHFm04dQtZKLtcmzzkOjBAX9enGDcdJgzrvqXlx1Nak9QQX+ZXDp9a
	 aeGw7gcHrXFiGSStzzooycod9kJRIIrRZbGDk0d4DBXJitDQtiaQLad93Ivc+mDXs/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
	b=Eoac0RUdisJ4+/v670cRGiGXqcfi4OmpwEmkyU+nPtuhIpHhpUDRDOFlO2tJiWHEVXJZ
	 oRWhF+9HoRGjg2tInsEnq9gUGer1OhWQFCsrjUykXgP/GKJplyIvq4a6c760rEnrrjIvV
	 4XXJBBBwNv1AkYgg0aeQ2RnSzolFzbMyAjBvgxZUAdqEOj55qGXdCaAN2R8HhY9HGEYsR
	 1xpV/89mPnPoeamjuWVRfVDMfFyJgx5In0nmDMWBTlyhTIXzoitdczbR9a6gP4GJhKyb8
	 jLvPHAJG4XNStBiHmiyuTDjpN4xR8dRk8v4y1+FOvAzV/nDR3eWSzt2BA9D3GCAnGUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4C8606A320
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491971ac844so10375421f8f.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138934; cv=none;
        d=google.com; s=arc-20260327;
        b=WhBJeeEQa02uWnp2icsbEs1FllBA4iKG0Zc764FtU3UHqax7PH0m/GeikBYcgeTNiq
         5LRnyzD/Vtm3JbDS9GeeiBZLr4KYcTC2UK1eWggH7MMvKTkwDgYii4rpFCuWOcds4nMP
         k+niQ7RNAoCPuCQoBol7h3nbXHYNpCP20FsIT2pbBTZZeiHLMflJHqddLh6TgUZqDiVS
         M9TYLWDouTX85i4h6atzid2rN+4xLAeBfJiFQ6RstwAIvorqELVYg2dELai4r1kOA6ve
         xg/H6Y+NHCLq/h7rT3jjaJR6TPpIruWT3GUAnLfUaIUKbtWAGTcK4ccdXW99e/8UhiNf
         cg7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        fh=ZZUVv11sTm9FfOCpNfefjb6c0F7NEBEINIHJJIGqoSY=;
        b=qM7E3wEU2ByoCwnVWATIEeHyNwNBFOlySHMfi3vIBn8kL6kzN203bX49m5sJsFakDt
         sSIWjB77TdoHRC7+rzzgOFbYrbpkp9G4AJ+HQE50qtmuqVcu1DEzb/zONESxiaBs3Eg+
         nxrrgBVqEaO9kjWPxlFS/SNvvQ0nlq67LxmcFve3uePKZpr1ydeILbMo0IlxWJkgvb2x
         9sRQxTWfVQtk95gXrFUSQs0k4GJ3RB+lgsMGgK3v7ohfaTQN4Iq3DsoURvXn60IBQIT0
         lXjxcP9TgJi1vloTCONYsLe5SgNgikftLjIbzIOmVzBQTq6WgE68EXHPh1mklGHuNSPN
         hPxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796138934; x=1796743734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=jJV9mCwC4YC5EYeYyTeyYlTDvxT/nq49+gjyKx21OPL+gKyOvX0Nuo8y6KEtiipk2D
         Gf8258kiczZU1o73hq9UPOTTu2JAdjj+y54t4fnIwIqv5oLaHq3EB+UFcgf6cU15/Ebl
         g7zUvPciYtYv3MPlzuX/4Od5aY+lcboU2X3UrbkbXgv2MOiB7y91V7M1qMlGWdsim7CL
         A5tvBFUZVu7KSaEESCdeYqVp9CxtFyMoZ53Z1YXYDQpPXLwXFW6L7M1UkgjQWaRC9dF9
         7WP6+Ryfa1kXGMeLyj2L/T+JKwvRF6gk2izC5w1httgjcFOWsWX40NOE2Lu/7CcTzErr
         8+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138934; x=1796743734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=GU7rADqaTaJNsZP7lAfPJO3cTwtna9uguHKIBDtFt8zy9yjKjCDIxtxlOi7GsAN/ga
         gUJiA0sxZqgeWpmrZhETIhAeT+O0O3jiyWvsu0jJLvdZov7eobZnypRfejtzhInNlHef
         EJmr9Izm+yRaZsL4NJnCtQtYTe8g7f82cREXqbGIS7Lf5MG2efd39C1+z97VbMa3qFFD
         aJ0sSYSBS9LT+N3u5xLrOrtGo3rypERGC5oxjqZ/eGDY5X72BHTbZWQjEBj6oVlf+Ydv
         i9lt7bmmhwxCMQMKeJmJOx+R+x9gTUWA/ldo8moLqHofwhqeWSkQlXQ5IIi8SYe1TpZj
         fRHQ==
X-Forwarded-Encrypted: i=1; AL+hErGKEYJtdElSN9yqf4v5TWdofOonIMq0HrkXKMAJecUGQpw/oGl2rTxtA5cbJxc9ADN+6rlOGEBjMNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8K0gj85CBPnssH3ibClDqPl1ud0RyQnlqn7dUGKvG2z20+9Rx
	1GQPE2qiKK+cSTWPUt7Vwh+a2Zg34qqnUPztQjvJjYKCfINvVqlbPvvj6vzg2IjxRSv1weIvIiQ
	1WVT9YvK6CNA71EQctg6hAU/fr/zIEX0Hrc7L+tiKOA==
X-Gm-Gg: AZFdTZeM6Nm1VKYU4+z6J/WBeMHw0EPKCy+kskyUEdZM1HkaWiz7EZDodynfxD0g1YP
	MuCXkMpjVyiIIwLhkp4BDm/i46F5AE+soe0tjgMNwRfC9yxKjEJwoMHY8Nu8v3BiGE+bB7jBc0V
	3qJhyEaHibnMjcjbv0KWLIi+4ci9J1IlmKXfFrNfs/obeUiEaL3Lxqvv6XCrP7vc7SKd+qJ7LEk
	jxTaS8shi6QypFSlCcBb+WVl2s4Dn/MdclG+5BYDZJhIDfZn4C1Jo/n6zGu415Ddx/L9lqfrJ9l
	EOj5j94nBgdKkII2+UlG9L6oU9z0Q9f+njQxyvSUrvxynZI5fdywEHIW/0SBr5Wrvu6xaE75KPO
	ixW1+gfmsMG0s1XBO26qXjHm0SyqODDV7VmnddY3UJupn4cyFrK0m8VD5FmRtNB1OzMkNhZkGna
	FNAR+OLEV7kM2tm4gXHewN79o6r+LxAFRmqA+KhEm0Zz6l99YY1ZdJV+k=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4bcae6f3c91mr30948534f8f.13.1796138934058; Tue, 01 Dec 2026
 07:28:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 1 Dec 2026 20:58:42 +0530
X-Gm-Features: Aa3M54oRqz7lTT9KTIjfc3-ifEG_InMJwvnD6k34IeNWLAYRof6KJXaEONdaBbg
Message-ID: <CAAhSdy1kUxK2_LQYN1pDj6QnnsnL=2BKGRuzroMCKOBp=MG2pQ@mail.gmail.com>
Subject: Re: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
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

On Mon, Nov 30, 2026 at 8:06=E2=80=AFPM Tan Chi <tanchi25@mails.ucas.ac.cn>=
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

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Changes in v3:
> - Rebase on riscv_kvm_queue.
> - Move page table unaccounting to the RCU callbacks to match
>   the deferred freeing of G-stage page tables.
>
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst | 4 ++--
>  Documentation/filesystems/proc.rst      | 2 +-
>  arch/riscv/kvm/gstage.c                 | 7 ++++++-
>  arch/riscv/kvm/mmu.c                    | 9 ++++++---
>  4 files changed, 15 insertions(+), 7 deletions(-)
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
> index 66e25b6b4743..241f4c19ca18 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -24,7 +24,10 @@ unsigned long kvm_riscv_gstage_max_pgd_levels __ro_aft=
er_init =3D 2;
>
>  static void gstage_free_page_table_rcu(struct rcu_head *head)
>  {
> -       put_page(container_of(head, struct page, rcu_head));
> +       struct page *page =3D container_of(head, struct page, rcu_head);
> +
> +       kvm_account_pgtable_pages(page_to_virt(page), -1);
> +       put_page(page);
>  }
>
>  /*
> @@ -182,6 +185,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte)=
;
>                 }
> @@ -379,6 +383,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77c8b..e92d564f9c77 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -802,17 +802,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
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
> @@ -823,8 +824,10 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
>  {
>         struct page *page =3D container_of(head, struct page, rcu_head);
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
> -       __free_pages(page, get_order(kvm_riscv_gstage_pgd_size));
> +       kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
> +       __free_pages(page, order);
>  }
>
>  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
> --
> 2.53.0
>
