Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF06E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VKWYz9B0;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UP77uiNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=; b=VKWYz9B0KGSlsY4kkeijF9nuZO
	3awpz/E2Vzdqx6bVzSjK0NCN0ADJJOA7ySQ9cMw18RmgWc0nx3ooJscnmTUff9RFu0MKpLQ9TdMdz
	exRoG+lOt3pAj0XUVv9tkLAjt+EHwlF0mVud4EEKYsZlN5oBhzHNtf2ziyTqSZkxPqbGD5M+6mxT8
	iQD1v/XbSwfzS9eZ63wDwd4imVA48i485ulS8dfnTMvdCj5EPPccqy6wtkfhgu1+7NGZIQ6DPdgq/
	uhU6hXshece7+3QGxdhDkRJuKfniN02oE0eOZe4fcdYBWCGjwwraQlOA4N97d3did/RoeLjI6SsAb
	ypqLCtLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsB6-0000000Crur-07zp;
	Wed, 02 Dec 2026 21:47:52 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsB1-0000000Crt1-2vaC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:47:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D328EC01339
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 21:47:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8FC3B6075F;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E90C011EA1C0D;
	Wed, 02 Dec 2026 22:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248060; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=;
	b=UP77uiNu/fd0LBQ5c/PsbuZ5KeoorptFcmweZ6pU+W6FITfkKiiDfAfql3pwEooqpygUEv
	DHoi6BI9YNS0txrxpFlCMS6sjruRnYGkYoQeNcBOuFzEWevAhr7fltqxR5a8P/GyCFbkXV
	2puLcpMFeyX+bcVbUlyTqarxac7a8rIpUU64xXhEPkp6BEvi9+GGuUOSkQaRHYrfeEbDcj
	YHVyZnQlq0TpabmLUAb5AvCwfEFA4koU+ioG0TxPTdIBCNq8syROi4ccBimNKJcrXWAvL2
	FM59l78DF1VKwcOlgb7k0fRSl4wHXDGkDXHZcQRak4wUnGaudfuCbkSvc0M4bw==
Date: Wed, 2 Dec 2026 22:47:36 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Defa Li <defa.li@mediatek.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, wsd_upstream@mediatek.com,
	mingchang.jia@mediatek.com, yuhan.wei@mediatek.com,
	hao.lin@mediatek.com
Subject: Re: [PATCH] i3c: master: Disable slave events before RSTDAA
Message-ID: <179624804545.682275.2979161056608462752.b4-ty@b4>
References: <20261106062236.564607-1-defa.li@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106062236.564607-1-defa.li@mediatek.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134747_881395_0870E8F6 
X-CRM114-Status: UNSURE (   8.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 06 Nov 2026 14:22:10 +0800, Defa Li wrote:
> Bus initialization sends RSTDAA before disabling slave events. A hot-join
> or other slave event may occur after RSTDAA and interfere with the
> following DISEC command or the remaining initialization.
> 
> Send broadcast DISEC before RSTDAA to disable SIR, master request, and
> hot-join events before resetting dynamic addresses. This prevents slave
> events from disrupting bus initialization.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Disable slave events before RSTDAA
      https://git.kernel.org/i3c/c/32fb252ec333

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

