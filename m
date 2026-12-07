Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649ED606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BMiFw9ha;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gJzWvn+N;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ANE9roMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+IOz/E524znOywMjg1AcPNmLT6T56POsi0wiRtZDy8w=; b=BMiFw9haLgtr8km0zdiG9shsuo
	snIg2wODJU0kNupeRZLctQrUgA01NPl2nCjyBo1mgZ1iHt1fmdTdLavW5iMsvuQO0VPkmVHON1nDA
	HVxF99U+IK+njf5mv6LjnJCRGFU5Foqk+YLetFUXJ/Jedu0dl8wBNwi2/uFd/m0rd9Dr3TbV1qJPP
	41NOZfg7zMZAMWTO30dLNXBNnoGa/M4rx509rdwHfAVyJTT+qF2r7W1yZdIXCHJYQnZbdeSqe6049
	pGsbducCaNWFUyF38Lh8xGUcejEfMbvLyToSd6aSZzxJDc6ZOVclCXRcjrZ411bf5BzHXzgY/QIWt
	PfDdizVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabKp-00000006QDg-2F9I;
	Mon, 07 Dec 2026 16:13:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabKl-00000006QAE-0Ew5
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=+IOz/E524znOywMjg1AcPNmLT6T56POsi0wiRtZDy8w=; b=gJzWvn+NF0OrnSEWS7KGBOFcPX
	3j6MdGEn5va3SYV2tfpgNlqLGuM8eF6RBDr70CvXkvttAUBAnbSmf4IhjSQPbE2BHDnbDc2ikbTKR
	pCjW+OGI7bUDU5/DLd7LLVboLTkhry85Py91ujTN3jCQX1UwkdFAqoQJQbPv2P8PNTRJIElalZxws
	3PLLkIxayDGc6oFoh0kvlBA8FOTym53JLSzGWzD2PwR+rAwt5L7b2Wj/N2AJEWjpw1Bl3EPKjvwiL
	arcqD/4cWLAOWuh8OsjIDJSOr4gR7AZx++b74ejxHe44cvBBXaRyFt60wd3XzH7SPkOwwuntbYKv7
	sqKkZ6Mg==;
Received: from mgamail.intel.com ([198.175.65.14])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabKg-0000000Gazj-31YI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796659975; x=1828195975;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+IOz/E524znOywMjg1AcPNmLT6T56POsi0wiRtZDy8w=;
  b=ANE9roMmv2C9eG5B1ch7G7nP8kSI6o7tAGSeBe7knMz7oGUuN018zgKp
   FibuTrrAU2xy/1HcoPK7KUX3diNAYL/VdUB6KFhZTJ7xE9GBivhC8rczB
   5wNOuMlveD6c0hVG3+4Yowtkg0nAh+OkRVBcUiZC3dVnUR8FVNJSOSLGq
   R6OZGUUKOSKhaGpUO8kECPd11PfyS/9OciUrLPUN1mzTgrA+q+CwNT5bo
   9yD0Ir3Mj7VAdzhajQAiYLl9gjrrsYYGHpWWDNT9SGAtcPSXyxsv1zn41
   HRzSEt6bV0oBHyGN/ZaSeWIGHYlheW3imjnnHE16czxeEslrtKzlhF/Qm
   A==;
X-CSE-ConnectionGUID: WXhA09IWTRGGE4Ha7jUvJw==
X-CSE-MsgGUID: dEVVA/nJQUaEOOIYPD7G+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5500567"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5500567"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:12:47 -0800
X-CSE-ConnectionGUID: ARY65d4pSgi7vrv+eKZITg==
X-CSE-MsgGUID: GjpHy0cxQICF2eoPW5nHkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6195399"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:12:44 -0800
Date: Mon, 7 Dec 2026 18:12:40 +0200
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
Message-ID: <axba-GGrfZHvro3O@ashevche-desk.local>
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
 <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
 <axFCcOIS02In2zCR@ashevche-desk.local>
 <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
 <axaZhpxuiXzOyaOj@ashevche-desk.local>
 <DNEJ5T1O7ZQM.2VXSH46YQ8YCQ@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNEJ5T1O7ZQM.2VXSH46YQ8YCQ@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161255_846991_90B0167A 
X-CRM114-Status: GOOD (  38.34  )
X-Spam-Score: -3.1 (---)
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

On Mon, Dec 07, 2026 at 02:21:29PM +0100, Michael Walle wrote:
> On Mon Dec 7, 2026 at 12:33 PM CET, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 11:43:17AM +0100, Michael Walle wrote:
> >> On Thu Dec 3, 2026 at 11:20 AM CET, Andy Shevchenko wrote:
> >> > On Mon, Nov 30, 2026 at 03:37:17PM +0100, Michael Walle wrote:

...

> >> >> >> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_reg)
> >> >> >> +{
> >> >> >> +	struct rtd1625_gpio *data = gpio_regmap_get_drvdata(gpio_reg);
> >> >> >> +
> >> >> >> +	for (unsigned int i = 0; i < RTD1625_MAX_IRQS; i++) {
> >> >> >
> >> >> >> +		if (data->irqs[i])
> >> >> >
> >> >> > Do you need this? It seems to me that irq_to_desc() returns NULL
> >> >> > and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
> >> >> > it's a tricky code.
> >> >> 
> >> >> Maybe, but I couldn't find any code already relying on that. So do
> >> >> we really want to do that here?
> >> >
> >> > Because nobody before really went via the macro jungle to understand
> >> > the behaviour? It took me half an hour to hour to get it, actually.
> >> >
> >> >> Alternatively, we could add num_irqs to struct rtd1625_gpio and just
> >> >> end the for loop at that boundary. But I'm not sure that's worth it.
> >> >> 
> >> >> I don't care too much. I'm fine either way, but I haven't looked too
> >> >> closely if passing 0 as irq is fine.
> >> >
> >> > This depends on the IRQ == 0 valid or invalid. In Linux we consider IRQ == 0
> >> > as NOIRQ.  Do we have some specific code that break this?
> >> 
> >> It boils down to can irq_to_desc(0) return a non-NULL value, correct?
> >
> > Yes. And only weird cases might lead to that.
> >
> >> I think on arm32 with SPARSE_IRQ enabled, there is an irq #0, see
> >> [1].
> >> 
> >> We are using irq==0 as an indicator to say "this slot is unused" if
> >> num_irqs < RTD1625_MAX_IRQS. So if the above is true, we'd actually
> >> call the disconnect with a valid irq_desc.
> >> 
> >> This being an arm64 driver, it's not affected, but it might be a bad
> >> precedent example.
> >> 
> >> If you say drop it, I'll drop in v3 :)
> >
> > data->irqs[X] either *all* 0 or all non-zero as far as I can read in
> > the code.  So the check, if you still wish to have it can be done only once
> > (data->irqs[0] == 0, or memchr_inv() against entire array to be sure) and
> > guarantee that this is the case for the optional IRQs.
> 
> rtd1625_gpio_get_irqs() either set num_irqs to 2 or 3. So only the
> last slot might be 0, too.

Okay, so num_irqs should be kept in the private data structure and for-loop
here to go up to that number. With that being done the inner check (or outer
check) won't be needed at all.

> > But maybe we can leave with this mostly redundant check in a loop, it's not
> > a hot-path after all.
> >
> >> [1] https://elixir.bootlin.com/linux/v7.3.4/source/kernel/irq/irqdesc.c#L552
> >> 
> >> >> >> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
> >> >> >> +	}
> >> >> >> +
> >> >> >> +	for (irq_hw_number_t hwirq = 0; hwirq < data->info->num_gpios; hwirq++)
> >> >> >> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
> >> >> >> +
> >> >> >> +	irq_domain_remove(data->domain);
> >> >> >> +}

-- 
With Best Regards,
Andy Shevchenko



