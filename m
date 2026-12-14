Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AF2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AcRCsH2j;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E+53Dlpa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N+PmZRPKd3a0EUnAsI9Vvx6OwxAv75wvg8sKirSAzDc=; b=AcRCsH2jO2BJcJCF5hIxskxo01
	wCfsnILLmHaXKK1j6opaPW33vLxTNoJS/TgMAIg4vh1u7QaGhGmT3upBGJ/CHP1qt9lKid4EXyab6
	YWKUo61Uqtospgvrlw47RTVvPAis9ajfgmHl3VQW9tA3fMEpZR4Sf1XlWYfoxwqRk4GxDRQhu6a2J
	YWN2fMR/qy+wTYUSTOUC5nXr5TYzBdSxjGBp5FDuHi5KTAH9eAZoXcl85O8g2CUUANW3p26SDXcnl
	nSMZVIUhOZJtDVyZcGbTGOS6OkXB7GB68/ka2JpNoMma5thdYLFFdUXRJBzoD7ITqnkGNMQOkcrTu
	Gk1owHfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd32l-0000000745U-414X;
	Mon, 14 Dec 2026 10:12:31 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd32k-00000007459-0WTP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:12:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243150; x=1828779150;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=N+PmZRPKd3a0EUnAsI9Vvx6OwxAv75wvg8sKirSAzDc=;
  b=E+53DlpaVVAiYkGZfqTFTyu+Xj/J6YT+urUkyaCW+hL8wHmkfJULCuUn
   AlwxWkdLlkqKTai2o826ITFNrCuo8omv5Nh7oc/hPJHgQ3i3d0CnqYhTm
   vXGw0mJiWCI/Ace9nC/spQSbtvsCeFamhboHay2Q/NqDDCbyA6S1tsWKX
   aikJ+FnOHmRhqE2O/kAY89X/mp/hxtDo2nP9bFIA8SnV1O0bPitDvb28X
   A0af7G92hIu1UcaRgjJrIeI9I6So1HI0ljtjh/T/ubpitT3TYtF1V1p7x
   ErRSw5a9wIOxhOMrEB9A2vQe6JKHAbhtcsffaiLrLdQBYc8Vh+Eicsaoa
   g==;
X-CSE-ConnectionGUID: ic54Uy4uQRGVxscfhqFGEA==
X-CSE-MsgGUID: pLi5u/dESym20UicS+AUBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6140263"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6140263"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:12:30 -0800
X-CSE-ConnectionGUID: Y81+759gRV2Vb7HTxsMHCA==
X-CSE-MsgGUID: SXd6RQxvQmCePizC8/KcxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18241536"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:12:28 -0800
Date: Mon, 14 Dec 2026 12:12:25 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Message-ID: <ax_BCaBjhr3Ac-Xp@ashevche-desk.local>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_021230_172296_52274FB5 
X-CRM114-Status: UNSURE (   8.34  )
X-CRM114-Notice: Please train this message.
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

On Fri, Dec 11, 2026 at 06:37:25PM +0100, Andy Shevchenko wrote:
> There are handful of drivers perform the same check in different variations
> over and over with a potential to make subtle mistakes. Unify the check by
> providing a new helper and convert a few users as an example.

Sashiko is clean now. Can we proceed with this version?

-- 
With Best Regards,
Andy Shevchenko



