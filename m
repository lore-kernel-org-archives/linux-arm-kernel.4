Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36230606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fok9yp5O;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=f5GY+fFZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b3CJs0uj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=riu0fmLTECuwUeoLOvITJTb3mfmkKWys0Qun7GYBAb8=; b=fok9yp5O0Gtzij
	ZXLYoCCyBvOXfEZXrQYo1RjTTqdpzlPfIFcZrphkfKe9FICZ50f2smeUOXytoX27DGTnoU6kgJwF1
	95IsunoLS2LKyiVLqQL1afc7h6uB7AXPfQbOm46IGPhe4VqiopFd6WXlo5pGC4aoFOpODK1Ejc99y
	wkOJvcerqBNLAHjZjQk94tPQ63YpiZwQOygulCe92sJ3/kat4xn3DFIR2F+x6upXRwxwGXyBslbfl
	ZO1VxFCHfHB152gIf0vSoF+VeppWDsidzyinwUS/dI9FTpSaxFM0jnf9nTDsu0Xc/4iKGO+IEuyu3
	G9/WJp8vfnzr/mOocYSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0m7-00000000ohJ-37kI;
	Fri, 11 Dec 2026 13:35:03 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0m5-00000000ogn-0qqi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:35:02 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id DC1B31D001BE
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:34:59 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 08:35:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796996094;
	 x=1797082494; bh=riu0fmLTECuwUeoLOvITJTb3mfmkKWys0Qun7GYBAb8=; b=
	f5GY+fFZ0xwNY14sxQi5oINkPl49UeIEHqcblPLQdwJMx0X9c8JJxYHFLO1AinMu
	49HovUIdskJ3rb4qgiQdVnGgZnmCnVCTV07YZoRqFOknFITVWWtpLSI2tAKdmOhK
	6PHBYrl9zvBcDb24VfXSPHsmgJeAiDfdp2BnBX+65G11KqKwRKd6KrHz1cdKIxEi
	1jFMTkeXCLGReuUPPV4QSuUTkRWicKyQguvqA6jMBIgIqkdTLzrW44IwUGz3XyLH
	oJf/xx5sWe5hzrxZXlpZbm8cOCFd20SFE2vzyqVHKxuz+2bQLZNqc0Ma+lrahrlZ
	3ygnlWuQpNMupj0aqQ0GbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796996094; x=
	1797082494; bh=riu0fmLTECuwUeoLOvITJTb3mfmkKWys0Qun7GYBAb8=; b=b
	3CJs0ujaoZy00sPxFG+XSc43UBn6KHeSmJRM3YtNLwTY0zHnzGnG1ovuisIGyphd
	V8BeuGqwN3VYccpfGaaoqIVv6vpv1yGo7TsWo9g5+KZB/nU2bCrG6sZsMO/f6L/v
	JWgxNTjg8LRQV5IOBN5rCvhZ8MvTiIKHxjm7KgPFYBjUHUm+1bv/ufLamQIL0vZN
	hQxes42zxcOg5ytQY0pc4rwg+oLWuqWH8N3lnXz/jQqc4DpB5gLwpJJlMRmQb0wQ
	wP96HMhKow6hYzk92EFx3h3NzAdVExOq3M59TstoB4UF4iiYpfrOXyJRdamrt8bO
	tHBoGl7D94gzetP5AVdJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796996094; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:qccr0qFllQTY49cqQVvgLNUnTwCddPUAdfLf6V9xKo/QYSS
	xz3FRb0CrqHvxGWcsmGjZf7Wpy4XVJRWBcuENRz4FxWyszVm8gvQgYe4anb9w2z4
	C7GBROCjBQ34O71XNYiG30hYV7NCeYuXtchYranfwk8PTCcaw5zLG1YJKTBaiTTs
	0qW3Zs++o6dmrJQNRIHDzlQ1fZQXjsV5ICi1QrN6UqslEE0Rbgk0ICYuC/1KWAqQ
	GXTodGaR2fT455viaJIl7dg8Qf91z2Qzz4oQksJW0MW+BnO+ECA8+QSj/zrcJYzl
	/35drlifzTLT1BwVTyrOi3wbJ8ui/EOO5vKBNPg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gZRPQS/H9TzGcup5GYNgvw1fQ7QVpX2gVt43sCIVvGY=:mr8qy5QSAx9BzaFyVWXwZO3LG7P/cyP3nZ5frPlXfaU=;
X-ME-Sender: <xms:-fsba7sm7EPfQygrwGII8ugMtqb2shv5Y2VUUSBpE0-AAVI1xuvZvA>
    <xme:-fsba3RTS9A7jP43trPywPiuRi5cOGEKeegoeh8vtJ9s2hqrbkVMlq43-QdmfdWIv
    ewMbn7Dfbj6FtIUkNP-_HDWyH3wTOI7i0ywUu6FN9fpREsi5xdM-0o0Sg>
X-ME-Proxy-Cause: dmFkZTEX8xHGNNSrF5fyYLQFCtz9JniHsskRfxiZgM7o8996nATqV3HkiFSOnTi8v0RKyG
    P+LO3nOELMRt7ztilUjbePzsOrCetV6PNDxizR771sNhcjoIoaHWB07vHn1XpDBrGVAS42
    DyXp1/FPaV7ByxRj0w8qMaJCbGNSYTve7txNix9UnHEqr8tZnUC7VZXJrkJ2iNStqr8nuj
    uHE0fDf3sjOCzQefiBvlr/pKJeECqWE+2osD2w6x/t2X0/mD1iEXoln8vtV+mJmPL1TTVA
    uSJyUwoOolrSc8hFWOlQrJYyVhUnx24B3x8L4rktdMjGP2dCLFCOKVHOhJe2pdH6cm6Nm/
    f8wjBk4/hhy4nzBejeSdFSKLSnqedHrkBH7ZlmzJUxv1Oplq0/U1Ool+8Ea+3M5sAUr+I0
    LlAZyDUV9gwCFUSRpXmrGP2uyEJ1/l1MJ29SzjxjXdfLCHppaWJTwZa9RGeVXdGx+KXK1N
    19fFadusGKzaMLwImebyeLM6/P4lj4fTxd6096ryXx72jeJFI2OtfRRUGAoNJM/D9op9Sq
    +L4+yzGgLC16kEaOy+teLO7wLFwUkjcUY73zYn8G5WJDTO+9r1j78zKRQJkzOC90UHG3NU
    3pSk0H8HQ1y8sq7wtTzrT0bBjz57hmBiwN8SQ/KAaPI6BHVvCRcJJuEhn+JQ
X-ME-Proxy: <xmx:-_sba8mOKx-WbaJDXs7-QhAQrNUSuxa2qWi7yr9ud3P8EQW2B5D_cQ>
    <xmx:-_sba7agPvXAjGOrG8M5iJvaUxHEzN1pokKOVIsTCa0-TneWTaKVfw>
    <xmx:-_sba--EUY6bhwZCz-xrSIMYLBq1pqTx-9fMdvQbMyLe6NEuk1Il0w>
    <xmx:-_sba7HTWOWDFEMpA_Iy4GKIcMip5NdElTQT5s0Fsd2SIt0-w4kXFw>
    <xmx:_vsbazGM3CZ5qfpahMFL8pVVZJ4hEDt5TT85iHtdtCRiUuMlFWiy7y5M>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0166D32A00A0; Fri, 11 Dec 2026 08:34:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AHaruv5fOK0o
Date: Fri, 11 Dec 2026 14:34:28 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>,
 "Chen-Yu Tsai" <wenst@chromium.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "James Clark" <jjc@jclark.com>, "Will Deacon" <will@kernel.org>,
 "Thorsten Leemhuis" <regressions@leemhuis.info>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>,
 stable@vger.kernel.org
Message-Id: <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>
In-Reply-To: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
References: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
Subject: Re: [PATCH] gpio: shared-proxy: make the module built-in if building the
 onboard USB hub
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053501_299061_CB301912 
X-CRM114-Status: GOOD (  17.62  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 14:17, Bartosz Golaszewski wrote:
> ---
> FWIW this could work as the alternative to reverting "arm64: enable
> HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
> sailed...

Right, I'm about to send the pull request for that, but I agree
we should fix it properly for the merge window and go back to
having it enabled unconditionally.

> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2224,6 +2224,7 @@ config GPIO_SIM
> 
>  config GPIO_SHARED_PROXY
>  	tristate "Proxy driver for non-exclusive GPIOs"
> +	default y if USB_ONBOARD_DEV
>  	default m

I see that this only changes the default, but still leaves =m
as a valid option regardless of GPIO_SHARED_PROXY.

What I have not been able to figure out yet is what exactly
happens with USB_ONBOARD_DEV=m GPIO_SHARED_PROXY=m, does
that end up working through deferred probe?

If it does, then I think this version would be more reliable:

diff --git a/drivers/usb/misc/Kconfig b/drivers/usb/misc/Kconfig
index 91b62acb537b..ec817a1f7beb 100644
--- a/drivers/usb/misc/Kconfig
+++ b/drivers/usb/misc/Kconfig
@@ -335,6 +335,7 @@ config BRCM_USB_PINMAP
 config USB_ONBOARD_DEV
 	tristate "Onboard USB device support"
 	depends on OF
+	select GPIO_SHARED_PROXY if GPIO_SHARED
 	help
 	  Say Y here if you want to support discrete onboard USB devices
 	  that don't require an additional control bus for initialization,

Or for the same effect but avoiding the select: 

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 55e4280029d8..894349fd3286 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2172,7 +2172,8 @@ config GPIO_SIM
 	  driver.
 
 config GPIO_SHARED_PROXY
-	tristate "Proxy driver for non-exclusive GPIOs"
+	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
+	default y if USB_ONBOARD_DEV=y
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

     Arnd

