Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4107606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b9DM2RfS;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aN2DcoX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OAmgYCeaw6y0O25GGvzRuZdzgN8/OaeEfv3Y5p/sG6o=; b=b9DM2RfSibGC8d
	d2Qm5WpkieXDaKdQchZn0b8+uwG5l5tyWxPtI4CWrZZgdLE+3EIk6Os79A/qt83i8quNXhV0iAH3x
	OBWsF1oFG2G1r/0pZEImpGzbrpRQOjZpUUD3fUQltX8phx6u7eSA9+WFcylvZcYSZwlanG6UB1yJx
	+pX9cOARDEg2/ibW6b4RK1o/4iZLUiiD9/MeR9XDoYBZh0Wd40QUKpNduOFEJhvJbDylg5AlqS/C7
	yv/1QMBKXcl+qO3n6SUb80+tp7pCQr4bGzNWa6BYmWEfeNdS7GpuEMEBLZA3m6bgs8lHlMO+rz1R1
	9fS8r2mlAdXdhO/9rx/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHbZ-0000000C6SN-2FOT;
	Wed, 09 Dec 2026 13:21:10 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHbT-0000000C6RB-2vnF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:21:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9EAE9C08C9F;
	Wed,  9 Dec 2026 13:21:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85B22601DE;
	Wed,  9 Dec 2026 13:21:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FEDC11ED1555;
	Wed, 09 Dec 2026 14:20:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796822459; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=OAmgYCeaw6y0O25GGvzRuZdzgN8/OaeEfv3Y5p/sG6o=;
	b=aN2DcoX/50R/h+12UPAL0U6c6ffHnbiWz1wq7YymYQELiwaPTuO4Wk9lNil2AgijKBTUAo
	4Es/W+tbG4ckUNmiZvhzDnnxV8PCz1r67I8V3XsaMXQk613Q5O098jPVudKerhU4Qvmqwh
	OnBjZpjlzi44MvbUxW0fw3gvhuUFrEuo0cpQHhDO4+V3DmbGVorhFreudfaqu8I2aYj1qD
	kTtVb6rQgBf1hnnMerae1bola69ZIa4qvTK8v3WVSnC2LTU/FKEti+YIhtH8OOBn6nA0M9
	j3F2eo4sNDS1hWkMYgqiVi8aUMoQ9kb8WZhnS6rGlch/Z6GK5TWOXmLK6cXIHw==
Message-ID: <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
Date: Wed, 9 Dec 2026 14:20:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
To: Daniel Thompson <daniel@riscstar.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, James Hilliard <james.hilliard1@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
 Jakub Raczynski <j.raczynski@samsung.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Alex Elder <elder@kernel.org>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052104_035959_29D8A1D5 
X-CRM114-Status: GOOD (  33.16  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

+ Sagar and Jakub R.

On 12/9/26 13:18, Daniel Thompson wrote:
> This series provides support for the dcbnl interface. It is motivated
> by PFC. However since the PFC interfaces are not standalone a lot of
> additional infrastructure had to be added.
> 
> As a result this patchset is larger than I'd like but I've arrange
> it to introduce things gradually. In fact I think it could be partially
> applied anywhere in the patchset and still offer some improvements
> (especially patch #1 which is bug fix for something queued for the next
> kernel).
> 
> The first three patches are foundational fixes, although admitedly
> these fixes also make it easier to add dcbnl support on top. For
> these patches I hope the individual commit messages are sufficient
> to justify each change even if it was not laying foundations for
> the dcbnl code.

Thanks for this work :)

It seems some of it conflicts a bit with Sagar's ongoing work on
multi-queue support :

https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com

Mainly it seems your series has assumptions on the 1:1 mapping between
the queues and TCs, but it also will likely conflict a lot.

Sagar, do you plan to send a new iteration soon so that Daniel can base
his work on ? Or maybe Daniel you can pick these up ?

The rest looks quite good :)

Maxime

> 
> The final five patches fill out the dcbnl interface:
> 
> 4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
>    support to strictly prioritized traffic only. Whilst not especially
>    useful on its own is a minimal way to show how dcbnl ops interact
>    with the rest of the system. On that basis #7 is the most important
>    patch to understand how I have integrated dcbnl ops.
> 5. Adds support for ETS
> 6. Adds support for mixed ETS/strict-priority traffic. This is
>    separated from patch #8 because it is XGMAC specific and supporting
>    it requires changes to the hwif. It also marks the point in the
>    series where we start adding capabilities that we could not emulate
>    with offloaded qdiscs.
> 7. Adds PFC support (yay)
> 8. Adds stats counters that can (and have) been used to verify the PFC
>     packets are being issued for the right priorities when the RX
>     queues are overwhelmed.
> 
> All testing has been on XGMAC 3.01a cell found on the Toshiba TC9564
> (which Alex Elder has been sending patches for separately). However
> this series is independent of the device support code. Other than
> providing a test platform there should be no other dependencies on the
> Toshiba hardware.
> 
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> ---
> Daniel Thompson (8):
>       net: stmmac: reset priority when a VLAN flow is deleted
>       net: stmmac: reapply the VLAN flow filters during open
>       net: stmmac: refuse to reinit queues when taprio is offloaded
>       net: stmmac: add strict priority dcbnl support
>       net: stmmac: add TSA ETS support to dcbnl
>       net: stmmac: add support for mixing strict and ETS in dcbnl
>       net: stmmac: add support for PFC in dcbnl ops
>       net: stmmac: add PFC per-priority counter reporting
> 
>  drivers/net/ethernet/stmicro/stmmac/Makefile       |   2 +
>  drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   7 +
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |   1 +
>  .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  66 ++++-
>  drivers/net/ethernet/stmicro/stmmac/hwif.h         |  17 ++
>  drivers/net/ethernet/stmicro/stmmac/mmc.h          |  11 +
>  drivers/net/ethernet/stmicro/stmmac/mmc_core.c     |  27 ++
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  35 ++-
>  drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c   | 294 +++++++++++++++++++++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 192 +++++++++++---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c    |  49 +---
>  11 files changed, 612 insertions(+), 89 deletions(-)
> ---
> base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
> change-id: 20261208-stmmac-xgmac3-dcbnl-41d7a50241a0
> 
> Best regards,


