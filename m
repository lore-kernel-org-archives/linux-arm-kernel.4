Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A0F606A680
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kR3AzPwD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=; b=kR3AzPwDk34aUllybodmEcE/qh
	BjvCrGVINeXQmCs6Tv33KgcwOGisKmi97lzMfajb9KnZGeNNCH0oSgxezrEXH13vBfCFbhmzPxt8Y
	yfHeT32n5HnoubaT/2h1PA60ht00jlUTdkLoHhzwg573v9jMN17yEjEd7exyY011K7ZxM7lAGeUqy
	pk+H33YukhR+lXhQEleKUt1VNx80QliptBAqOnkjbp6qHNiEWvc5gxyMYKmdu7T6LzEx0fsqhkcpr
	aSdmlW+rO+r+6KUdJ/w6J/oKqjdr/mYIW2FAWejV7R30lfz5IpMr7yhwDtZoiUy2Q4FkzYKOz1OK4
	y58Cr+ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxP3-00000009TeK-1zIu;
	Tue, 08 Dec 2026 15:46:53 +0000
Received: from omta34.uswest2.a.cloudfilter.net ([35.89.44.33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxOm-00000009TPq-0PGY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:46:37 +0000
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id asvWxcki4AR1iaxOlxcoU3; Tue, 08 Dec 2026 15:46:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axOkx7zX2ZHbuaxOlxJWE1; Tue, 08 Dec 2026 15:46:35 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b18265b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10
 a=TvTJqdcANYtsRzA46cdi:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=; b=vxpg9aMtSYXoNz/zIFXX/qFpEF
	PRbGCgApk1hcPkaWQi++1CJPPagsw3YNaWLtMFhP0HjfzkgewARR2ITv1LpFWDhLFt95S8ikXM9qH
	oL7YvVyCCQQzXD3jh+jOy4GTND2lFlF/Veps/N2QXGz0p4+QjLaOGbirKKbc9FOtXEeyUSHEHli9d
	ajL5F4Ufwzg4q/FczimTCJF1bday52mM1p372W6Mu/NxQn7s84Ou/gEoQXWcAvgmDvJv10/8HSGO1
	m5FhxxHvQljnuJcfg2Fo1EfF+xZLYDVaVgiYJarIaQwXaG6a/UHAYHSzhebP9m6aX2gTqrGS9vVYz
	bkiKWL7Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38690 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxOh-000000005BQ-11Vq;
	Tue, 08 Dec 2026 21:16:31 +0530
Date: Tue, 8 Dec 2026 07:46:30 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
Message-ID: <e7b251bc-dd3f-4902-9026-04192e7e10ee@roeck-us.net>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxOh-000000005BQ-11Vq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 70
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIyZKRdw/4wtxDfl/aBN3b++nXMzRNmxsilp1HKexL95W0PunAvSS7DVkQnotRn/IL7BxQ5nSZQUd3YRJWGef7X+0vUht2eG5FgV2N+e4z3Ag2bVSK6V
 G8AbCGjuedm2fmgbNIcIPz5g8tpVJs+7GCgGoRvFCUpQSmrnUwUz/RUNqvRfsYOwGjNFOOfOSxt1RN+/+iIAukmRh0kjqOR76dHMuBlh54vkc/G0/oAa9xtG
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_074636_218579_80E2ECB6 
X-CRM114-Status: UNSURE (   5.04  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:39:56PM +0200, Roman Vivchar wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter

