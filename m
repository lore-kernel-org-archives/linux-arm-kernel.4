Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0072A606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n2zfRQKC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flV+D8B3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=quvNLrH6dZsSI8vtttufMpH/30rwl2eAZ4jzK1xGcVA=; b=n2zfRQKClZKc9HpCnEv/IoSgCA
	qL+qAetKKPosToWjt66MvDtU9CRczft7dxUkH8Z9EybfMVosWf99F08KyngRigic25et6FdXxsesj
	2WjfgcLWcjqadnk2Ho2zHlYCux5yp2ksWhFVZiV7hjnpkNSRquumcq3VObOl7QdXLAXkjmLMmZRwp
	LImmcc9qnq+oyeQ1WG+d62y9iCce+u+3Rl2CZgGN0+1FQxcBE4EeNr4tA2Piroka5HlU4lD5Tj3Bx
	zE4AJ7PSILbD7iX7SxMY5EhQ4Uzuh4HuoIgCFXNI9ObF51q/cAdoflst7/kHh0bDGziRJKzzuMAkH
	QGjOhKJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4CC-00000007LOp-1nYg;
	Mon, 14 Dec 2026 11:26:20 +0000
Received: from mgamail.intel.com ([192.198.163.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4CA-00000007LOM-0C8V
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:26:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247578; x=1828783578;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TljRg1iK5fmKotJrtAFwwV3uaVV5/GPlnION/FloZ1g=;
  b=flV+D8B3oi9p/1fH91aMUkUui24XzkR8LxYKXAahLUumlWeO0cvjWBkB
   OyUBbcs+mPeJNBiOTYACwDRedzyZgCOXpIqkCd7nzXDLK28pZOh5ntqYL
   iZUh4acFHodzBvM8tAgfc1sKR2cPgoGXAijbSRxholavIrdpUqN1Q56Tr
   r/OT9zhC9mo/5MsaeiEm0er5XhmbRzKalWhsPWepdP78f9nrIOuFlmH2A
   W93BLbVQvXCHQzlc6kJU4hR8wZYnikKMB0dpWzzcAuG3AM6j28xSfo1mz
   W5dIX4FyUG0lejr3aM4+pwu8nOo6/LSRgIxMzTkpPFCRiP9i4Gp2rUOKf
   Q==;
X-CSE-ConnectionGUID: knSf2ociStGUsTt3Gr7NVg==
X-CSE-MsgGUID: /5zYc34wTLSJcN1nVhGZAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="127772"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="127772"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:26:17 -0800
X-CSE-ConnectionGUID: vDUdbMTkQmiaVs71oQ/epQ==
X-CSE-MsgGUID: 1TZzpwP9Sj2V7fYKddMpgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16809852"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:26:14 -0800
Date: Mon, 14 Dec 2026 13:26:11 +0200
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
Subject: Re: [PATCH v4 04/14] gpio: rtd1625: create the IRQ domain from the
 gpio-regmap callback
Message-ID: <ax_SU5SW87rs8euP@ashevche-desk.local>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-5-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214093925.367529-5-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032618_093154_5EF2BB01 
X-CRM114-Status: GOOD (  17.11  )
X-Spam-Score: -3.5 (---)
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

On Mon, Dec 14, 2026 at 10:39:12AM +0100, Michael Walle wrote:
> Use the new .create_irq_domain() to actually create the domain. This
> way, there is no window where a NULL pointer could be dereferenced.
> 
> Switch the irq host_data to the gpio_regmap pointer because it will
> already be needed in the irq domain callbacks. Otherwise the
> .create_irq_domain() callback would have to set the data->gpio_reg
> pointer which looks odd.
> 
> Split the interrupt handling into two steps: first fill in the
> interrupts and in the callback attach the handler.
> 
> Don't use device managed resources anymore. Instead use the new
> .remove_irq_domain() callback. The driver didn't dispose any of the IRQ
> mappings before, although irq_domain_remove() mandates that. Thus add
> that to this callback, too.

...

>  static int rtd1625_gpio_irq_request_resources(struct irq_data *d)
>  {
> -	struct rtd1625_gpio *data = irq_data_get_irq_chip_data(d);
> +	struct gpio_regmap *gpio_reg = irq_data_get_irq_chip_data(d);
>  
> -	return gpio_regmap_reqres_irq(data->gpio_reg, d->hwirq);
> +	return gpio_regmap_reqres_irq(gpio_reg, d->hwirq);

For the sake of consistency and following documentation examples this should also use

	irq_hw_number_t hwirq = irqd_to_hwirq(d);

But I'm fine to defer this to the followup change as your patch is not
a culprit here.

>  }

Ditto for some other calls.

-- 
With Best Regards,
Andy Shevchenko



