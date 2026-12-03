Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFEF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9jHKgtW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9lGD8fTsnj+2EVLhb1EgHOs4rq9mNF3IxegfgZCu1cU=; b=o9jHKgtWfJHjfV+/GXbCIcqeNM
	VOpv/Ajk4qfcHrqCHShLrFW+0WqypryZt+tili9+SuYel2X640/RFCUc8TxB/gnRcnwa0Y3/IHGcK
	bYEqsjF2uKdQPM1VrTWYLXib+zEYGKyhn8s0/MOoH031gC/lZ0dT7gHI4YnSLXEM/pYaFflexW5Gs
	mZi50YP/80BmNutJhznHPyuOgCk9sTmz7Gu70GIotR/jOu95lDns+W/fwfmyD7i5uDfjo/KjbI2XI
	DAaZjY7oZzQ66Nyezv0SaleZ4C4GtjsYh4Ik1qTVfaSZC2OdpMPnBgmWOJ1UJqB9RKkAX1fJ9m8lN
	uejUlbOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1DW-0000000DkPJ-2iy9;
	Thu, 03 Dec 2026 07:26:58 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1DT-0000000DkOo-0itc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:26:56 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 3 Dec
 2026 15:26:47 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 3 Dec 2026 15:26:47 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: TAKANO Mitsuhiro <takano32@gmail.com>
CC: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Joel Stanley
	<joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen
	<ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
	<linux-aspeed@lists.ozlabs.org>, <linux-usb@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: validate pointers before dereferencing in ast_udc_ep_enable()
Date: Thu, 3 Dec 2026 15:26:47 +0800
Message-ID: <20261203072647.3026031-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
References: <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_232655_214873_68565950 
X-CRM114-Status: UNSURE (   9.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Takano,

> In ast_udc_ep_enable(), desc and ep are dereferenced in local variable
> initializers (usb_endpoint_maxp(desc), ep->udc, and usb_endpoint_num(desc))
> before checking whether _ep or desc is NULL. In addition, the error path
> calls EP_DBG(ep, ...), which dereferences ep->udc and ep->ep.name when
> AST_EP_DEBUG is enabled.

Thanks for the patch, but I don't think this change is needed.

ast_udc_ep_enable() is only reached through ep->ops->enable(), and the
only caller of that is usb_ep_enable() in udc/core.c. usb_ep_enable()
already dereferences ep (ep->enabled) before the call, and it returns
-EINVAL with a WARN if ep->desc is NULL or its maxpacket is 0, so _ep
and desc can never be NULL by the time ast_udc_ep_enable() runs.

Because of that there is no NULL dereference to fix here, and the
Fixes: tag does not apply.

Thanks,
Joe Wang

