Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63358606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7Zw4d1v;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d3z81xGU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KU2tvZP0mvb9RoLwmvZSUSRdosQcBb/PzF5Rbru+eHc=; b=R7Zw4d1vRZ6HPqAP5V+johJv9m
	fuotfKUf6e+1x3yesle1/4olRyKMC+uYoxhEzY/QKju9xD79RANJrIPdUVsKY41qa3UvUzLhNvUzS
	eEF7Bo0myBmXG+HmAICNvuxmtFzVx8C/zSF6pTLP+tENLZzwOqBPm/6EwyAy4kjKHKsc+hgJERnZG
	FjRE7EAaa6FMutHxpAiSIND7y6fxLAedOreIogeYN+8hD7JoCni9wJqzzEoZpkYEqxZZeUdSjRFgi
	vbf0Lp9uBvwaAOGNXPrRkSCl+ZJ1bj+fScpqNqH6XuriHiQQb3NrLsvo5UgxKoqWq2ouBbeoY1HoX
	rYDjFoHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Ga-0000000176U-3Hkq;
	Fri, 11 Dec 2026 15:10:36 +0000
Received: from mgamail.intel.com ([192.198.163.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2GX-00000001746-3xjo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:10:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797001834; x=1828537834;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KU2tvZP0mvb9RoLwmvZSUSRdosQcBb/PzF5Rbru+eHc=;
  b=d3z81xGUA8J+zlWVJo8MGaC3jerLZ8MdzcYwqIbW/xV09mCQI8Xl6yYL
   zc9xlkjtClc19DaCe8PfObx+PMvrLtf45ynVRwJnWd2gjf56pPtVxoull
   9ynSmpqP7f7gJ0338XTpV50XRN7TgmVpYCoqWNY4Plvp7K8O7AEYW2ihd
   cdytgWGmQfkb1PQTGQePPJbHPYgeq2R17dTcs3XOUz8E5+tIF9e63bduQ
   swueIzYNUgcExP24oMu0Vyaya1TjQTlDWQo1d//3kq4GobmKSZDXdvmO1
   IMNi6R8NBc8b8Y4gjQnLLWaQ5NEf7joq0WosEcLnpfS6SP/ZWUxbOejcd
   A==;
X-CSE-ConnectionGUID: RL26MQT7SyKwUs7CRkwfPw==
X-CSE-MsgGUID: UM57lqTsTHO8Pe8TqmMjKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5929861"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5929861"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:09:25 -0800
X-CSE-ConnectionGUID: rvfXpjQUSP6npH5+xZuYgQ==
X-CSE-MsgGUID: 56C+1GkYQKqCms/LZSKE+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16091622"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:09:21 -0800
Date: Fri, 11 Dec 2026 17:09:19 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, michal.simek@amd.com,
	linux-serial@vger.kernel.org, kees+treewide@kernel.org,
	soren.brinkmann@xilinx.com, jakub.turek@elsta.tech,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: register clk notifier after port
 setup
Message-ID: <axwSH60KdyuG7ahe@ashevche-desk.local>
References: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071034_046901_C579C94C 
X-CRM114-Status: GOOD (  18.74  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:53:42PM +0800, Yuanfu Xie wrote:
> cdns_uart_probe() publishes the clock rate-change callback before the
> port pointer it uses exists: clk_notifier_register() is called at
> drivers/tty/serial/xilinx_uartps.c:1754, while
> 	cdns_uart_data->port = port;
> only happens at :1784 (master 07aa4b02beee).  The callback resolves the
> driver data with to_cdns_uart(nb) and dereferences the port at once, so
> a rate change on uartclk delivered in that window runs with
> cdns_uart->port == NULL.
> 
> cdns_uart_clk_notifier_cb() reads port->suspended before it handles the
> event; that load faults as a NULL pointer dereference at offset 0x1c4
> (offsetof(struct uart_port, suspended)) and kills the task running the
> notifier chain.
> 
> Observed on a v7.4-rc6 test kernel with KASAN, with the driver bound to a
> stub clock whose rate is changed in that window:
> 
>  BUG: KASAN: null-ptr-deref in cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>  Read of size 1 at addr 00000000000001c4 by task repro/83
>  CPU: 1 UID: 0 PID: 83 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>   notifier_call_chain+0x5d/0x1e0
>   __clk_notify+0xe4/0x140
>   clk_propagate_rate_change+0xf9/0x110
>   clk_set_rate+0x48/0xa0
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000001c4
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The Submitting Patches is clear what to do with backtraces in the commit
message. Please, read it and act accordingly.

> Move the clk_notifier_register() call after uart_add_one_port() has
> succeeded, so the callback cannot run before cdns_uart->port is set.
> The registration only warns and continues on failure, so no later
> failure path needs to unregister; the err_out_clk_notifier label and
> its clk_notifier_unregister() are removed, and the two failure exits
> that previously jumped there now go straight to err_out_clk_disable.

Rewrite the commit message by yourself, drop this AI slop.

...

> +#ifdef CONFIG_COMMON_CLK
> +	cdns_uart_data->clk_rate_change_nb.notifier_call =
> +			cdns_uart_clk_notifier_cb;

Keep it a single, but slightly longer, line.

> +	if (clk_notifier_register(cdns_uart_data->uartclk,
> +				&cdns_uart_data->clk_rate_change_nb))
> +		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
> +#endif

-- 
With Best Regards,
Andy Shevchenko



