Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D46A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nouo23bs;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WKa5TNK0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hpVKaDYIo1iE0XvkxCjeojRkJTneI28dVg+++La3lS0=; b=Nouo23bsWHfHXXhtgOAr2p+kXH
	CmeMocWyXLAX9BKUAP42Sdq1/OwaQhKvfSTb2qDc0onvo2+5mBsIcVV/5VcAYEfdrHcigNoY5yx4l
	kUZJQjCLDgqbQegiLW8zgurNsv+kyRTohK1jInhj6iy5qF9aTaXeeH6B9Bnq60gyf1qOz7p8NwxPA
	p5Z8WoHJMRxiUeZaE/ZKLJbcREeDLCnZBE8o2caIkvINhCqsikUczJWvd6lp2d3tb2de1DD+Lt6Wf
	GNXmXRw2sM/xL46QwyN1oW6cA43wEVuUz370FhJX28FyjJlK3JZun3aCP6Y86f0RLDpzreultZtCh
	190X7aYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVio-00000005CZR-0t7Q;
	Mon, 07 Dec 2026 10:13:26 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVil-00000005CYp-3b8w
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:13:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638404; x=1828174404;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hpVKaDYIo1iE0XvkxCjeojRkJTneI28dVg+++La3lS0=;
  b=WKa5TNK0K4AZ8yigBI4HAF6iv0p+/tdqffoQ+9PKOvxYNJIQJI0E4pfu
   si9dMsFRw1xdQ1SChmZNSZbqacK8hFhaBHXzxRQbjlck5ldYYwuu83XIi
   fc9j0yY6QMEvVXji6EVxoi3EW2/aZItv/9Bmm/7vTv1SfjTrWA1N/4Xl2
   OJQ0A2xTlrdBAQTMkX0L00rSURwwBY8248M2yr9KgChI/Tf+WEVDzYHwQ
   dy6ad439v+BK5fuiFIEl7pOtnZcWqbDpjm69lgjM/qDoUhCXShU9PIPLA
   JI3kIOPDyld5HKPjgRXqB7c6aR7XrpukgVrOsEah+jYnt/xOVugDCLiLj
   w==;
X-CSE-ConnectionGUID: ooKpxeTpSRa8onWk8Ttj1g==
X-CSE-MsgGUID: BBc8zVAlSEiB00zFxE9vog==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5553792"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5553792"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:13:23 -0800
X-CSE-ConnectionGUID: 1psDXqlWShenQLupgRef2w==
X-CSE-MsgGUID: UzJIaPncSvK/Y5P/L3txQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15138228"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:13:19 -0800
Date: Mon, 7 Dec 2026 12:13:16 +0200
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
	linux-arm-kernel@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [RFT PATCH v2 01/14] gpio: regmap: use the correct number for
 .ngpio_per_reg
Message-ID: <axaGvCHVJYkf7k-f@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-2-mwalle@kernel.org>
 <awm7qL5J02ivp_XC@ashevche-desk.local>
 <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
 <axFAnZgZ7m7-Tke9@ashevche-desk.local>
 <DNEEA921WU7N.317591BAHCRC7@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNEEA921WU7N.317591BAHCRC7@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_021323_913069_EA8B70A8 
X-CRM114-Status: GOOD (  18.65  )
X-Spam-Score: -4.5 (----)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:32:12AM +0100, Michael Walle wrote:
> On Thu Dec 3, 2026 at 11:12 AM CET, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 11:21:09AM +0100, Michael Walle wrote:
> >> On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:

...

> >> >>  	/* if not set, assume there is only one register */
> >> >
> >> > ^^^ Seems like the comment lacks of an adjustment.
> >> 
> >> No sure what you mean. If ngpio_per_reg is not set, it's still
> >> assumed there is only one register. Regardless what ngpio is now
> >> initialized with. Or do I miss something?
> >
> > But can one register be longer say 32- or 64-bit?
> 
> It can only be "unsigned int" because we are bound to that by
> regmap. Thus I still think the comment is correct.

Okay, let's go with it as is!

> >> >>  	gpio->ngpio_per_reg = config->ngpio_per_reg;
> >> >>  	if (!gpio->ngpio_per_reg)
> >> >> -		gpio->ngpio_per_reg = config->ngpio;
> >> >> +		gpio->ngpio_per_reg = chip->ngpio;

-- 
With Best Regards,
Andy Shevchenko



