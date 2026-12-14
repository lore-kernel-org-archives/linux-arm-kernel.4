Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0189606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R1SAsJBL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MgbMb1Vh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Zf9kJUoO/lleytb18hrCWcD1SCAr/bUeNEYB5s9Gzg=; b=R1SAsJBLFFLR52n0x8nrTemdK5
	BaJHdY7NwvWXsdOsRmRLOnKNGvEpzjPBPEm3tMpsZz4pujtu2l+2nYWA5qgZRDi2CaOIxQrBelEJb
	FVcTULpo0DThrIAEglTButAK720NG+EIlBqsYAeqAX2XMTVYVv29t1U2iz1cm06KwuM8NWUfDtSnb
	3chW1iLWUyj0eGd8bwVFXMXmxQcvS+8QQeK2NHZubxif+ycDbBrKbJZhcISBGh48JgtsNCGTq44ha
	6j5ngdToi+FlA2lKxnWX1cDci+srrLonXItXyU2O5ue2rpQMr+7FqlKENWOO2X+ZewVuyTF7yT5Qb
	hw8U725g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7m3-000000080QO-36Z8;
	Mon, 14 Dec 2026 15:15:35 +0000
Received: from mgamail.intel.com ([198.175.65.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7m1-000000080Pq-45UM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:15:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261334; x=1828797334;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5Zf9kJUoO/lleytb18hrCWcD1SCAr/bUeNEYB5s9Gzg=;
  b=MgbMb1VhFvhLbzo8inroE1Lad5pXwFIdOqM5vEQZd31bta49ZC+J4DIO
   tNftyfmyjDkd4C8HQDz6fe0CisRCpj5ZuhTznWky5IaAd5GugBAczEMM1
   s7pNRxz1EI68WJ3CsswU2OQY0oeLHyz/dumNDtRIP8puhvtGTKV7LrLDg
   weRuAhcfW1cKAXwAMJbeuuN3EF+o0UmkupuCV6zy1FJScpkanlemtA2YC
   /o4kN2kBl1cLDlphnWW9LFF7Sf8KnO3RcC9oQ/sYAcc4Bpv6AId4RA9dv
   L+8bwTWoBYdF3ctnRJeR+U+c7IN05yB4xuEiE8v2XHBMFHPysx1nwZE40
   w==;
X-CSE-ConnectionGUID: HZnq0s7YQ6S9CHKArtwCag==
X-CSE-MsgGUID: l/jbvqNiT32JAo0oIpJbFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6310174"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6310174"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:15:33 -0800
X-CSE-ConnectionGUID: Zufgng3wQKuFQIgoLN1kxQ==
X-CSE-MsgGUID: pD6J2V3CQiK3153qN2DApA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16863075"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:15:31 -0800
Date: Mon, 14 Dec 2026 17:15:29 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Message-ID: <ayAIEWoLpU5PfVWv@ashevche-desk.local>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
 <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
 <tmqd6onhi2yxu2ksr7y2vjf52zkaji2dghm3cvijjpntlkdbtn@7mpif3yuuojn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tmqd6onhi2yxu2ksr7y2vjf52zkaji2dghm3cvijjpntlkdbtn@7mpif3yuuojn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_071534_043956_B8B8D76C 
X-CRM114-Status: GOOD (  13.24  )
X-Spam-Score: -5.8 (-----)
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:29:34PM +0100, Bartosz Golaszewski wrote:
> On Mon, Dec 14, 2026 at 12:12:25PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 11, 2026 at 06:37:25PM +0100, Andy Shevchenko wrote:
> > > There are handful of drivers perform the same check in different variations
> > > over and over with a potential to make subtle mistakes. Unify the check by
> > > providing a new helper and convert a few users as an example.
> > 
> > Sashiko is clean now. Can we proceed with this version?
> 
> Yes we can but you sent it three days ago, haven't we talked about
> giving me a week to respond before pinging?

Oh, you are right, I thought it was somewhat a week ago, so much were going on
lately...


-- 
With Best Regards,
Andy Shevchenko



