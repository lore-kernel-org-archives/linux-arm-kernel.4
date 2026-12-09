Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476C1606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zOh+ES6z;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rp+qVpD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EFcMvGMwuRKFW9pZpGyRtkclA+5hU6H4Le7S55xKq+Y=; b=zOh+ES6zarSby1DXlOnMI89FXo
	3rPS1ZxvNDUDc05f+GFkBDvXgtUGoCP3edtQLidtTrvmLwFOX4VZYgTIYYhOMwnbMx5FJ3IaIGMln
	EaRyIk5+THMOau7zWWVm1SEpWmQ//UM2KzK8+ubQ3LyEjurlWzAClhVPqSNzkTfRxo/l0wKkjjwY8
	M8O/APvJqjg9A8LgWOr2WN4D3ivPb2WkacvSNtR72r3XvJaQzdWNC+69UW7LzxB9FNK6nI1fZ//FV
	qEz5CyVzxhgzKYFGPbBZyptbiF0QPMWw8aoUZWHFSCDvz5sU4bXM8jjzmAzxf9qZE0NZ4mpyGUBwz
	Qq9u60+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGhi-0000000BzeM-2NtO;
	Wed, 09 Dec 2026 12:23:26 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGhe-0000000BzcD-2xBf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:23:25 +0000
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 3F68821548;
	Wed,  9 Dec 2026 13:23:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796818997;
	bh=EFcMvGMwuRKFW9pZpGyRtkclA+5hU6H4Le7S55xKq+Y=; h=From:To:Subject;
	b=rp+qVpD0TYvfizZ/POnoUtBcVl8lVCN3BhCKK2CmeDLC6hFCrl/cOJrPiLfzVUMBG
	 tMbNUbTAIQd2ppzOXNe1bIzhBM1YSfIg2tbOCqESGo5JjkbRPOPvt570lvjRuBnXhb
	 bg+oRmdhlVNIFsW0en+mgVDP2QYuwSM4WRZDEfGWbbzeGDpBLbE/7ur93MZsZ2Ls/A
	 B/n8k7BpVUtPQJUXvkRg1Z0qHc79wwEKSEOXrj+LnVbm9ilgt4O4nKLzqhN/RedSQd
	 ShptMcA2LysuK8Lu01HV0hIu44+ZE39NxXnpjoAqIZV4aen6LlLCV12ROT9a8f8uFz
	 60VEH4RnPoGHw==
Date: Wed, 9 Dec 2026 13:23:13 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Bough Chen <haibo.chen@nxp.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Message-ID: <20261209122313.GA73904@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_042323_775039_83072B53 
X-CRM114-Status: GOOD (  14.24  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > -----Original Message-----
> > From: Francesco Dolcini <francesco@dolcini.it>
> > Sent: Tuesday, December 8, 2026 10:22 PM
> > To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> > <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> > <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> > Kernel Team <kernel@pengutronix.de>; Fabio Estevam <festevam@gmail.com>
> > Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> > imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> > kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> > <ziniu.wang_1@nxp.com>
> > Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> > width validation"
> > 
> > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> > 
> > This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
> > 
> > The removed check was not a duplicate of mmc_validate_host_caps(). The driver
> > sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
> > every usdhc instance, and the check silently dropped them when the board has
> > no 8-bit bus. Without it, every 4-bit host that does not set no-mmc, SD card
> > slots included, now logs:
> > 
> >   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
> > 
> 
> This is just a warning message printed during host probe, so I don't
> think a revert or a Fixes tag is necessary.

I disagree with you. 

Giving warning to users for something that is working perfectly fine is
not ok. Every users (and it's a lot for NXP i.MX SoC!) of such interface
will get such a warning and waste time to figure out that can be
ignored.

The alternative approach, instead of the revert, would be to lower the
severity of that printk, from warn to info or debug.

Francesco


