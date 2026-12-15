Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934DE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksT9VeZK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Ufyp30mM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+FVNzx4ng9DD9dcJE9zXAhDr2qa1/R3+DNS6/5h0+Do=; b=ksT9VeZK7ui04cvmFMCFYeVnYg
	4hI9bggR3XpsYyTLaYLHKcbeLpLrpztOKMJh3QsVOWbfATxrizJAS3lbkuCq+uaMoyFydMr7Ev3YQ
	M/cOvUiQ08RFllNB7lNBxH78QPMsYjiiEqVVQ6U9dgskTGi1SXaPT13vkFX+wu9m3jDzKZlKuIC0P
	FyFZhoI1BHwvyxT0CIdNfB32IdsO2RrxAp93ySa41Ci4Ebeakca+NAU9vhkzas0asWfLt6rW7C8BX
	i58wKKq8q/9maE2XbzL0bgNiqnTrBTS1PzTZuFWkye4uKGCeMmUqH6vANG29u9Q0/z8WeJLsvVwMA
	yubBgvlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWW8-0000000BJSj-20a3;
	Tue, 15 Dec 2026 17:40:48 +0000
Received: from omta038.useast.a.cloudfilter.net ([44.202.169.37])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWVj-0000000BJIw-0XBn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:40:25 +0000
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id dMW3xpj1NV16IdWVhxpo0i; Tue, 15 Dec 2026 17:40:21 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWVex4OL4YsqSdWVfxVZ80; Tue, 15 Dec 2026 17:40:19 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b217b83
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=5V6MXl7H_7uQKfA0nggA:9 a=CjuIK1q_8ugA:10 a=YyHzwicl4MmIyFKzdPST:22
 a=ST-jHhOKWsTCqRlWije3:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+FVNzx4ng9DD9dcJE9zXAhDr2qa1/R3+DNS6/5h0+Do=; b=Ufyp30mMTDifFso/eEaR1n5Qqa
	0BQ/XiI/DGBdzsfNc3FgPur0kYL56L+YMrG1IEihOC8WMjNWyPWLtAD2WmwdEa6I3b4Exg7KV8osF
	rM+TfxquusBp6ib1k74YzW/sqPYJfndlKgu5sBY+qgjWC43FB64kO+zPKtqPE0P6/Vegte0YW7Vhr
	djaSbtt3PGrpcxV3CgYPQNCS3s9mzMf4komXJSlbfmT8XfeWh7LKkA2Ry2z4SJj3IyMlszWZaPUQO
	RvB7L71YY4TXlkHtR0j/129cX+O0KoJV9bYSWb/NUWV0J+8N0wIOB02cMW5zmifB7GqBmzJ0cdwlH
	Y1YikWqQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42340 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWVa-00000001QDV-2yRb;
	Tue, 15 Dec 2026 23:10:14 +0530
Date: Tue, 15 Dec 2026 09:40:11 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] watchdog: imx2_wdt: Allow deferred probe
Message-ID: <e3b6be7e-4697-4a4c-8a22-7b5a73a77020@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-4-stefan.ghetu@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-4-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWVa-00000001QDV-2yRb
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42340
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 53
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOkhCH7r2uzE8IFXMP5VFFy7whHSI86U5ojupZ9QAHCZtV8xTpqPqOLOJOdIr8yzoqButYqq7IpKuwRezra5+upO2urcDRSiYUR5A6y5XVxVEc4WXZBP
 SCVtZJeMyT3YjZ4mVigUlgV9Dtad0wT3RVsRmQdDjC5Py57Vr5g9pOB4DvRET4JuyMgv5kNwpoOkPOnSQNqxLaj2K5lKE1kwr5JbXSH55shdSSrg1GnidX3p
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_094023_317297_F929B2BC 
X-CRM114-Status: GOOD (  13.79  )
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

On Tue, Dec 15, 2026 at 02:50:24PM +0200, Stefan Ghetu wrote:
> From: Alice Guo <alice.guo@nxp.com>
> 
> The driver is registered with module_platform_driver_probe(), which
> tries to probe the device only once at registration time and discards
> the probe function afterwards. If a resource such as the watchdog
> clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
> the device is never probed again.
> 
> This is seen on i.MX8MQ when the CCM clock driver is probed after the
> watchdog driver, leaving the system without a watchdog.
> 
> Switch to module_platform_driver() and drop the __init annotation from
> the probe function so that deferred probing works.
> 
> module_platform_driver_probe() also set suppress_bind_attrs, which
> prevented unbinding the device through sysfs. The hardware watchdog
> cannot be stopped once started, and unbinding it while running would
> leave it unserviced and leak the watchdog core references. Keep
> suppress_bind_attrs set to preserve the current behaviour.
> 
> Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
> Signed-off-by: Alice Guo <alice.guo@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Thanks,
Guenter

