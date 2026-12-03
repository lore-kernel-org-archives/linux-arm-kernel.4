Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAAB7606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZrFM0oL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmzOc5cZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0LCmtYhy9OrhuzbJK0eXUwQjR/XvddeF70VhYS3F0oA=; b=qZrFM0oLCoRYZx
	vLXOqs2cxWW6rtFAg6CoSzGfvY9jfhWRVOlly9J8f0ROMIgwsE35YMzu0AuB9SCLmOe+/mT+SAudB
	4CoCWNWibeA5Ubo/OThDwQciWPqkzkvox8Z7Tjtr+dDhCYckbjFimPZRMfIb/YIxGkTFOYjIOoBGf
	we9tdUWPWYCNHHKs5jo6+kzJutE/v7AViEWAoEq0+0q6xJdZorV08hyut12eqWfJtrN9zMF3wbqbz
	lJlJb9kprmxs1CitA3jiARcAlJ4vuLmFIPSs6K9qNsbnchwr+XScBQqHkZP/LljRPcQjhNCVOq7We
	dGT0BlUDXNPRrYBVPOyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ72H-0000000Elrr-2Nbv;
	Thu, 03 Dec 2026 13:39:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ72C-0000000ElpF-16tQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:39:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB253446F2;
	Thu,  3 Dec 2026 13:39:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFD21F000C1;
	Thu,  3 Dec 2026 13:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305179;
	bh=0LCmtYhy9OrhuzbJK0eXUwQjR/XvddeF70VhYS3F0oA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OmzOc5cZZhIGJBRG9FnPDN4bbkp4KJ6fcXmXRFPg9iTfUZu4DHgZ86DW3dbeX0ZLF
	 BfYk4xf22xhaZVDiDvwtfwSAkIU02RUqU1kakZJbiawZKIKt/tHXwaUFwzimHTz1Y1
	 F+sV3/Y/5dG/krv7tbTQEZ+huK5k0lZZSyTDneh4T3wH6dL1ORKddyBWD5RGGvl8//
	 dX6dCVDo7aCmm6SizGZ3Mv9WmXWuVps5GaOBAVwRmRWaR634IefumxdbmE3cN7Zmvc
	 9+3zUvZ+pDr5LTWOXcVfCwFGsEcZnC5ksemZWGMFM7VIexsSR3BafmhKRY81dKpD/K
	 0vykf4yK6h3sA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Pengpeng Hou <hppiscas@163.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203034156.61689-1-hppiscas@163.com>
References: <20261203034156.61689-1-hppiscas@163.com>
Subject: Re: [PATCH v2] clk: sunxi-ng: a523: export the main CCU OF module
 alias
Message-Id: <179630517746.293011.12137486390591910852.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 11:41:56 +0800, Pengpeng Hou wrote:
> The main A523 CCU driver can be built as a module. Its OF match table
> works once the module is loaded but is not exported for module
> autoloading. Export it to provide the matching OF alias.
> 
> 

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: a523: export the main CCU OF module alias
      https://git.kernel.org/sunxi/linux/c/b5bf2acdefc5

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


