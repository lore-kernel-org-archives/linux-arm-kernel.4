Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457E6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 04:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2k06jOuI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=46dlLtL7dGtVGCFycjcY3BZ+QtrUJMa46nKD5e8FBEo=; b=2k06jOuIHJkpGwb7qxEzo0X/fc
	rk2TL8Gf6fx2aHRs2eTkNyNIV1Z1oTLLn+FwtB4fuRaSBC5FxcZ8QdgJGaiKcELELX1a0kpCfxLuv
	/zeKkVz/4OD8Wk+LPP4+ZqNSDwOqWeYK1rHhz0Re1idcVGSYzG3OfqrWADiHQoAeTwIGWeucdsA3A
	cCNuQEUoziyZc2fP6x5voq9CwPvHo4WWnTmey0nPgIVdRsCW5KG3LmWVhBWFZam+6CtjmWL/SJJb0
	B/vhKawv/MJR32QQcmWmr7bCZ7580UM229qrugd8+XwrLgTF/cS6Xiw7KOfl8aeQoxribS4Ppuikm
	qtxe1V+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8uD-0000000Aogs-07ze;
	Wed, 09 Dec 2026 04:03:49 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8u8-0000000Aofy-1b1V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 04:03:47 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 12:03:34 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 12:03:34 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: Liu Chao <liuc63@xiaopeng.com>
CC: <gregkh@linuxfoundation.org>, <neal_liu@aspeedtech.com>, <joel@jms.id.au>,
	<andrew@codeconstruct.com.au>, <ryan_chen@aspeedtech.com>,
	<billy_tsai@aspeedtech.com>, <zhugl3@xiaopeng.com>,
	<linux-aspeed@lists.ozlabs.org>, <linux-usb@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: fix u16 truncation of descriptor lengths
Date: Wed, 9 Dec 2026 12:03:34 +0800
Message-ID: <20261209040334.1677933-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261027024029.1310175-1-liuc63@xiaopeng.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_200345_564467_713FD340 
X-CRM114-Status: UNSURE (   7.01  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 27, 2026, Liu Chao wrote:
> -				    u16 tx_len, struct ast_udc_request *req)
> +				    u32 tx_len, struct ast_udc_request *req)

The u16 truncation issue looks valid, and widening both tx_len and
total_len to u32 makes sense.

However, as pointed out by the Sashiko review, this change exposes an
existing DMA descriptor ring wrap-around issue.

I would suggest limiting the maximum DMA stage size as follows:

    descs_max_size = ep->chunk_max * (AST_UDC_DESCS_COUNT - 1);

Could you include this fix in v2?

Also note that according to the AST2600 datasheet, the maximum transfer
length per DMA descriptor is 4096 bytes, rather than 7680 bytes.

This has already been fixed in our ASPEED SDK:

https://github.com/AspeedTech-BMC/linux/commit/09b74a8c153ce122213dd8a121a5f25fa1ec1402

This should be addressed separately.

Could you clarify whether this issue was observed on real AST2600
hardware or identified through static analysis? If tested on real
hardware, please share the test scenario and results.

Thanks,
Joe

