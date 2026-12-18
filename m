Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556952;
	b=d1D6ig9TfoXMhM9Nj7IasHX0ZUj9AKmRiNr+wJgAQRhQ1JKBt+4nL9jEubJIW2jA+HiM
	 WTocw7S/cDAHRNuv8yJpPRlpM50jmsmen+h3SHRv/jh7OJi9mVBcXppcxp6I6LFyBe9QC
	 R+nyTag0tooDjV34igw0mM7ATPih6jPby28XetFZI0bYFajfvk+pmjMj0h3IGr163GZNv
	 6+V5tVncu4mBYqanuSF1JmcFjWPD52j94o+f4iomS0sCtED5NH2tvIhHxTpmQifROet1j
	 BFFYxui7lqzPvM3OYktjcz82osdiwxS1yN4Hpu4bbHYM4rGYI5Q+SzrTxb/LDX1Xtfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wl4/cVoEwT2j4cDxdrJk18IOuWdhQlyStDjOEtFOE6Y=;
	b=Nu7IWYkyvv470OX99OQKdyaN+f/wZ3oiwX7ZV69lwcS7MrbCmWVMy7nhw26HJ3Zf30H2
	 MLakFqPEOujHu54dF0cjuQkTJ2Tb6IiC40iHjbEgztgeMksBVIgcnzhNR1Gy2IX1NCUde
	 sai7MHP0dX5sTMeC6LjcL2+41zr4cY1DwxyxHUu8onpek+T23Pwo1Ugv3+nj4Oh9WijHt
	 QJos9SpUXJs28/aQMYtPIe+VqbVS8aSITcJaH2UZO7YuWaJCetJQaMDEeWWkD4ztrEnhv
	 1ylWwFtxbDs07RbWGJuiibmIlPwyiuPE8I5evLUd3jQhG/j+pHUg7T84FGGrOYXeozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bu/FcUSN";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50521606A31D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50521606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bu/FcUSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797556952; x=1829092952;
  h=date:from:to:cc:subject:message-id;
  bh=mw3tY1bsRXebYD63xCsr8KHZ16Gsw//QGxAN6V1ukBI=;
  b=bu/FcUSNC2UFjwGzBhShnnuVFY3OrjPK0VDaIC0g324c4+1E2Y+ZtTXl
   Or937+tfl7jUonrZLoVXj+eJcBgxqmB2DNiApL9CYQLkIot8w3/7FludH
   wTZDyZBeP/6P+eY0wAhMVsDQA3Ah36pOLW+Sy2YDZe9rs+1PWR5FTjT+n
   aq1cJcUk9LbsbMkQQ+iICUQQvFIPhl46Am1R4WXA8slZ1qYTqqvFrgh5r
   a8Osp5HSYVF9C576K69S8lmET/0AJjVXZb/gOvWi3QNqqRodgbwwpa4FA
   2GBk27tAxQW1Y5vyMksxlJvAv8JytmWgc68NmJUeThGqBp7u2Uie7qWZ9
   Q==;
X-CSE-ConnectionGUID: OeCIcvyVQDqtf2d0lwIL2w==
X-CSE-MsgGUID: gCKeiB0jTVinHS41+NlCeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="825620"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="825620"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:22:32 -0800
X-CSE-ConnectionGUID: 2dRbJwEOQXa6odHPlOnMdw==
X-CSE-MsgGUID: 892y4m2WRdao90WXPD7+Jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17945052"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 17:22:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeMfz-000000004Nl-0I5u;
	Fri, 18 Dec 2026 01:22:27 +0000
Date: Fri, 18 Dec 2026 02:22:22 +0100
From: kernel test robot <lkp@intel.com>
To: Mukul Joshi <mukul.joshi@amd.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Alex Deucher <alexander.deucher@amd.com>,
 Kent Russell <kent.russell@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 linux-doc@vger.kernel.org
Subject: [linux-next:master 21079/22923] htmldocs:
 Documentation/gpu/amdgpu/module-parameters:7:
 ./drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:799: WARNING: Block quote ends
 without a blank line; unexpected unindent. [docutils]
Message-ID: <20261218021536.WXhsLkuO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list

Hi Mukul,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: 61b43cf7076234a488409506a6e75e7437dedcd1 [21079/22923] drm/amdgpu: make halt_if_hws_hang a bitmask of halt points
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261218/20261218021536.WXhsLkuO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218021536.WXhsLkuO-lkp@intel.com/

All warnings (new ones prefixed by >>):

   AMD plane color pipeline
   ------------------------ [docutils]
   WARNING: ./drivers/gpu/drm/amd/display/dc/dc.h:2259 union member 'bits' not described in 'dc_probe_outstanding_req'
   WARNING: ./drivers/gpu/drm/amd/display/dc/dc.h:2259 union member 'bits' not described in 'dc_probe_outstanding_req'
   Documentation/gpu/amdgpu/module-parameters:7: ./drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:797: ERROR: Unexpected indentation. [docutils]
>> Documentation/gpu/amdgpu/module-parameters:7: ./drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c:799: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/gpu/driver-uapi:31: ./include/uapi/drm/xe_drm.h:2554: ERROR: Unexpected section title.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
