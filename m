Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9966E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qk0l2AKd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=e7LhZpnx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zhO5NTHPLGX7ai0oS4lOD/BZ3nh/1/iHmhvTYHM8xYo=; b=qk0l2AKdWn84/WYbc0gUOXKMmI
	mahGE2PKldbB5tBlBSkIu2uKJaJTS3aSnkxlGrp98AT1+RLyTNJFTUW6+PMQP9Of+pFlEwlpd8AMq
	8PZsWZfiCtDl5PLpigG4xqKkrqtTmOsJyjwe6vu1Zt6gChjdB9ezymcAk1QQA6SioAxBvigyNghvn
	DOPBZnkeoOgSBQQbvOiT50U2GhsOHUOIok5FGEFihyIJoEUnj+EhXo/74d+B+TLpoF+aYSgKS8rph
	cU8C3fRuj5YsBT2EIpobvIo+gWRiib7s6kKGZ7j/IYGhidW75xk2hqG/gMGIl1Lw6gfZ4OUx8fayQ
	trY1mQtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWVX-0000000BJBy-2IFX;
	Tue, 15 Dec 2026 17:40:12 +0000
Received: from omta36.uswest2.a.cloudfilter.net ([35.89.44.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWV9-0000000BJ1b-0fGA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:39:59 +0000
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id dTxxx5n0xX1kwdWV7xlemC; Tue, 15 Dec 2026 17:39:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWV5x4KfDqJ31dWV5xWgPJ; Tue, 15 Dec 2026 17:39:44 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b217b60
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=P-VpIRYymIdnXp8JkrkA:9 a=CjuIK1q_8ugA:10 a=ST-jHhOKWsTCqRlWije3:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=zhO5NTHPLGX7ai0oS4lOD/BZ3nh/1/iHmhvTYHM8xYo=; b=e7LhZpnxoflDVwBYwdqd6ACOSJ
	+ymJPQoWlm2oQy+thfxHnbuUcdO7bgf4lUpFCGlTXBl2Ehst8kKNPvi9Yy6rM2q612UTqDk/y+7ac
	7glTp3nTwzJRHLZNafyx0mkQDCApcSFJqy2mZfOKGu8uSRmGaPxYFydZ5OmCKBHjM9NFKUPbrQZlU
	yPv/Ru3A/NrrAVzNHK4uXtlAZtKQIy34lXQlC+xWGRU4rhzb0P2DySLQ9v8zu7zvI2SBnD+dtyoIm
	Dh42klCgX3j470Yw30eLBqOUscXcOllXUHUuwBYHQNnHYLawE9bZWh1Yoz0Ph16/MPkYa1xW7amlG
	qZ5fT8Rg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34950 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWV1-00000001Pvl-1Xss;
	Tue, 15 Dec 2026 23:09:39 +0530
Date: Tue, 15 Dec 2026 09:39:36 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] watchdog: imx2_wdt: Request the pretimeout IRQ
 after setting driver data
Message-ID: <a9345bf2-f71e-4b65-afe7-7f798206707b@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-3-stefan.ghetu@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-3-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWV1-00000001Pvl-1Xss
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34950
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 39
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfALwL+U/82ssTjv42OgC7LuhpBK7fX/VpxxF57gQD8hE5i/i7UtxJAkA/A4KIue5c/EtPZYuuS0858ntzYyfnu6DYtVRRJfncine3wgFy3lchH9mf1MA
 YmFbviQVREHqsahw9tsbs7sXhIMU5bCzOEsGMvaXa0G2ihcc8K7tWl3bnK2h8H12Mvoqf56bLRxClnFyTaYkPWyCikEONBFkoEOc7bxe5V7OvGhrliqBmZPK
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_093947_263362_8B83D21C 
X-CRM114-Status: GOOD (  10.68  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:50:23PM +0200, Stefan Ghetu wrote:
> The pretimeout interrupt is requested before the watchdog clock is
> enabled and before watchdog_set_drvdata() is called. If the interrupt
> is already pending when it is requested, for example because the
> bootloader enabled the pretimeout interrupt, imx2_wdt_isr() runs with
> a NULL driver data pointer and dereferences it.
> 
> Request the interrupt at the end of probe, once the clock is enabled
> and the driver data is set. This also means the interrupt is freed
> before the clock is disabled when the devres actions are released.
> 
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Note: I had to resolve a conflict against commit 0161945c64b0 ("watchdog:
imx2_wdt: request the pretimeout IRQ with the clock enabled") which
essentially solved the same problem, but requested the interrupt earlier.
I decided to apply this patch on top if the previous one because it seems
safer to request the interrupt as late as possible.

Thanks,
Guenter

