Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713FC606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Rq6qoiL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CFUAj8+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+I/ng0tNl/TTmT5ze9M/zvqalIHoRkTuqB7ukFvD7ak=; b=4Rq6qoiLS1pJJ6KNtqqQfr9QTl
	8NF6yBMN0vyZuHsGblOMQaMvvNRvLzejsyb0pVQlMWj5N142ft57PHvDr3/84Y9yA1eYYXbSgB3v8
	WqY0vv5Dtg0KYGFyv26/u296OvSpaD/SD+38eoNvOU9Fep6SPuIhL6UOYVLJHMHfuHf1Ucm1wbCfh
	XJoS9izw7MZavMVNNifE24D+JK9a2VMc3+pB1Ivkw+aQFs+OdJ8d+JScSy9lsKVtMQ3F+4xUqLkm6
	ugjMzvdXVn4a50WiZGCb0Dr3/wfAiy3tR6CwIsvuDbk8GuQAwrLyaKlU827k0B/BHliSREWSQior3
	VhNpmlsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjRW-00000004xLN-0WB8;
	Sun, 13 Dec 2026 13:16:46 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjRT-00000004xL0-0xEV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:16:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797167804; x=1828703804;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+I/ng0tNl/TTmT5ze9M/zvqalIHoRkTuqB7ukFvD7ak=;
  b=CFUAj8+xMu8aa9XJf4Vp9UWOiUze3hGWHQapzXs8pCzd3qvpjZZMzMG5
   Oyp/pGUUTBboK6TRkGVKC5V9jbp5ZM2jmRnZzcK1Wi2J6GLl7Sws0sE9L
   WadUqcIcZ82FlXTfiQE5anBEXmbOf/5UTWHGJxiOv5SWU8WCEhSimLwKv
   QEqf/shjoofwCxbCWcYUff1XTK03ddnvafdwS3ju+m+R1D+9Vd7W4L+WC
   Wz1EJcXfd09YqFPajzmLAHYdxIyrsaWhkUHeES2mw9e7LsEoo26wJ7mk6
   92eFbaOoECJBgGgUbGZH+RNm7FpgVXe8C0RYVT7K9cyttLTo2B3OIGWC5
   A==;
X-CSE-ConnectionGUID: BaKSEMKUTCme/ThJOMr9Xg==
X-CSE-MsgGUID: 2FVMBdrRRceb2iTFFOC/fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6117354"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6117354"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:16:43 -0800
X-CSE-ConnectionGUID: naF5zZRyQoGdzs3bZCWIig==
X-CSE-MsgGUID: YpzwwbaqQ++/lFONc44yiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16182546"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:16:39 -0800
Date: Sun, 13 Dec 2026 15:16:37 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, michal.simek@amd.com,
	linux-serial@vger.kernel.org, kees+treewide@kernel.org,
	soren.brinkmann@xilinx.com, jakub.turek@elsta.tech,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] serial: xilinx_uartps: register clk notifier after
 port setup
Message-ID: <ax6atQ9dN2QESZ4h@ashevche-desk.local>
References: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-b118-v2-v2-1-d9883f7f5d4b@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_051643_279488_9CDFB2EA 
X-CRM114-Status: GOOD (  11.90  )
X-Spam-Score: -5.5 (-----)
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

On Sun, Dec 13, 2026 at 04:21:17PM +0800, Yuanfu Xie wrote:
> clk_notifier_register() can run the rate-change callback before
> cdns_uart->port is assigned, so a clock change in that window
> dereferences NULL in cdns_uart_clk_notifier_cb().  Register the notifier
> after the port is set up.

...

> +#ifdef CONFIG_COMMON_CLK
> +	cdns_uart_data->clk_rate_change_nb.notifier_call =
> +			cdns_uart_clk_notifier_cb;
> +	if (clk_notifier_register(cdns_uart_data->uartclk,
> +				  &cdns_uart_data->clk_rate_change_nb))
> +		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
> +#endif

Now this is done after uart_add_one_port(). It means that the user which
changes the baud rate during this window may not get the correct baud rate
settings. Please, test on HW this change before continuing.

-- 
With Best Regards,
Andy Shevchenko



