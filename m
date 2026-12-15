Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD736606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E5L9yyee;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ujrH+zAD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QamuVzJgpx+V8xceaF2PeBFosE3/SIrsD6E1Fdis1Dg=; b=E5L9yyeeMn3MKcwN7NHp89IqNG
	6VyIvq6E70h+x7/sIM2Hw339hh8p6fl5Mq7PY7PC0w+lM29MLBeBs1YTauwgtWkNcVLzf18YkB5gC
	LKbmEjohITKfhZCORe/ywyMOcGZCjxqHKU1Z9ZBPBq44fZvUH6wHu5S4kDG/JzOmkV/NGIHPOQigk
	uCepc9QKPrD31Fvf2toRTEosxfszJEZMz6+isexQLoyJunIUcplTQgawrFU76p306Ij9gq+bv49ym
	lf+BaY1j+e5/LuXu2JKjreydkdivB59yHpn6l9dHZuJXlpI7qUXPI2wxz57Cu2ubjVhY/xKY/RaFM
	6YSupchQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWLt-0000000BH66-1vws;
	Tue, 15 Dec 2026 17:30:13 +0000
Received: from omta040.useast.a.cloudfilter.net ([44.202.169.39])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWLg-0000000BH4i-0OgB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:30:11 +0000
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id dVsjxPVGAOOJndWLex5pm4; Tue, 15 Dec 2026 17:29:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWLdxpRZAZHbudWLexucJd; Tue, 15 Dec 2026 17:29:58 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b217916
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=r0K1Fs9XUto5O090RI4A:9 a=CjuIK1q_8ugA:10 a=ST-jHhOKWsTCqRlWije3:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=QamuVzJgpx+V8xceaF2PeBFosE3/SIrsD6E1Fdis1Dg=; b=ujrH+zAD31G5sJMY21XXOUZgYE
	v/nM2BR7wLhcTqf6MIO2wiAqGixWk5PUAIpVhfGR9zOdTnxQgyyinO08r4tiPTEuPzAZzUq4nt7MC
	1zb6SC855rYbrzAeS1fpNowUG0iPiu5wAmzrjc/EQMJTVr7P2TBfHTc8fZFA1rfBGJ5DD65L9F8sC
	jED1QgrNttTmrrz/KkZJwHOVXkVyALlPWwztPIJIGUb5HPPnHrKYGaJt/xzswhvIWtnJ6uxqEV6A8
	Q+5YzgasfiNQ1saPoLkVN5cTiO59rusABpXhMI5K5S/juft4qQWN0uocmi81/a3jzztBW44/uQqWp
	fs7OtQQA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49846 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWLa-00000001LCE-26Sf;
	Tue, 15 Dec 2026 22:59:54 +0530
Date: Tue, 15 Dec 2026 09:29:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] watchdog: imx2_wdt: Use dev_err_probe() for the
 clock lookup
Message-ID: <6599fea2-1b39-44af-ac98-057cdbb264ff@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-2-stefan.ghetu@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-2-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWLa-00000001LCE-26Sf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49846
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 24
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMqn10lYM1dACWmpbm3SBicelnovp19kvijfxXrGyP82NDcVam6bmwripinlcYpMya9dhOEZmBi0aKO7seKmFCDgRMkYriJsOvfCZWcRSMhI/w4CPKwr
 ONeh8jAXC4j8pykfD5jeQDYDVIbmDuCTOh7FYPZuVFgI5VIqnwgsTMlYw84JG9OxjSjJoJGXeAzBwgBNGNWOGoP6VLJVWTIdYz8jxx7JPCHFh4q61qQqJ9vP
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_093004_701292_CAE22532 
X-CRM114-Status: UNSURE (   7.22  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:50:22PM +0200, Stefan Ghetu wrote:
> devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
> yet available. Use dev_err_probe() so that this case is not logged as an
> error and the deferral reason is recorded instead.
> 
> This is a preparation for allowing deferred probe of the driver.
> 
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Thanks,
Guenter

