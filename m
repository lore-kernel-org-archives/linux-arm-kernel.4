Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB79606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AkeCa8+o;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bpbsIKlO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AAC8OC2wSmvm4F/abuXYZEzF3n9CxoCvZkWpL4wd+M0=; b=AkeCa8+oqbKXiSjNFacXm72m8B
	brwLt9/O7i9viCJhUPMzN5IUGMnqTpDtdfJ/FypM91JZp+RjsaZHKyMEd7AFsMRe62nbokeEsCCE5
	1Z18oKCQMT7RtmEj4hfTT1vbsa8YNXPt/5LhIcWtBI3EQd0EUTfnm1/s64ey9MUUfrGtMZCVig36H
	e86tMV438UK6VMTaZubjwIQHUs1dWkcP4stBfJWudLYIIBqZ9yKv6m94KfKKDC4ESreDTSbPasdpK
	SKnwLtbhDsDQTlYqFEmE4OuDv/uIzmw2eywwsorEIT31VScVdzW4l5cKhfv65jwAi+auG6jZAuAi3
	j84iUCuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGzi-0000000C1gX-1Wto;
	Wed, 09 Dec 2026 12:42:02 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGze-0000000C1fn-0CPV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:41:59 +0000
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 6CCC421548;
	Wed,  9 Dec 2026 13:41:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796820115;
	bh=AAC8OC2wSmvm4F/abuXYZEzF3n9CxoCvZkWpL4wd+M0=; h=From:To:Subject;
	b=bpbsIKlOhVwfE2WrKC04CPGAhDCq6W0+Zaf5UDTmxi+Gyt2JoGsaLdcx7983gLAYZ
	 GKgDgIIfr/1jWiuEmtFXjJQAhzLTf2J11AxCctmlxWjaafVVLCZFvlZ6vAajaZoVrA
	 0qzy44uzzVPRkOIIvXBM1tdFmKjzB4Gz7J2hy76r6oOOCRETb8aQFSweQn1/ZKCI/L
	 LZdj8FUETqP9iCh4K9QNWSFbezBLamPugZ4oMKwNsWw1vlC4mUpw9nbGOiu1yrUpV9
	 1BVAwwqVk+unLnQKcyA36o4Urtt9uazBHCW9BcM9m0L14XgSwwF2atUdoOdqvaGuEz
	 7OH1LZsFnmgJw==
Date: Wed, 9 Dec 2026 13:41:54 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Bough Chen <haibo.chen@nxp.com>,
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
Message-ID: <20261209124154.GB73904@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209122313.GA73904@francesco-nb>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_044158_250237_3DF90D4F 
X-CRM114-Status: GOOD (  17.22  )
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

On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > -----Original Message-----
> > > From: Francesco Dolcini <francesco@dolcini.it>
> > > Sent: Tuesday, December 8, 2026 10:22 PM
> > > To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> > > <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> > > <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> > > Kernel Team <kernel@pengutronix.de>; Fabio Estevam <festevam@gmail.com>
> > > Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> > > imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> > > kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> > > <ziniu.wang_1@nxp.com>
> > > Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> > > width validation"
> > > 
> > > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> > > 
> > > This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
> > > 
> > > The removed check was not a duplicate of mmc_validate_host_caps(). The driver
> > > sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
> > > every usdhc instance, and the check silently dropped them when the board has
> > > no 8-bit bus. Without it, every 4-bit host that does not set no-mmc, SD card
> > > slots included, now logs:
> > > 
> > >   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
> > > 
> > 
> > This is just a warning message printed during host probe, so I don't
> > think a revert or a Fixes tag is necessary.
> 
> I disagree with you. 

To add some context, this exact warning on this exact driver was already
fixed twice, both times with Fixes and Cc stable:

  1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* only on 8bit bus")
  81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")

Some previous comments on the topic from Ulf [2]

  "No, when drivers are working properly they are quiet, this needs to be
  dev_dbg()."

From Greg [1]


[1] https://lore.kernel.org/r/2024012405-stung-freckles-e196@gregkh
[2] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j2nWOcaQWzw@mail.gmail.com/


