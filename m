Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CF0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZCzQKa4;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=GyevTIGJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ls1Ed54k6fxaW5NxNONe3LRVb776ndCLnr4hR8H2RsI=; b=GZCzQKa44djJSd4Vt4JqKb2XVm
	zTLm5Rc3U2l74Ma+zFA9zwtFsuWyyWZYW+6MCEOrXKOXG7ztwjZzqhzpOAUo32ESUkdlnUk9loaZz
	wl92Fd2f8Y9pRIUI5dYoAG987TzGFadRkpDxap1w8hfyBM3PPM6iRtQN8qXJ/xO7HnEwW6idAJTqj
	SfKvhzhC357O/bkVEY+QiteQGoS9PwybgEZnp4vADId2asM7gWcEPVVfpodI/OtcwzrK6dFPFAVp5
	GHUKSgjASpZ7+K/ZGDwrX7y7S/6NqtZ5j7mxXxvS3ttvb4bMMsxio+tcAYP3WpP7qeVIVVQVrjJeJ
	Vex6LWNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbblL-0000000Ed1F-15bY;
	Thu, 10 Dec 2026 10:52:35 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbblH-0000000Ed09-2su2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:52:34 +0000
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 19162204BA;
	Thu, 10 Dec 2026 11:52:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796899945;
	bh=ls1Ed54k6fxaW5NxNONe3LRVb776ndCLnr4hR8H2RsI=; h=From:To:Subject;
	b=GyevTIGJUNz6qEqBV8f/3T9ELnLPhrmNMrfVp25k51/BuR7JdeFKHbNpDBZ2eDhbp
	 Vm/z5uUzBGipg4mVwpAgo9gXQ+iRMs/Zy2jut3KP2hEBb4pF136+qQVKZGsvU8NcOn
	 035YK/jJzWWsTY42bB3AM3D5eLelkSuW5aEa/9HHrPb+VoURbL0oylXSNuSpD8tJ2i
	 ER0KEyDGLnfWCwC+x1SSBd0+2E6nzOC3rYIgLFvRtxCppg484H7nhUngPr/Zp9hlQ6
	 8sNYZTfzOEr9DzLL/JZfftv7pT6LYxCc9Y+N30/RgD8yc6whFROAsHoVMF/ywcEv7x
	 q+cTb6iiK2Tgg==
Date: Thu, 10 Dec 2026 11:52:21 +0100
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
Message-ID: <20261210105221.GA52368@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb>
 <20261209124154.GB73904@francesco-nb>
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_025232_632458_AAD90322 
X-CRM114-Status: GOOD (  12.75  )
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

On Thu, Dec 10, 2026 at 09:11:31AM +0000, Bough Chen wrote:
> > On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > I disagree with you.
> >
> > To add some context, this exact warning on this exact driver was already fixed
> > twice, both times with Fixes and Cc stable:
> >
> >   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* only
> > on 8bit bus")
> >   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
> >
> > Some previous comments on the topic from Ulf [2]
> 
> How about change the dev_warn() to dev_info() in mmc_validate_host_caps()?
> This will also benefit other drivers using mmc_validate_host_caps().

This is an option. Ulf is in copy and can comment. I already linked the
old discussion on this exact same topic [1]

Francesco

[1] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j2nWOcaQWzw@mail.gmail.com/

