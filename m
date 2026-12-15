Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51015606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 04:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CeEuEvfc;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=fcNu+Jad
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tBiRqkB3I4TF0/KFGa8G2WlJqhdkATF4AgpROR3LOhk=; b=CeEuEvfctFFir9
	lvQEWVZ5gRCgLfmamVHRmy8v1fxKoTzCHCQoD/V5cy7CVKFERu1WwSheaso2pPzjhpKtSO+P6+Mfo
	9C+UKsa95GflkDxAw2QEF+jdiiK11Ux4B4ZeGLyYnWEJHcCByX7A+avBN1ufL14Sr9VMUdqLP6f6z
	HG/beDt8dVE07Dzh/+ZoNGegUZGjTE712ZgokMe3JzR+EJ2x174pmzTYO+Ch0XmlBrQwm4WeSiH5b
	XhzJOWQdKuvRFHppJ0q8i6RR68DaIBoHZMvAKtv3w4yDlhKiDemcRXgP1YrtUyY/hVSZZPRfqW3Hx
	MKUEfc6uNuSRpWPyggfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgwt-0000000CPzM-1Gnn;
	Wed, 16 Dec 2026 04:49:07 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgwm-0000000CPwl-1rYU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 04:49:05 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A29710393D;
	Wed, 16 Dec 2026 05:48:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797396530;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tBiRqkB3I4TF0/KFGa8G2WlJqhdkATF4AgpROR3LOhk=;
	b=fcNu+JadqmWSf63t/xyQHMfkDNGGi8UMz9GzjREHMdzX3z4pYe4YipYYna3+vGUtWrNWuE
	XMR4O/Hc1s8q7nxQzfwLJM84wy3TE8Wqhi2024KtRRuLC/jdbUQE9QJVvI4R2SceFW7t7M
	TMP+S4h1X9/OnTNE7MCl291f1XwO0UcnpbJX6Np1BYoss+0oaSkQ9U5tTcYCqAZBPK5ceW
	p7/pSFkAYt8xFwohH8EUemCNMalABD7DcXLRuDnfei1nNZwjjhHs64nwkv59V4R5C6j4Ih
	OzfEToFQCJg28ENZzMauXcATBEDxcGCnuq7pfLrRPX12Qgw917ms1i7EIgmiPA==
Message-ID: <06b58930-1908-4d3e-8bee-63dd1787ed68@nabladev.com>
Date: Tue, 15 Dec 2026 16:24:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: imx8mn: Increase KSZ8794 RGMII TXC DSE on ifm
 VHIP4 EvalBoard
To: Frank Li <Frank.li@oss.nxp.com>
Cc: linux-arm-kernel@lists.infradead.org, Fedor Ross <fedor.ross@ifm.com>,
 Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 devicetree@vger.kernel.org, imx@lists.linux.dev
References: <20261215144632.172160-1-marex@nabladev.com>
 <ayFUHj_b-iigrYSF@SMW015318>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <ayFUHj_b-iigrYSF@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_204900_710070_26B2B4A7 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 3:52 PM, Frank Li wrote:
> On Tue, Dec 15, 2026 at 03:46:16PM +0100, Marek Vasut wrote:
>> The drive strength on the TXC pad was set to the lowest value possible.
>> This was a workaround for U-Boot. Because of the missing driver in U-Boot
> 
> Does this dts shared with uboot?
Not yet, the U-Boot support is going to be submitted in the next few 
days (or weeks, when I get to it, I am flooded by mails) and then will 
use OF_UPSTREAM to use the Linux DT. U-Boot KSZ87xx driver was posted 
recently too, so U-Boot will benefit from this Linux DT side fix too.

