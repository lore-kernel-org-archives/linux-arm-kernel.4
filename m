Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA36A606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yil+LaDQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bb7hPqSi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CNLKKefv7IDnWLAauOuJD6T1Eye5OJFty+HRpRTr9Uc=; b=Yil+LaDQvktqUEXhMWd21cDaMU
	V1iWOZlhJjgvoZtdZaUhjEYDzp+jJBQ+O5F/VWOwkN1VZeoO6Z6KAATQbMa1SEdy4Ga1NL7kjA7Kp
	OLVBdyAbDBf0yG84EyKTehdmq/5g5QBSo+Rd+jv6n1QQOx15pQu0MxQpXszeZhp/qTLm+iQZpRCNX
	sArk44fQrjARzHiuJefLaUhexxYJmCiw/KoHiF5cyiqKjkA/yGPq901Db8B+RNt3PhYvCzietwbMf
	fkVAbE851Vd9GeGU0d13wgbGwnFqgkOBHl6BG+uxjCIR5FmSAHzoph8nnbuW1UaVD16ZNrDbrjTAa
	dcvO/IAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4DK-00000007M5E-20KQ;
	Mon, 14 Dec 2026 11:27:30 +0000
Received: from mgamail.intel.com ([192.198.163.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4DD-00000007M01-2vkY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247644; x=1828783644;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9Q+kGG2PL9WhtGkZ0MMCYmcRHIgYBCI2zFgAaRwh60A=;
  b=Bb7hPqSiZLuKW3T6S6Ge0zdGIKQdb+4mEmOQkVZXcqDH+a0f1L7cJeWE
   RNLOlPTYb4OyhQyocddiTps6Zey+cyp18kanv5+DtsPNg81HRjfSuVGnz
   UO0OJojvReotpbsJLLNSyNoh3FMg6FiC7ceFIb9DZeqTHcfPUz2Mg5JIW
   opairR4ez/rajYf1EavfX6XW2DkQt4CaOFI/qUYk+6Nh7T2g66dXsvqm5
   zuGht8QFXFqAnM763BAfHEzuTqbGgyf6baF9MvjFgZioTqeIUNPyrs6yG
   eyvSqf39MlNHL7q1H01lI4GD7sHR0P4GpPvIumBTA4FjL0sdHT4451H4M
   g==;
X-CSE-ConnectionGUID: KaokBH45QLaxNjc+2Qiq3A==
X-CSE-MsgGUID: atR8OSStRcSJluljwd2tDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="578395"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="578395"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:27:24 -0800
X-CSE-ConnectionGUID: /lu2ZsUEQJWn3Oe+i3X8rA==
X-CSE-MsgGUID: 7m/qIp2vRDe4QVpIXYeoDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17216199"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:27:19 -0800
Date: Mon, 14 Dec 2026 13:27:17 +0200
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
Subject: Re: [PATCH v4 05/14] gpio: axiado-sgpio: create the IRQ domain from
 the gpio-regmap callback
Message-ID: <ax_SlR1pW8Y2Yzvh@ashevche-desk.local>
References: <20261214093925.367529-1-mwalle@kernel.org>
 <20261214093925.367529-6-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214093925.367529-6-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032723_781295_99AFC78D 
X-CRM114-Status: GOOD (  12.98  )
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

On Mon, Dec 14, 2026 at 10:39:13AM +0100, Michael Walle wrote:
> Use the new .create_irq_domain() to actually create the domain. This
> way, there is no window where a NULL pointer could be dereferenced in
> the irq callbacks.
> 
> Switch the irq host_data to the gpio_regmap pointer because it will
> already be needed in the irq domain callbacks. Otherwise, the
> .create_irq_domain() callback would have to set the sgpio->gpio pointer
> which looks odd.
> 
> Don't use device managed resources anymore. Instead use the new
> .remove_irq_domain() callback. The driver didn't dispose any of the IRQ
> mappings before, although irq_domain_remove() mandates that. Thus add
> that to this callback, too.

Same comment here, but again, not required to address it here.

-- 
With Best Regards,
Andy Shevchenko



