Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85825606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TvagEA9R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SyUW4khe;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dA17qlsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RV5WbfPB7egWLG8gHWwgYew773o+i5SP5npixlR/TX4=; b=TvagEA9Rf8hbU4
	yLDW+kbVusQJFOooiuuG7bpWSf2jMO/tF+y6t5BissXl+W5Y8OMh+Ne0A8L68vWHReiSgsFYN6kni
	y+dXIJtHOkOUTsn5FsDKFhQL3/EU/du2CxAApaSrdAy+uA8eVNPCB5u2KWsybZ2sb4kURkgfDdRTZ
	g30ZYXmg4s2v1y5GI6jkC9ZNnTq868IRzcRnCN6nQuyrrsjCHT9esHFDpRkqHFRvnerPiKX5LMK6O
	C6Ca+A5MW2iBfF4MzfF03fAQUVLj6yhINGBtfWoV7Ou6eeOKs5ldQpuA0Jtv4wOk5+g0Uu+Dq1Wd4
	pPdCZOQGsmqruE/crJ9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSWd-00000000IOY-0Wue;
	Fri, 04 Dec 2026 12:36:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVq-00000000IGX-0ypd
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 12:35:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=RV5WbfPB7egWLG8gHWwgYew773o+i5SP5npixlR/TX4=; b=SyUW4khehhnqMh0nIk/BNxcTte
	6kg8XuxZfGA36AYpE6MqmIenIZxsXg/grMiQm5Wibrz5U+kICtJwQ6yYDa7oW2sTi+zJqdK/2Q361
	O5tZjB2X++y9ojbdRynXQu3QdpMM+zxJnciAIoR9ovyBBLYKjHCdMb8dSm2CS8WUOHxD2htaXSBzD
	yPvoQb8/DozRV1HGJOP4sSV5OZwoZXPryKMp3Oy4AKvmnnCPAhHf6eqULNd6DT6clAYIkZ3FZ2rjU
	P5bmCUaVzWFB8H9D8gIw5CH/FVgC4Dvc/skO03gxbKYmpg5EmmbwdD4x1eDik86XRnZBOdwLY3n4Q
	QiKBZ2Mw==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVm-0000000EOE4-0Bbq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:35:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 824614E417AE;
	Fri,  4 Dec 2026 12:35:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 54974603C4;
	Fri,  4 Dec 2026 12:35:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0413B11EA16A7;
	Fri, 04 Dec 2026 13:35:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796387735; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=RV5WbfPB7egWLG8gHWwgYew773o+i5SP5npixlR/TX4=;
	b=dA17qlsFSA+6IzDlbc4SI796AFce3kyujxMa00ZaLWlPVRVtHigaM7OWJPcABvEQ3NmhCH
	NVYvzmim5z8kFssJaEfe7u90AY54N1O1auQ+B4Rt/oa/0N080WhZEdTK23bjJ9rwT7wL5T
	A0NaqXQ6QRz3nkbZHaDe86FPmXm3G5mi5fVcI7a+cNczAN3jlfors+rp/ALf/PApImeHvC
	tvFArlBQ848QilhBQlLuWZWAEqrRh8pQzl6XakbIoMeL9s2i6hPAWT64AXz+uPGm/mj2nL
	hAZYRT2Vr2G1k2WqdPlOdSyupWRGRwO7CxlBxf8bA75JkrbsWmWg97PIBP6qug==
Message-ID: <e2b7cae4-92e9-466b-984e-b7331e420e13@bootlin.com>
Date: Fri, 4 Dec 2026 13:35:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <cover.1796106489.git.jjc@jclark.com>
 <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123538_031171_46A8821D 
X-CRM114-Status: GOOD (  19.83  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On 12/1/26 09:29, James Clark wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC.
> 
> The EMAC's trigger input takes its signal from an HPS pin unless the
> ppstrig_sel bit (bit 4) of the EMAC's tsn register in the System
> Manager selects the FPGA fabric. Nothing in the kernel sets that bit.
> 
> Set the bit when the device tree has altr,f2h-ptp-aux-trig, and clear
> it otherwise. It has to be written while the EMAC is in reset, which is
> where the PHY mode is written to the same register.
> 
> Tested on a Terasic DE25-Nano, with a separate series that makes
> external timestamps work on XGMAC: with the property, external
> timestamp channel 1 reports one event per pulse from a header pin.
> 
> Signed-off-by: James Clark <jjc@jclark.com>

[...]

> @@ -481,6 +487,16 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
>  		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
>  	}
>  
> +	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
> +	 * from the HPS I/O pin multiplexer
> +	 */
> +	if (dwmac->ops->has_ppstrig_sel) {
> +		if (dwmac->f2h_ptp_aux_trig)
> +			ctrl |= SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
> +		else
> +			ctrl &= ~SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
> +	}
> +

Do you know if this is "gen 10" specific, or just for the AgileX5 series?

Because if it's only agilex5, then you shoud create a .set_phy_mode()
specific to agileX5 that could call the gen_10 one, then do this pps
trigger config.

Maxime


