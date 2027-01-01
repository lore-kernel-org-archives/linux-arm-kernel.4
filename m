Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EF1606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ODizj0NB;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=i5PeN4Ee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mFE6mlvnmZ8RhowOJ1hzbHtBKIgfz/EJ9FD1HBDDOqA=; b=ODizj0NBdljBzu
	mVYqv47+KAXBk65EA3t9oTUTi6p7JQwQ6NIbiKEnZ1tewWphJga4Oo8RDY77+p79uqTtFbMAJ+Emk
	M4Na+gBGszQ6poZUOgheksrt4rtxVWmfYGSrrcR//4zHj+g1+no3EDFhLEAJubn3WygBFQD7tuK1S
	c1P+Zc5m58YdhQ3GItyi5TXdixRAuTswhGpTWGmRUFDEJnwO3yDOW5ZQ+hYh6o2UJ0SX5uhdIE5s0
	+1+0CKSIOabjywlHintIEg73SbmURqzolywAIg6ARXwTzlw2c5jW+lEb7o+0o6pZd0jJTlM+MwFaI
	8iGhlBz6IYkEAhPr+byA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjev0-00000001dto-08iv;
	Fri, 01 Jan 2027 15:51:50 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeux-00000001dt8-042E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:51:49 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA75B102138;
	Fri, 01 Jan 2027 16:51:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798818697;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mFE6mlvnmZ8RhowOJ1hzbHtBKIgfz/EJ9FD1HBDDOqA=;
	b=i5PeN4Een0HwmCLccNjGoOBHrTFPT6h/HEtimSTuzD3Rb1OuXjyzJoA6/w7qnJ2WunBl5i
	RQdn9X9yCwi5js/PcR1Zp0ENRnctSZXaFuTJLJCm9HvmkhDiZhakhBbQ28mIZObRHWacZl
	EJvnAiTn/pgyqTBc6xFzFnZFNhw1CMJbtg/8TgqxffLp6tAk/JJzpsEQepg1ihJ1qQ16Jh
	ZBCQdCCS7RJKD6dOx6zyXKH25ZVPCCBAJT/jFNnNJbASrSTLsKZ+9Qmi7KdLkQhV7Mn+y1
	raY/E1+IQdC2g+TigXY9MNlQHjn7T7T+kD9qwrQpZyUhUBRpug1PcPwL1ZgLlQ==
Message-ID: <f2a319dd-2abc-484c-95e6-7bd990c16f8c@nabladev.com>
Date: Fri, 1 Jan 2027 16:49:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/2] dt-bindings: arm: fsl: Document Data Modul i.MX95
 eDM SBC
To: Frank.Li@oss.nxp.com, linux-arm-kernel@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Aswath Govindraju <a-govindraju@ti.com>, Conor Dooley <conor+dt@kernel.org>,
 Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 devicetree@vger.kernel.org, imx@lists.linux.dev, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?B?QsO2cmdlIFN0csO8bXBmZWw=?=
 <BStruempfel@data-modul.com>
References: <20261114001844.30606-1-marex@nabladev.com>
 <179512483160.1917481.11561106751476748634.b4-ty@b4>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <179512483160.1917481.11561106751476748634.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_075147_277333_032BC8C8 
X-CRM114-Status: UNSURE (   8.05  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/19/26 10:48 PM, Frank.Li@oss.nxp.com wrote:

Hello Frank,

> On Sat, 14 Nov 2026 01:18:25 +0100, Marek Vasut wrote:
>> Document Data Modul i.MX95 eDM SBC board. This is an evaluation
>> board for various custom display units. Currently supported are
>> serial console, ethernet, eMMC, SD, SPI NOR, USB host and PCIe.
> 
> Applied, thanks!
> 
> [1/2] dt-bindings: arm: fsl: Document Data Modul i.MX95 eDM SBC
>        commit: cf999fbdafefe98a1959f60e6dd5b047c1fe9714

This commit does not seem to exist anywhere ?

> [2/2] arm64: dts: imx95: Add support for Data Modul i.MX95 eDM SBC
>        (no commit info)
> 
> Fix typo Modul

The name of the company is Data Modul , this is NOT a typo.

https://www.data-modul.com

Can this still be corrected ?

