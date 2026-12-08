Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB36606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FktGFGPX;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PPy1UVT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P/SRnDImaktSxyFvSiWyKCl2jCD+iJWHEjJdsn0JdQ0=; b=FktGFGPX1En5nW
	yNuC0J3/EdUzqdKXUnA1SurvDxOQJCvwPKDs9RslvAiWeHZmygTGswxt0pOKem5edao4Bi6Bft++9
	dplZjKBB8yaBOugApho8eylpwZoGoFd8jBNB8Xx1S1RWgCSVlcnnAViTNChXAMRM1OTyo0KZyxQf/
	opaJhRgF6IdD6jioLpbMPT1e9/Qi9umQuqgGBkZmJYqQv9eGHhUX+sIIcGW9SgAi9ynKQ47Ovi/rP
	t5+7G1DAAFzeX44kWNEjzkyJM5RDaQoK63bbTE19lz97bVHy7zxxyxQs9fmcUjsjsn7L0BvqmjPiP
	znZQjbYuIIaKjTqtBDrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqjs-00000008XDs-2k6O;
	Tue, 08 Dec 2026 08:39:56 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqjp-00000008XCK-0qpE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:39:55 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E4B36205C5E;
	Tue, 08 Dec 2026 09:39:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796719191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P/SRnDImaktSxyFvSiWyKCl2jCD+iJWHEjJdsn0JdQ0=;
	b=PPy1UVT4kCGDioto/yKsldFFZJYWYPIoq7KMaqNKTlBjm/GVWUwY9aKlgxeNufluc06oMM
	AhERTJ3km0ugM9LqR5jYzykV3WkVFUdogscWM6G9eanpD2TP5RywGOdHDh1sR8HKhWDIV9
	kZnrGAYPsRwfKu4I4t41Z9K1d2TrPhiXfEnaW8f/K4qGcVx+JWmdcH0LZORgE2avop3uOZ
	+Efs28jWRVtcUXfrVwDZXOhkRST3GWCj1vUVs13TuK8sm16shMqqZEqr+vWqBcic4kTcXt
	7Sw0fL7F05VcaSoDlM8E0Zfkb30NceTbx1sANgOcnxc5gEn4CdUVMaQUcw4XQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796719191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P/SRnDImaktSxyFvSiWyKCl2jCD+iJWHEjJdsn0JdQ0=;
	b=JbwQaMtTuu+rTuVXCp7kNrkE9VA2+HsRG6fgwI3lusUv+q7keeiNRuzMxvc+/7QgSqNtdr
	vhggivkVFrisP8lE/Ma+oFxEatbO5U/poPhZPLe6u0sCjUizBn+bny8zAx8Y2rPNZJuVA/
	A4a9Pxrvcd14MTnXGctyefJ7xRWsXuC1XnpBTswKPPCaPV5hhunfn0GLemaeCxeTcWkyLG
	Onn8nIbtoId8arF82HXoCvK07hUPimMkKt8HCbEcju6qwfJpRGQcVvy8BkPZ/BPFUkRtr0
	va/jqv5/OSt4Bx0v9p+KRdTsKj957voVoJvEpU2gSV8++cMHhj0vKhRtNO8rCg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796719191; a=rsa-sha256;
	cv=none;
	b=UT3Pm8MKe4K4bd9FyKY0oJQ7w1T2SwVRflCKulzSUk3MzNmuEsiKI41Ark6abcDnHJClcw
	Vkcr6VdkC+pt9qrmxaTD2uy+X61JJ6mw/ZH38aT8lrZ4hlW37XftWZfRYLKAkr8yFbsnwh
	zI79vytvlITxYE4AtpTt2UOBUeom2yybg52hK0xXVcCZKNXjU82ZgkxHjDypPGMv6aBMON
	7Yxyu+nd2dasYtOvg9o8Jisyj6neY1iJcJiomAJUNgVfKFHnZeiTembQLwwny73osirHTO
	ZXdHQl9KzfXJKWL+JRbpaGA1flgAEiC0NPwPy2YlnzbwPQ2V6mPT1COjcaQ3cg==
Message-ID: <e54ccb54-214b-4f1e-936a-e892a21173d1@pengutronix.de>
Date: Tue, 8 Dec 2026 09:39:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] ARM/arm64: dts: imx: Fix stale board level PCIe Root
 Port nodes
To: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 sherry.sun@nxp.com
References: <20261021-imx-pcie-rp-stale-nodes-v1-0-db6590e972b6@nxp.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261021-imx-pcie-rp-stale-nodes-v1-0-db6590e972b6@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_003953_402163_420FF5D4 
X-CRM114-Status: GOOD (  18.32  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Sherry,

On 10/21/26 11:04 AM, Sherry Sun (OSS) wrote:
> Commits 9dc39532172c ("ARM: dts: imx6qdl: Add Root Port node and PERST
> property"), 37f53f50b36f ("arm64: dts: imx8mm: Add Root Port node and
> PERST property") and 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port
> node and PERST property") added a Root Port node pcie@0 to the SoC
> level host bridge. However, several boards already described the Root
> Port in their board DT under a different node name:
>   ZII RDU2 (imx6q/imx6qp):               host@0
>   GE B450v3/B650v3/B850v3 (imx6q):       root@0,0 (label pci_root)
>   Gateworks Venice (imx8mm/imx8mp):      pcie@0,0
>   SolidRun HummingBoard Pulse (imx8mp):  root@0,0

[snip]


Thanks for fixing!

> Note that the ZII RDU2 i210 node has no alias in the kernel DT, so
> the barebox fixup on that board is the most likely to rely on a full
> path.
>
> Ahmad, could you please confirm how barebox finds the i210 node on
> ZII RDU2 to fix up the MAC address? If it uses a hard-coded path,
> barebox needs to be updated to the new path above.

barebox looks up the node to fix up in the kernel device tree by
"reproducible" name, which is a name that factors in the reg addresses
of the node and its parents, but not the node name.

Of course when there are duplicate nodes it won't work as intended, but
once your fix is merged (I see Frank picked it already, thanks!) and
synchronized to barebox, it should just resume working with no further
change necessary.

Given that v7.3 is likely to stay with us for a while, I think these
patches should be backported to stable when they are mainline.

Cheers,
Ahmad

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |


