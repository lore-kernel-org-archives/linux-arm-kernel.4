Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E59606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCuXDent;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXSHeZRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7l7Nq/5ifabAN+CvfhGRXmNuyv2ntNCeJZJp44YXVBw=; b=QCuXDentjXPUWElZY3OeSznwMW
	8Z+cWQzVWrYHRjawO75J+6D3jIPA2W0yqdlWFfN273f6Z0HkAanDXQn+s+0s7tP84VlDUXvlOeFh3
	c3tAbeG1USh4elKX2sNp5rOczL0/IBsfJ7BIiCx1W44Gs/ldxO5422UXFnOfPrSZ8A2z+SeXevzdo
	Y+a4oioq2mAp8VN5BSmYgjjQ29GdW73r9Z27mxRqs/+ggK5vm/TJd8InnTdqtiMGFrpDnFlpSwq+j
	RTYWlCFYc7oPkAPWu2x7Wm2KR9YjPSc5ULCKEfd9bLSRKw0YvvVsq0pVGAfuVA5L3K/oOPg2WiP+l
	vZQ+vpsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWyP-00000005OWz-1bT8;
	Mon, 07 Dec 2026 11:33:37 +0000
Received: from mgamail.intel.com ([192.198.163.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWyL-00000005OWa-3JET
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:33:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796643213; x=1828179213;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7l7Nq/5ifabAN+CvfhGRXmNuyv2ntNCeJZJp44YXVBw=;
  b=nXSHeZRegQ6I/azTkJqIO/rVEL9m/jbV8H8QYcrAR/jQVkL3blMKn/EE
   TKLJjOBRDqJPRFA3KiuzNWFQEPFwjtvEViKE6bevf/ppz4ROWq79Rqrlg
   CS2D7cM/uuN/8jx07N2TiK1+JgK2ZU3UHmVqMTYp1+dLtCEXcxgXS7f6I
   8Ou2PLphgrAtfpkOSgPbhoMBfpCyf8jUNm/hCAKJoGbUHeKPWlpY4zHK8
   1m1qZzTKqO/0BDLp57X1s6Z6P9AXA+1byhTYH3SdH4Qs1Y6qHfrzUQ80v
   igYfqn02nD4Aj0phOUNlRh5nH/iPdLT1Poqkqg7c5a1LULxJKyD9dQX6e
   w==;
X-CSE-ConnectionGUID: 43x4BUiSR6q9mJrA3ZGkOg==
X-CSE-MsgGUID: 8mKyCviASMaRXBLs0qZeJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5452556"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5452556"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:33:33 -0800
X-CSE-ConnectionGUID: f+PxJXTzSGaXH4bGLFdR6g==
X-CSE-MsgGUID: rrFfuKkYTh+Txl0Td/vj5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14794980"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:33:30 -0800
Date: Mon, 7 Dec 2026 13:33:26 +0200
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
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFT PATCH v2 04/14] gpio: rtd1625: create the IRQ domain from
 the gpio-regmap callback
Message-ID: <axaZhpxuiXzOyaOj@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
 <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
 <axFCcOIS02In2zCR@ashevche-desk.local>
 <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_033333_871229_159731C1 
X-CRM114-Status: GOOD (  33.28  )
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

On Mon, Dec 07, 2026 at 11:43:17AM +0100, Michael Walle wrote:
> On Thu Dec 3, 2026 at 11:20 AM CET, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 03:37:17PM +0100, Michael Walle wrote:

...

> >> >> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg)
> >> >> +{
> >> >> +	struct rtd1625_gpio *data = gpio_regmap_get_drvdata(gpio_reg);
> >> >> +
> >> >> +	for (unsigned int i = 0; i < RTD1625_MAX_IRQS; i++) {
> >> >
> >> >> +		if (data->irqs[i])
> >> >
> >> > Do you need this? It seems to me that irq_to_desc() returns NULL
> >> > and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
> >> > it's a tricky code.
> >> 
> >> Maybe, but I couldn't find any code already relying on that. So do
> >> we really want to do that here?
> >
> > Because nobody before really went via the macro jungle to understand
> > the behaviour? It took me half an hour to hour to get it, actually.
> >
> >> Alternatively, we could add num_irqs to struct rtd1625_gpio and just
> >> end the for loop at that boundary. But I'm not sure that's worth it.
> >> 
> >> I don't care too much. I'm fine either way, but I haven't looked too
> >> closely if passing 0 as irq is fine.
> >
> > This depends on the IRQ == 0 valid or invalid. In Linux we consider IRQ == 0
> > as NOIRQ.  Do we have some specific code that break this?
> 
> It boils down to can irq_to_desc(0) return a non-NULL value, correct?

Yes. And only weird cases might lead to that.

> I think on arm32 with SPARSE_IRQ enabled, there is an irq #0, see
> [1].
> 
> We are using irq==0 as an indicator to say "this slot is unused" if
> num_irqs < RTD1625_MAX_IRQS. So if the above is true, we'd actually
> call the disconnect with a valid irq_desc.
> 
> This being an arm64 driver, it's not affected, but it might be a bad
> precedent example.
> 
> If you say drop it, I'll drop in v3 :)

data->irqs[X] either *all* 0 or all non-zero as far as I can read in
the code.  So the check, if you still wish to have it can be done only once
(data->irqs[0] == 0, or memchr_inv() against entire array to be sure) and
guarantee that this is the case for the optional IRQs.

But maybe we can leave with this mostly redundant check in a loop, it's not
a hot-path after all.

> [1] https://elixir.bootlin.com/linux/v7.3.4/source/kernel/irq/irqdesc.c#L552
> 
> >> >> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> >> >> +	}
> >> >> +
> >> >> +	for (irq_hw_number_t hwirq = 0; hwirq < data->info->num_gpios; hwirq++)
> >> >> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
> >> >> +
> >> >> +	irq_domain_remove(data->domain);
> >> >> +}

-- 
With Best Regards,
Andy Shevchenko



