Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B97606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EIuX066g;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8ZcvqdZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8hBPQ47j+7Du8A3LwKdym4IjX8DsfFIZtJo5KXO225E=; b=EIuX066gF0Vm5PURt9alkjkqBo
	Jhk2Z50Z2DK6xe4w6K4xzNhm2QOfC9vVDVFDno6u0U0IiVhnX/ScfqTdQEpP6xz7aDl3KNM4ZXDGm
	BuuLi3nLi6X7kbkwPmUJe4uaLhC8p+PVto6zegYkWpa0jhiFp5GmuJ2ztynel3scf2zKnoZCB4Cb4
	B4Rd63bmU6Cb9VmAWqg78DQIi8ekdVNHgBodZnCnJws0iLVhVv+UBB5MwfQJuAWG1w7bbawetdqD7
	/leN5p/hIZxqU/33MZvYIOgoxr2TPYqB/IsbGwGE45sYuCC1PW20o+p4ooj6Jcc+0sAGFLX4TuRaT
	ux0Hubdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfUZ-0000000Faw4-0RvP;
	Thu, 10 Dec 2026 14:51:31 +0000
Received: from mgamail.intel.com ([198.175.65.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfUV-0000000FauI-2wVj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:51:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796914288; x=1828450288;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8hBPQ47j+7Du8A3LwKdym4IjX8DsfFIZtJo5KXO225E=;
  b=M8ZcvqdZk32nUfJ5qlxY7algn4pe8y7DQSNKAm/1KnSbmyY5xtx7/uL4
   IagDANHcaqiK/8aHt+z93wQ6ThsGXYlb79ghCeCOu5Q4eaVlZHb8AJBD0
   yE4/exDw9idKUXt3dMIhgtGnOU4n7kwF6wtUh7bFyzPQjrk8Cod9ko67r
   nf4Udoc9lgtTwLnmdtfBoHKlyhfIFrecHjMRhPnHhWwygCjx6/gqdVTCk
   KUOcC/AvB8VChsJj6HZoGiQaKYP7qAZzokV9wk5xtbwngipzN2qF5zFYJ
   2m1sZMVKpZ9ALEk25gmj7SwvvKD4VuR20idODDfNywZT8/hP8W2lHAVT7
   w==;
X-CSE-ConnectionGUID: lhSe/LnrQ/6aunYb+8IYjQ==
X-CSE-MsgGUID: yiv0biI9QHytZ7ZVUMXskg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5836173"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5836173"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:51:27 -0800
X-CSE-ConnectionGUID: jPNH0+cbQH6yySCFFu70+w==
X-CSE-MsgGUID: sp1CEq+dTAWq9A93jSJXDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15489715"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:44:24 -0800
Date: Thu, 10 Dec 2026 16:44:21 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>, Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, Long Zhao <zl020895@163.com>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Message-ID: <axq6xfkuF695Abfe@ashevche-desk.local>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-4-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209155314.2686390-4-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065127_785583_084B1A15 
X-CRM114-Status: GOOD (  16.19  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:53:01PM +0100, Michael Walle wrote:
> At the moment, an IRQ domain is attached via config->irq_domain.
> This means, that it has to be created before the gpio_regmap_register()
> call. The callbacks of the IRQ domain might use the gpio_regmap_*_irq()
> functions. Consumers can already use the domain as soon as it is
> created and this creates a small window where the callbacks dereference
> a NULL pointer.
> 
> To fix this, create a new create_irq_domain() callback, that is called
> after the gpio_chip is added.
> 
> Also add a remove_irq_domain() callback, which is called after the
> gpio_chip is removed and before the gpio_regmap is freed. It is supposed
> to dispose the IRQ mappings and remove the domain.
> 
> Also ordering of the resources matter, so we forbid any device managed
> resource handling. Any resources allocated in the create_irq_domain()
> callback has to be freed manually in the remove_irq_domain() callback.

Okay, this contains some temporary stuff, but the series converts all users and
kill it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



