Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0285D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VbKxRYpX;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ucyfvGv1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0fHI3O/taLLU8cAcc2C52szSuOz6SQhzxYmxcc5/Dlo=; b=VbKxRYpX6rJSgEsjtgpgexdBYd
	GeROTNjspXVnH28Q+tPPYPWR1uWjcMkBweA/xXAiwYR8gchdPrr9x9RogZH3shu49DveHWaCtEBXH
	lUIH7icSfl3C4qi6I3IesRR1Qj1ocO/tvv1xv/W+OXtyojXPOAy/A7zIo+zkjpF3dqfe+IpeYVPD9
	RqfHyviojx8eeLXrw4bsIa2S2DatwZmtG8moP/dqTEW2iOYiHI0d9FpcdW2nbAqmNFb3Tl/p/VSRY
	SzkElfYD3613qGayR1WFqtbvAB+0zBisDBgVM7CyyWCzRfUTQK+vJ+hxRAYX4RVWUcS+P3p/lgWGg
	6nxCRzHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCSZ-00000008p8W-3Amv;
	Mon, 14 Dec 2026 20:15:47 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCSW-00000008p7l-1ehe;
	Mon, 14 Dec 2026 20:15:46 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2F4F4C0A2BE;
	Mon, 14 Dec 2026 20:15:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8074B60223;
	Mon, 14 Dec 2026 20:15:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3C5B3103C1A31;
	Mon, 14 Dec 2026 21:15:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797279334; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0fHI3O/taLLU8cAcc2C52szSuOz6SQhzxYmxcc5/Dlo=;
	b=ucyfvGv1bUDSYz14ToYiunGXlXdBWdRQcjXVdqV7d5Qmu4LHk/EI15/iB9Ht8UILeWpCaF
	EDUhw+JKIwtmC23htWYklDL8Z1ZZ3XUk1ZQ+J2aphSp66aJmHlraNkCMUSqdv2fyawEs25
	r1Qjfb6QfZ5VHu8qnof3BBgn1pV9ht/fjndoHLgTXKDc4GZI3nZzYKpiF6CPn5wjDDTppY
	AGhTZvPJitraWtu7w6tc3lD2lTu4bZeMwJmxb/CRkE6b3Y3fZvEBOQSFpW1TDhEwIxG6HZ
	GRE5/AsRpe2xqaRLYTJpWMW6tItD6iCb/RKczq536aa1I5gBGddlpUn+P6qw+Q==
Date: Mon, 14 Dec 2026 21:15:27 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	"tbevis@amazon.com" <tbevis@amazon.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggdjMgMDEv?= =?utf-8?B?MTBd?=
 dt-bindings: i3c: Document generic bus timing properties
Message-ID: <202612142015278a7a867e@mail.local>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
 <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
 <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
 <ayBL30oxLQaQpgiw@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayBL30oxLQaQpgiw@lizhi-Precision-Tower-5810>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_121544_608037_67F19B84 
X-CRM114-Status: GOOD (  18.23  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 15:04:47-0500, Frank Li wrote:
> On Mon, Dec 14, 2026 at 08:48:38AM +0100, Shulzhenko, Oleksandr wrote:
> > On 12/11/2026 8:34 PM, Frank Li wrote:
> > > On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
> > > > On 12/11/2026, Shulzhenko, Oleksandr wrote:
> > > > > Hi, would you mind submitting this binding separately?
> > > >
> > > > Sure. I'll post it on its own, with Frank's Reviewed-by and the
> > > > description style fix he asked for, and Cc you. The AST2700 series will
> > > > then depend on it.
> > >
> > > Needn't post it single one if not other person depend on that.
> > >
> > > Frank
> > >
> >
> > Hi Frank,
> >
> > I would like to submit the patchset for implementing the same properties in
> > the DW master driver. Since this particular binding was reviewed, and HCI
> > submission may take more time I asked Billy to submit the binding
> > separately.
> >
> > Would you prefer that the binding remain part of the original HCI patchset,
> > or is submitting it separately appropriate in this case?
> 
> I think alex can handle it this time. Next time, combined in HCI patch set.
> Alex can take partial if need.

Either are fine, but it is still missing an ack of the DT maintainers.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

