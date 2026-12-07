Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F40606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9wycnF9;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=IvkGnLeN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WnqRstNGMIIOptHfb5rTYS6KPiFevXrcEdYDqh1B6XU=; b=Q9wycnF956LuH1nQCfCXwSN/OV
	nUUiKMu8EZGvNpfAWzqS/1YoGbe3cAYGCZBu74wkoPmoluzX/jv9q4eRjBqMVGRozh4RD5zcMzkYh
	c3nwX9sO66YAWxcHdx+7ecOJk2LjZtg2INZnR+yat5jFT92REKnz8fYAjoWR+2wq0MT6v825Anidf
	LzKS7h/GnTiow8Pjv++BKaEX67P/KwQuzsTFxMQUMkmyrS1Zq1VwaHiKwoXfr1BFA7Zt9mAATc35V
	hX2Ry8lQ7RJM5m8Xf9DiFcWF1IDTyRZEaCk3AWgdp1S9+YGLFSExWTGIkRV7zodvgHpET3YHWOHbU
	J0M8kLOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNKI-00000004JGF-0I5j;
	Mon, 07 Dec 2026 01:15:34 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNKE-00000004JFa-2bho
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:15:32 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B517B40E023A;
	Mon,  7 Dec 2026 01:15:27 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id n0HBM3gnl0NS; Mon,  7 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796606124; bh=WnqRstNGMIIOptHfb5rTYS6KPiFevXrcEdYDqh1B6XU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IvkGnLeNWN9IEEob8IZrrEzlBDYxIAasSWiMV+0KzvkQZjCVVrwsDCn0fZhW0nRo9
	 +ciKCxnKpxtn94csxB1CN5wxlyMSrt6A6wlFS1p7JP/BahgNfSdjJsNP4w4hvMRDtf
	 JlsSiWOJ1XqwnFbjaCBJGAs40IPuEo3BtX9UzvbPlARMNQnVqb14dIhUGhlStDIutz
	 GVK3gbZ2/lP6WoiYcPKMexTpq8gyiD8Nz4C0Ahen3se2UE7K7Vw/lbyDbgn8uBabZX
	 JkpNUApLN/vzDFQG8rAGrPvVzt+ddvgC8oRbvFPHvFx4dT/vYDaj1oDqTMG3H2uDF0
	 3fc9X1SYvXW4mE/DQgmXWROUY3QdQkALep+EKG/YuiC96YcDHpsQZXtRbLnsAElp3p
	 athkixYXXWplMKog1GyEZzegAsA2rnyob3zT4l5xY9a1y2lKmeP8N9jlQz+T8Ahqcc
	 Eup1sy3NNqdX7oAucQR3p3vf/0QAdQPaNjOfAtBIJp1bUdyxFi06mui2j/CSvAVMlm
	 UIWy+lR1/na7je67y2p4FJlFE81k12lO09xsvUi4p+3oNYJM3UPyh+4RXeOVS+N2Kl
	 ShOFF3+c8E1ANZTjQqji+/jDhJWn7i5mt2GL0rxUsEl0ZTjCNeK5kZFnZGQD7MfYGp
	 vW8/tZfDoS9aCY8mNCUdsLqs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E86D440E0252;
	Mon,  7 Dec 2026 01:15:12 +0000 (UTC)
Date: Sun, 6 Dec 2026 17:15:09 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>
Cc: "Luck, Tony" <tony.luck@intel.com>,
	Stefan Schaeckeler <sschaeck@cisco.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Message-ID: <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
 <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
 <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171530_824653_58B471C4 
X-CRM114-Status: GOOD (  23.40  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:53:54AM +0800, Eric Yun Lin Chiang wrote:
> On Fri, Dec 04, 2026 at 04:05:36PM +0000, Luck, Tony wrote:
> > What's the use of an EDAC driver on a system that doesn't have ECC enabled?
> 
> None, and the v2 changelog should have said that this patch keeps it
> so: without ECC the driver still does not bind, and it still logs why
> ("ECC mode is not configured in u-boot"), at info level instead of
> error. What changes is the return code. The driver core reports -EPERM
> as "probe with driver aspeed-edac failed with error -1"; -ENODEV only
> gets a dev_dbg (drivers/base/dd.c, really_probe()). Returning -ENODEV
> with an info message is what i5100_edac and synopsys_edac do when ECC
> is off ("ECC not enabled", KERN_INFO). altera_edac returns -ENODEV too
> but logs at KERN_ERR, so the message can stay at dev_err if you prefer
> the check to stay loud.
> 
> The driver is probed at all because the sdram node in aspeed-g6.dtsi
> has no status property, and no AST2600 dts in mainline overrides it,
> while aspeed_g5_defconfig (which also builds AST2600, MACH_ASPEED_G6=y)
> has EDAC_ASPEED=y. The AST2500 node is status = "disabled".
> 
> The other way would be to disable the node in aspeed-g6.dtsi and let
> ECC boards enable it. That leaves the driver alone, but ECC boards
> would need a dts change to keep EDAC, and an old dtb would still probe
> it.
> 
> Which would you take: this patch, this patch with the message kept at
> dev_err, or the dtsi change? I'll do that in v3, with the reason in the
> changelog.

Neither because you're not even testing it on real hardware but using some
qemu contraption. And if it doesn't happen on real hw, I don't care.

I'll leave this to Ryan to decide.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

