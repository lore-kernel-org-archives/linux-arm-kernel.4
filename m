Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2B9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bNBJIMKY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnT8wcgX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eX4T2DtCyQH0vG1F2/FWFb9xadGSGMSKrAJQQsILnRU=; b=bNBJIMKYKrH2/lsAQ7KO9NMjXC
	d5JFmvWEEQeq+S+VFYM397UGpICX1HntSYgqx7w1ukkB8YXBNTznTRmtRFIDMfgBcScaUk5g3Adg/
	LC2UyJESJ79C3P52m5aIlZgkQq01K9+P+JpLXw71mbmaTlDBOSw4s+i1fGDCRKgJO9csMKzKcLHwD
	5G+vXToQL82KyDV8yItlLBm9MNv8y1C2PiQEK5B6WqIgh3mzMp3FsmIWjLGsM8xzRFb/1m2RC4v0T
	IHjzoZgfmuIIqyzA5gB5WVKdQDDieoexFMmhLKq+QAIeHUyQTPrklhWnpGGqDkZCr0K1B3z8REL89
	LBYzLGvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2mi-00000004yG5-43Us;
	Mon, 30 Nov 2026 14:55:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2mh-00000004yFz-1JYt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:55:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99EA7611D9;
	Mon, 30 Nov 2026 14:55:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2A21F00897;
	Mon, 30 Nov 2026 14:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050514;
	bh=eX4T2DtCyQH0vG1F2/FWFb9xadGSGMSKrAJQQsILnRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JnT8wcgXUaHjSHti+PKaPCzhN7i3YE1rDGGayPeIub/OXQ2Co52yGkWJ14VyCbpRn
	 pbBwPjRcjh1ia+pXzVOs5ZxtrNYSduCnTZtWwdmj2pq4aDAZJEWnIJt2PVY7Rz1w4B
	 dbtVuPz/gpUxrphKyACtJeE8XqAIz5HcJe8UpispkVb3ezh/YuruSSMiqEUTUWV9x7
	 qFQ2jtQEZje1FcWBycccaZ8vaUnyx23/cuaEfxsxrAIUtx28KPOstFd1tn+BRYVcx7
	 AryfEBe7Q5/cfhYJN71ud/bVjiWq3anM9VF1CZKMOBXZqv9FoxmRXnS7qJ3ZCdQtWn
	 pFRndySzaCVog==
Date: Mon, 30 Nov 2026 14:55:05 +0000
From: Lee Jones <lee@kernel.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Subject: Re: [PATCH 00/10] remoteproc: Assorted bug fixes across remoteproc
 core and drivers
Message-ID: <20261130145505.GC90630@joneslee-mac.roam.internal>
References: <20261123172140.3547896-1-lee@kernel.org>
 <awmyfo4HYoQ2dqKT@p14s>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awmyfo4HYoQ2dqKT@p14s>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: imx@lists.linux.dev, Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, Fabio Estevam <festevam@gmail.com>, Mark Grosen <mgrosen@ti.com>, Hari Nagalla <hnagalla@ti.com>, "Rob Herring \(Arm\)" <robh@kernel.org>, Guzman Lugo <fernando.lugo@ti.com>, Uday Khare <udaykhare77@gmail.com>, Clement Leger <cleger@kalray.eu>, Oleksij Rempel <o.rempel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, Ohad Ben-Cohen <ohad@wizery.com>, HyeongJun An <sammiee5311@gmail.com>, Iuliana Prodan <iuliana.prodan@nxp.com>, linux-arm-msm@vger.kernel.org, De Leon <x0095078@ti.com>, Beleswar Padhi <b-padhi@ti.com>, linux-remoteproc@vger.kernel.org, Daniel Baluta <daniel.baluta@nxp.com>, Siddharth Gupta <sidgup@codeaurora.org>, linux-arm-kernel@lists.infradead.org, Hari Kanigeri <h-kanigeri2@ti.com>, Alex Elder <elder@kernel.org>, Robert Tivy <rtivy@ti.com>, Loic Pallardy <loic.pallardy@st.com>, Brian Swetland <swetland@google.com>, Bjorn Andersson <andersson@kernel.org>, linux-kernel@vger.kernel.org, Andrew Davis <afd@ti.com>, Tero Kristo <t-kristo@ti.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, Rishabh Bhatnagar <rishabhb@codeaurora.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, Sjur =?iso-8859-1?Q?Br=E6ndeland?= <sjur.brandeland@stericsson.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026, Mathieu Poirier wrote:

> Hi,
> 
> On Mon, Nov 23, 2026 at 05:20:44PM +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > None of these changes have been tested on physical hardware.
> > 
> > Cc: "Rob Herring (Arm)" <robh@kernel.org>
> > Cc: "Sjur Brændeland" <sjur.brandeland@stericsson.com>
> > Cc: Alex Elder <elder@kernel.org>
> > Cc: Andrew Davis <afd@ti.com>
> > Cc: Beleswar Padhi <b-padhi@ti.com>
> > Cc: Bjorn Andersson <andersson@kernel.org>
> > Cc: Brian Swetland <swetland@google.com>
> > Cc: Clement Leger <cleger@kalray.eu>
> > Cc: Daniel Baluta <daniel.baluta@nxp.com>
> > Cc: De Leon <x0095078@ti.com>
> > Cc: Fabio Estevam <festevam@gmail.com>
> > Cc: Frank Li <Frank.Li@nxp.com>
> > Cc: Guzman Lugo <fernando.lugo@ti.com>
> > Cc: Hari Kanigeri <h-kanigeri2@ti.com>
> > Cc: Hari Nagalla <hnagalla@ti.com>
> > Cc: HyeongJun An <sammiee5311@gmail.com>
> > Cc: imx@lists.linux.dev
> > Cc: Iuliana Prodan <iuliana.prodan@nxp.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-remoteproc@vger.kernel.org
> > Cc: Loic Pallardy <loic.pallardy@st.com>
> > Cc: Mark Grosen <mgrosen@ti.com>
> > Cc: Mathieu Poirier <mathieu.poirier@linaro.org>
> > Cc: Ohad Ben-Cohen <ohad@wizery.com>
> > Cc: Oleksij Rempel <o.rempel@pengutronix.de>
> > Cc: Peng Fan <peng.fan@nxp.com>
> > Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
> > Cc: Rishabh Bhatnagar <rishabhb@codeaurora.org>
> > Cc: Robert Tivy <rtivy@ti.com>
> > Cc: Sascha Hauer <s.hauer@pengutronix.de>
> > Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
> > Cc: Siddharth Gupta <sidgup@codeaurora.org>
> > Cc: Suman Anna <s-anna@ti.com>
> > Cc: Tero Kristo <t-kristo@ti.com>
> > Cc: Uday Khare <udaykhare77@gmail.com>
> > 
> > Lee Jones (10):
> >   remoteproc: core: Fix integer overflow in rproc_check_carveout_da()
> >   remoteproc: k3: Fix integer overflow in k3_rproc_da_to_va()
> >   remoteproc: omap: Fix integer overflow in omap_rproc_da_to_va()
> >   remoteproc: elf_loader: Fix overflow in rproc_elf_load_segments()
> >   remoteproc: imx_rproc: Avoid stale mailbox pointers on request failure
> >   remoteproc: imx_rproc: Register SCU cleanup after resource acquisition
> >   remoteproc: qcom: Clear glink->node on allocation failure
> >   remoteproc: qcom: Skip unregistering uninitialised SSR subdevice
> >   remoteproc: imx_dsp_rproc: Fix pointer stride in
> >     imx_dsp_rproc_memset()
> >   remoteproc: imx_dsp_rproc: Fix off-by-one bitmask for trailing bytes
> >
> 
> Other than patches 7 and 8 that will be handled by Bjorn, I have applied this
> set.

Thank you Mathieu.  I hope that you are well.

-- 
Lee Jones

