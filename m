Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B29D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nf2Z57a6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjT5iEa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Khhqmm/NWbhfxV6lF9cLcfP4+gRnGclZDmUldAgG8k=; b=Nf2Z57a6cn3RXH
	90rzCSQ4BU8BQ69nEeWWVIZqjhCJkyiREtcezbvIOc4xIgN2GXrJgwlQW5SIOIaSA8OxWesxxp7/3
	Vs+9EvQWnmB39KqBg7XMVRslGBHx3Ln0LzkDyWjyMAnxwR2xiysAZtz+P4DYdkoPJBNp3Ae0Ah7Cn
	l1xlXia85GhfR5E9Tll4O0Qk44yx0fOKpY3UlZoGVXSgpSK8fVuOjEJzjVD9xK130aHHx+gPD1DQ5
	TUeAI7wz2xECPQFd+2tm823RKhIFk3IPzlqFEylAWxyhyLYBbQSkw51BHGfumbqNV/nAgcgXzdLYO
	E0X9hd5nMcQHKQDLSxTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVzy-00000009WsR-2S25;
	Tue, 01 Dec 2026 22:06:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVzx-00000009Wrx-3Aic
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:06:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C479E61ED6;
	Tue,  1 Dec 2026 22:06:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1761F0089F;
	Tue,  1 Dec 2026 22:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796162812;
	bh=+Khhqmm/NWbhfxV6lF9cLcfP4+gRnGclZDmUldAgG8k=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hjT5iEa+ofb38ayXqyFPF1AIjRfpq+oWh+rW1xDPVj4Mh78U7fKGupkH1v2nVEZfB
	 7h1/6aCfhX2UW8VHKteU2mDbtz1RJsFpj3pz/w/9+AsIRPehuVaECDBs4/MpK5ffyu
	 rEURT8o5BGfH7eCVLMErNYcrUh1ZAIqgLbCAlYcyOCfQmniG9f7dTvi6JqXatgCseZ
	 Cq6LsUPNxVmB2Tnxzh0iM6624bRS26Zb0KlI78z0Gy5DyabvZ/XthYZrJA8fTKTrv8
	 R+DeX71WGfPsHIInCbR5ccIQBxLy3xx2ctG4l55u/Azufsc+Vy2NPgR9ry6F1c4Hub
	 zADHWwKHDwaeA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id E6B83198003A;
	Tue,  1 Dec 2026 17:06:49 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 17:06:49 -0500
X-ME-Sender: <xms:-EQPa2RB9ixOVLY2BPdJFIWkXIY3abobRYqdGOAQO8iP6Hokg3n9gQ>
    <xme:-EQPa2mDWD9uMRGZvY3PFkvb_b2oKwHo0TRAWkvIJ2AJI8-kjZIHrSaMITMuwHzeN
    BrlhthN1W_TII6zS93_ETTjblgy27txcEDhHvvtKkG3SSH8DJ3ipnyelA>
X-ME-Proxy-Cause: dmFkZTEFWvt0x90dLUdvbIBLQX1WjZyjML7xmlU36S0dasGmAfRnVTUOQ4ND4ylhbtiBV7
    0SuqfJDvpbS2vpkTnTgDp/kBXWUgu8z4liKCTZrWjT0ADIJcLbPteoGxebZKHQbm1X2w1B
    UzfxJ6RDVN/GKxuG2aXBq0im++GI70wP1/gict8vpN8gNNbnZzMQQQVQrHVJb6JJT24M28
    DUPvS7i+UEzBGencgi9OvY9/r9ICOBdgCSZSlRfU89TxYqN9CnH31dlYf10c1G74NflBtI
    pRDBTBahTC8HB8J9P2tgNSV/iOnxnWg4PZCfUZN2z1Ae4QhHukGyr/2MWo7dze9gBIHQBK
    EeEp5EtAajMdOeAN4ubuf52iq6uCrsrUqtgYEN89ZxCzYBiQ5zm+CXIajkwU9wCs3OLIY1
    /GAkVBHuwixm8eSwaMqizuTx3sDrAvyumtG8OfCXs0bt3LNftv0E46JfRMel0814Jheggr
    etD5ORREkB6qhk3EGr9WiJQP2ZMTQbVT55vTed0NjNDZWhAy97sX67emisK61oJudFeXSH
    mW17vVslmYR2ryXSLaS3CSNTSIUJLAIy00X7z1m5F3KiQOoh2U1hi83HpSTS6v5Y3M9U/7
    IOEaOWjS6EagZXpqoSGkWS0CH/o5SXvkAfbtkvQv5siYMoCgxA42l0nUtnfg
X-ME-Proxy: <xmx:-UQPa5AlRZ-fH3kasap_6EBz040rgYxHCcm1nWVREVwz53vNgs94eg>
    <xmx:-UQPa6E-pKNz-RISY6yHT6tcAIRyu87W5cG-gSJTcnwYmpDaK9J4kw>
    <xmx:-UQPa4MlvR79McCj6eU0vQc5r8CUSpRiYwGKbb0DovPnW7LVHhuZUw>
    <xmx:-UQPaz5gjULVECboBsGLIoqDj3Big9HHv4vfe8cmu75lcy2ADxLxNw>
    <xmx:-UQPazjeUVkLJFqXIVxiyvG_rGOx3F3lawPB6wFtB-QplXqRKxFxdzVi>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0F9DCF80096; Tue,  1 Dec 2026 17:06:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:06:27 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Florian Fainelli" <florian.fainelli@broadcom.com>,
 linux-arm-kernel@lists.infradead.org
Cc: "Broadcom Kernel List" <bcm-kernel-feedback-list@broadcom.com>,
 "Farhad Hussain" <farhad.hussain@broadcom.com>,
 "Russell King" <linux@armlinux.org.uk>,
 "Karl Mehltretter" <kmehltretter@gmail.com>,
 "Sasha Levin" <sashal@kernel.org>, "open list" <linux-kernel@vger.kernel.org>
Message-Id: <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
In-Reply-To: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
References: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
Subject: Re: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in head.S
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On Tue, 1 Dec 2026, at 20:18, Florian Fainelli wrote:
> From: Farhad Hussain <farhad.hussain@broadcom.com>
>
> add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
> rotated immediate encoding. Platforms that need to run the kernel
> from a start address above the default (e.g. to avoid colliding with
> a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
> that no longer fits, breaking the build. Load it into a register with
> ldr =TEXT_OFFSET instead, which works unconditionally and has no
> effect on normal configurations where the immediate already fit.
>
> Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
> [florian: commit message, forward porting]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
>  arch/arm/boot/compressed/head.S | 3 ++-
>  arch/arm/kernel/head.S          | 6 ++++--
>  2 files changed, 6 insertions(+), 3 deletions(-)
>

We currently have

arch/arm/Makefile:textofs-y     := 0x00008000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_REALTEK)  := 0x00108000
arch/arm/Makefile:textofs-$(CONFIG_SA1111) := 0x00208000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_QCOM_RESERVE_SMEM) := 0x00208000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_MESON) := 0x00208000
arch/arm/Makefile:textofs-$(CONFIG_ARCH_AXXIA) := 0x00308000

none of which appear to need this. So which value of TEXT_OFFSET
are you using, and is this platform supported upstream?


> diff --git a/arch/arm/boot/compressed/head.S b/arch/arm/boot/compressed/head.S
> index 9f406e9c0ea6..8b54af9b5140 100644
> --- a/arch/arm/boot/compressed/head.S
> +++ b/arch/arm/boot/compressed/head.S
> @@ -309,7 +309,8 @@ not_angel:
>  1:
>  #endif /* CONFIG_USE_OF */
>  		/* Determine final kernel image address. */
> -		add	r4, r0, #TEXT_OFFSET
> +		ldr	r3, =TEXT_OFFSET
> +		add	r4, r0, r3

Would the following work as well?

add	r4, r0, #TEXT_OFFSET & 0x7fffff
.if   TEXT_OFFSET > 0x7fffff
add     r4, r4, #TEXT_OFFSET & 0xff800000
.endif


>  #else
>  		ldr	r4, =zreladdr
>  #endif
> diff --git a/arch/arm/kernel/head.S b/arch/arm/kernel/head.S
> index a22403a629ef..71c15c1f9b52 100644
> --- a/arch/arm/kernel/head.S
> +++ b/arch/arm/kernel/head.S
> @@ -65,7 +65,8 @@ kernel_sec_end:
>  	.popsection
> 
>  	.macro	pgtbl, rd, phys
> -	add	\rd, \phys, #TEXT_OFFSET
> +	ldr	r3, =TEXT_OFFSET
> +	add	\rd, \phys, r3

Please don't use R3 like that - it might happen to work but it's
fragile.

>  	sub	\rd, \rd, #PG_DIR_SIZE
>  	.endm
> 
> @@ -120,7 +121,8 @@ ENTRY(stext)
> 
>  #ifndef CONFIG_XIP_KERNEL
>  	adr_l	r8, _text			@ __pa(_text)
> -	sub	r8, r8, #TEXT_OFFSET		@ PHYS_OFFSET
> +	ldr	r3, =TEXT_OFFSET
> +	sub	r8, r8, r3			@ PHYS_OFFSET

Same as above but with sub

>  #else
>  	ldr	r8, =PLAT_PHYS_OFFSET		@ always constant in this case
>  #endif
> -- 
> 2.34.1

