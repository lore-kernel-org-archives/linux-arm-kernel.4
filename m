Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9E2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 17:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0tBJlGI;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=B3BjJSIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GTDCFNY4+qIqwZZEKQFetUYQNkj+yr+wZUBxMsdssdc=; b=L0tBJlGIpy9bSLNVWk+6o7E6Vf
	x/LMyetMknOB1RMIigDV3SQtka4WFquJO1qgK8gVsDZKNxypQRdwJIPgcQvj1b2a86ivWtwxXmZyr
	J5BTPQdYgBUDIHrRBna1pBYoWUZ2ARbRnjmROhtOVFP7YC7991lNCaYU0o7NRyuQjYJoAZ2l4DlC3
	A6VfRg0myoeUpVIZ5PfGJFgnkExaY/8G2rUAkYE5517oDhMibdz12sAZ1kZK5MDBUNDzwTTqrJERp
	bp0ObCL3gq9YfW8e9zoJMXbkMUAVOdMQ0Lo9F3eRDsH4nT8pZF6b2sYEERnwFewmzo4IxY/MvxWDP
	g0g4TSww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhrp6-0000000165e-3tnU;
	Sun, 27 Dec 2026 17:14:20 +0000
Received: from out-151.mta1.migadu.com ([2001:41d0:203:375::97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhrp2-0000000165F-3Apb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 17:14:19 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=orq6DyHTOj3o3Z94Q8pNj431m2s/KRHqlrbCYhOLTEo=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798391652; v=1; x=1798996452;
 b=B3BjJSImpjJtcgMDKnfoc3sVFt95r0Ac25EDEvlAyvTX/G5Lw6yB0a2F+Q3oe1P4MN3WfguG
 MMUCCJNfXFtcK6qf1pGmAJfC5lYouyPFa/Rf1gPfGMDrtkhzhMNp6MuIQkzIU2bCFuDiYhT8jyH
 R8XztCJK2wkfDoylBKDErIO0=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id fe4c0ffab71d8ac8;
	Sun, 27 Dec 2026 17:14:11 +0000
X-Mizu-Trace-ID: fe4c0ffab71d8ac8
X-Migadu-Flow: FLOW_OUT
Date: Sun, 27 Dec 2026 18:14:09 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Mohammed Benachir <hacenbm144@gmail.com>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, krzk@kernel.org,
	peter.griffin@linaro.org, alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Message-ID: <20261227171409.GA133626@l14.localdomain>
References: <20261227123318.615-1-hacenbm144@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227123318.615-1-hacenbm144@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_091417_556613_6D165F68 
X-CRM114-Status: GOOD (  25.44  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mohammed,

On Sun, Dec 27, 2026 at 12:33:17PM +0000, Mohammed Benachir wrote:
> The Bluetooth controller of the Broadcom BCM4389 in the Samsung Galaxy
> S22 Ultra (Exynos 2200) runs its UART at 4 Mbaud. The driver limits the
> rate to 3 Mbaud since commit ec18f48bbc41 ("tty: serial: samsung:
> Increase maximum baudrate"), so a request for 4 Mbaud is not honoured.
> The controller has already switched to the new rate at that point, and
> the download of its firmware stalls.
> 
> Raise the limit to 4 Mbaud.

Does the vendor kernel for S22 change the max baud rate in the same
way as done in this patch?

> The UART is clocked at 200 MHz on this SoC,
> for which the driver already computes an exact divisor (UBRDIV 2,
> UFRACVAL 2). The value is only an upper limit, ports that use lower
> rates are not affected.
> 
> The limit was found and this patch and its text were prepared with the help
> of an AI coding assistant (Claude). The test below was done on the phone.

The above paragraph belongs below the ---.

> Signed-off-by: Mohammed Benachir <hacenbm144@gmail.com>
> ---
> Tested on a Galaxy S22 Ultra: the function from v6.17 with this change sets
> the port to 4000000 baud (UBRDIV 2, UFRACVAL 2), the firmware download of
> about 780 kB completes and Bluetooth starts. Built and tested on v6.17 only;
> v7.4 has the same code here. Not tested on other SoCs.

Please test on 7.4 as well, you might very well discover some other
regression when doing so.

Best regards,
Henrik Grimler

> A 4 Mbaud limit was proposed in 2012 and not applied:
> https://lists.infradead.org/pipermail/linux-arm-kernel/2012-February/083151.html
> 
>  drivers/tty/serial/samsung_tty.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
> index 7ce8f2f..285e2b9 100644
> --- a/drivers/tty/serial/samsung_tty.c
> +++ b/drivers/tty/serial/samsung_tty.c
> @@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
>  	 * Ask the core to calculate the divisor for us.
>  	 */
>  
> -	baud = uart_get_baud_rate(port, termios, old, 0, 3000000);
> +	baud = uart_get_baud_rate(port, termios, old, 0, 4000000);
>  	quot = s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
>  	if (baud == 38400 && (port->flags & UPF_SPD_MASK) == UPF_SPD_CUST)
>  		quot = port->custom_divisor;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> -- 
> 2.43.0
> 

