Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139F9606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 20:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K5XagGrQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nlo5nhYJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6l6HdgzdEtQMxVnl9SmhNbe28RmAvg2jfNg9f+llNfM=; b=K5XagGrQ4xIhaezBBXu9Ca/lR2
	+Vt1OFKosq610MAXaTcps5V/NfBiRQnFHxkmLmcj1Z97ItTM5knQQlj9EbrHiAbHaERN92+22Sc9r
	PfyYg/YGEH12cUXB/31Fb9Z3kKY26P+5Cp2N3eGU0Avm5fXQg58AHEStAn3G+WwneZY/ctXe9T/oM
	3gJhgRrK6zNYd3q5qRTFW4PqBbfnEmSR+28tkhwCdpItUrdGmfj8NQTU8p5MbnDs20/7unNzWKaJH
	SUxeYFo/9UL6GnBIXHHndO2htvmkBL3zT+Da9u8C+GbkWSisjei1TLVwDrmq+LoqbHgSPsSbpeF2+
	xGDcpHyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizt8-00000006LNT-4BKE;
	Wed, 30 Dec 2026 20:03:11 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizt6-00000006LN0-3Hhr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 20:03:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798660988; x=1830196988;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6l6HdgzdEtQMxVnl9SmhNbe28RmAvg2jfNg9f+llNfM=;
  b=Nlo5nhYJ5H6hIotxPjuKNbKCFpWSYnQFWYvd6t7H/Lt/ei2mJb1HONfH
   s+N8m6yCo5oSlQHwZ/LA2lr8UF5neS45dkelrFrsrIZIGygVYjzxnzdua
   9OBoh10EfYYTgEpYCMRoQsT0I/i3ifaT7FWd0eVehE5KST/yRT9T6cSTv
   vJwLOHiTkb3qwX2rF8Jx6zRFMfDtez2a+3cL6k1LWDOFKU6oPsb0/TUBq
   uKYj3A8WvwltPj72I7tt5nb2/uEW4BEzxiJnbd+EZY9IRCjezvb+LXj1V
   Afgt/CXXczixKVOxj2xAQD+twdnr+cpHaIiLFAe5C+5DpempILOozb4/E
   Q==;
X-CSE-ConnectionGUID: em0HEF+VRomCaWuDm/+Fyg==
X-CSE-MsgGUID: 9wYhT6zWT867nLflA1O3fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7478251"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7478251"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:03:07 -0800
X-CSE-ConnectionGUID: cB+Jm829SaWwPX1bh+EOqw==
X-CSE-MsgGUID: Us+RGVCqRCaEwKtjCRODBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20417992"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:03:04 -0800
Date: Wed, 30 Dec 2026 22:03:01 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, ben.horgan@arm.com, reinette.chatre@intel.com,
	fenghuay@nvidia.com, gregkh@linuxfoundation.org, rafael@kernel.org,
	dakr@kernel.org, johan@kernel.org, corbet@lwn.net,
	ruanjinjie@huawei.com, driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
Message-ID: <azVjdRdFjqLpoUVm@ashevche-desk.local>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_120308_861143_014712BA 
X-CRM114-Status: GOOD (  10.27  )
X-Spam-Score: -5.0 (-----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
> the per-CPU allocation both when probe fails after
> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
> runtime while the platform driver remains bound.
> 
> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().

Can somebody explain why do we need this revert? Wouldn't be better to follow
the used pattern and add respective cleanup calls?

Using devm_*() and cleaning it explicitly should be well justified. Is the
driver already using other devm_*() calls?

-- 
With Best Regards,
Andy Shevchenko



