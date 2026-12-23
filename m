Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pSeAR8Xa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePAkd7Ds
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gsP2lZIfUCvCZRftsIYXs4YxwvNmajc1h2LFotjJu24=; b=pSeAR8XaEu4U9761JF+J3jq7GT
	bPgK9YXsyWGfGbUFK42SDj3OSX8OpOZ858ypWSCGbkk71M0Khz5b8EZuNEdRccRoZMIJXFIgJbifL
	YGnx6UO2wnMkU0QHuaXd1CAn4KDXDpz7Xl71EFcCSEhkxkjmslAbYDdlaflCOm44rJE0kab8sf8Cq
	rLl/i//uxZeBqo2b0YROQxZrs+nPhbFq0YsOXd0txSBAMlqqzVr3Ms8reis3aBA5iJ2yDUXgTwInA
	Id2j2yeR4+dWCP6eDAaZC1fWjsBJBMgKhU/5Kyr0RLkGbI4+KSn5/9ZWBKF8R61ARSysKSgJKBJwP
	SnKz+sXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHKa-0000000Clj7-0yGm;
	Wed, 23 Dec 2026 08:04:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHKY-0000000Cliz-1fdq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:04:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4BB06123D;
	Wed, 23 Dec 2026 08:04:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED0C1F000D9;
	Wed, 23 Dec 2026 08:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013053;
	bh=gsP2lZIfUCvCZRftsIYXs4YxwvNmajc1h2LFotjJu24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ePAkd7DsLjh4QZuSo2msNiwprFA/xJOey0OXCp5jjoLXkq87qSjGqKUWOBzwGgT2J
	 OgQ07fyv6tyGRy4sJ6FL6UDw5aJU7AAVvcYtQorOYXzOfO1USgtksoWpzssCH5UURJ
	 PN8OL0Bx5GfBhRbyQE++43kij8geZ1S7MWDKoX8ZBEoCi7dbt/jgMJQWI1k88PvMVk
	 ZVoTiWYTcUTTII0Yq2IBr4Gx3Z+X6ggiW03MvO4yQ8cvQEnSPAiCH3lWpQ6BOfovT1
	 tTYd25qCF7NjNZVjs/avssDQK6DWhkn6t9q+ctmlIVEpU0BHWrWIzAVcof4ibFSxkR
	 fw0H2+NnDg4Xg==
Date: Wed, 23 Dec 2026 09:04:09 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <stefan.eichenberger@toradex.com>, Stefan Eichenberger <eichest@gmail.com>, 
	linux-i2c@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH] i2c: imx: keep the error of a failed read
Message-ID: <ayt8_a0UDoGJroBl@zenone.zhora.eu>
References: <20261116125940.1368194-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116125940.1368194-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mehmet,

On Mon, Nov 16, 2026 at 01:59:40PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> When the count byte of an SMBus block read is larger than
> I2C_SMBUS_BLOCK_MAX, i2c_imx_isr_read_block_data_len() sets -EPROTO and
> fails the read. The read of I2DR that took the count byte has started
> the reception of one more byte, and its interrupt comes in while the
> state is IMX_I2C_STATE_FAILED. i2c_imx_master_isr() has no case for
> that state, so the default case replaces -EPROTO with -EINVAL.
> 
> Ignore interrupts in IMX_I2C_STATE_FAILED so that the first error is
> returned.
> 
> Fixes: 5f5c2d4579ca ("i2c: imx: prevent rescheduling in non dma mode")
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

this issue became visible only after b126097b0327 ("i2c: imx:
preserve error state in block data length handler"), as the error
state is now preserved and the next interrupt ends up in the
default case, hence your patch.

Please let me know if I'm missing something. For now, I've pushed
your patch to i2c/i2c with the new Fixes reference.

Thanks,
Andi

