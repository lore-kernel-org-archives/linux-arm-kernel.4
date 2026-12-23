Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C505E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iYsL6Hzf;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wYQFASNB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tfjzPKizjAx1zj4SsOkMy2x88ml4jzdFbYbuwGUCFNI=; b=iYsL6HzfrFCxYVMM/TlxPbWiC1
	xph+coBkh5mbKZASxA5iEKlw0CWCajA8R4pLJ1lyljDqdnt/qJt4D3M5zbmE/zzHRR5Gg5chb4b2T
	DlOQKaFgYC0U6gWrmbq5sc0doKr4wctBH2eaMHSOXWOFP2dRKmGLS+zmknpb/opn9CfrFJQItsp6w
	d4AFoz+j3wps5YjLVVPirWx25V64cbPzsYaRkGEN9pCvnM94fXO7Kab0MjOeJFts7/kASLOnSLlhE
	j89A05J7wC+kLYOevt2h1BqDWnlOTG8MppiHooZ2LDqnl6vU2QovqiQ3UKogLMqZbqqps7mvgswl+
	hHzpEMBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgO7v-0000000Di0K-0ZPt;
	Wed, 23 Dec 2026 15:19:39 +0000
Received: from out-17.mta1.migadu.com ([2001:41d0:203:375::11] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgO7t-0000000Dhzj-0EBj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:19:38 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=sFFiAz9MGussUPmwk6iDOFazc5Pkplryyw2J6GlLTl8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798039175; v=1; x=1798643975;
 b=wYQFASNBUIp7VmoJ4Vk/Vs2PG5Z6hLfLYBMnVlWHiB75SzRX0E3CVtCgKJ01tCTwGhTREr+s
 gEtOXPdr5/Fsi1mlF5k0V0mvmzZJZIbh2eIV4UNyrHkjekiSKmtSFVzcJA0gOLSPGjeCiAxiAhu
 r0RiEOtLQuVNCFCrXhdZ8KoU=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b9a136418cbd8ff1;
	Wed, 23 Dec 2026 15:19:34 +0000
X-Mizu-Trace-ID: b9a136418cbd8ff1
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 23:19:22 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Phil Elwell <phil@raspberrypi.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Stanimir Varbanov <svarbanov@suse.de>, Andrea della Porta <andrea.porta@suse.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261223231641.573e@ccyhp.duckdns.org>
References: <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
 <20261217001506.fa77@ccyhp.duckdns.org>
 <20261223222405.d56e@ccyhp.duckdns.org>
 <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_071937_319834_21B6AB3E 
X-CRM114-Status: GOOD (  20.19  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On Wed, Dec 23, 2026 at 04:09:01PM +0100, Stefan Wahren wrote:
[...]
> > I looked into what ain0 - ain3 are on my RPi 5 (8 GB):
> > 
> > - ain0: steady at 1.467 V. That matches a 10K pull-up to 3.3 V and an
> >    8K resistor to ground. A reverse engineered CM5 schematic [1] uses 8K
> >    to mark 8 GB of RAM, so I think this is the RAM size resistor.
> > - ain1: steady at 2.59 V. Probably another configuration resistor, but
> >    not sure.
> > - ain2, ain3: drift between about 1.4 V and 0.9 V, depending on how
> >    often they are read. The CM5 schematic only has two ADC inputs wired,
> >    so I think these two are not connected.
> > 
> > Phil, does this look right to you? No worries if you can't share the
> > details.
> > 
> >  From what I see, only the die temperature is useful for monitoring on
> > this board. I would keep the hwmon driver, add the channel sub-nodes,
> > and disable all four inputs in the rpi-5 dts.
> Thanks for the investigation. I mostly agree with your suggestion, but I
> would enable the first 2 analog pins for RPI 5.

No strong opinion on this, will keep ain0 and ain1 enabled in v4.

> > Guenter, Stefan, does that sound good to you, or would you prefer an
> > IIO driver? I'll hold v4 until this is settled.
> IMO, please stick with hwmon.
> 

Will do, thanks.

> Best regards
> > 
> > [1] https://github.com/schlae/cm5-reveng/blob/7fe61ca84dcf674cf672bb0abd472722dad6702e/CM5RevEng.pdf (page 11, top left)
> > 
> > Thanks
> > 
> 

-- 
Cheers,
Cheng-Yang

