Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C3A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hs/Gf9jo;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z+okXvct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=; b=hs/Gf9joPUohcqK/xGLmiV7KkP
	zibigWXyaOmjby3m2zuLDHLFInClRI91HuUlwjAhQMth8xBiW5wjEr5BnGGXt0nY/q0NNVoGwcFDa
	uhqin9MzZqkFLImflzY4+fUJkljAba3J/xyOFad0xVKsAD5cRUqkzeng++HL1Gv1+NBG2vqMCTzmZ
	x0Rk1jSDkZexgOZ6VHUGA3vnq8fkkAMH9oq8itoZ5hnjkM12Rqgpr6VLwr3T+kw0BKalV4zrpWzEq
	a2PqaMo2U2+Un6khBEBaS/g+936x4JbjIpXKxALqs0YUNcJzp/DnTowJOb3gedvMInCZsnTCGiylS
	lDUllH5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtkN-0000000Czjc-2MjS;
	Wed, 02 Dec 2026 23:28:23 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtkK-0000000CzjG-0FpP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:28:22 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ccca948203aso9463847a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254099; x=1796858899; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=Z+okXvctXAFnVvl0CCgOM4RQNfSCrqY+AzdwDrjrbsWIktoGadyp/0BOL8bpO+YwoY
         bQ+cXMEE4UXeNBxuscNjPfBZ3XHD2IcFY1cwkHxfdAGuqufqyu/sWQqPO5u4dmbyRFpq
         t7G6kiFdExkhgbWWqXB4jDAuERM6VRmmkewI3w9GlbXRFJyE+vCSnTgm2O3cV4iPctpF
         QmZSu32DAclMkGrIAD8jyTKx/ma1QqQZx78xSToHSvzDMYdPnG8hpNTG60W5OwuFqPWo
         yR7SaU3qM42Sp0x74cmxstQrK5QmnCDjDn+hWfqxjG+UWrikxx1Ijs9P3ieYrEuGT/H2
         CDcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254099; x=1796858899;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=Q08AzFobN4tDnypTlogpc+jfbiGhe7vs+IFl3RW6x3sgUft642KSBeTts+6oMKDALO
         W+/TJhDA2gfZ44BcB38gLgWHzRKLu2nbNEs24qoADx4evEpTpleDbJ/aLf0FGtaPc6Bx
         PPv5zA+Q890g0SKMnslY6q3/mCqpnxffL4R+13h7dGqKLToZvAyjoN1N5/REEuW2cIKp
         VophWfXFzEuvfsR1StDAbjnejOHQfc3QdoCWS3afqg02Q/DWmYzCB+Md5OtyDRhe8nxX
         QhlAp+gPGlVJTmthhyXcmVjmIn0g2msX1xDB2SHqjqPn06NhhedDfmLeeQwFMjxX/Da9
         d4ew==
X-Forwarded-Encrypted: i=1; AL+hErGZsWgpsiaoIL0Vyp+RwHs9NMhiezSCY62GTYu2nY0SHurErE/fPdjy5FIo8bVmd34yI7343OuKT+M0z9o2a90E@lists.infradead.org
X-Gm-Message-State: APuU4Z9wIhqlb6qk2VwGksnzdIiI449pMNxRN41X3V9S7TYkmnEm/dwm
	EBPrxBYR22v2get0DLFS8abV2f8w8IdJuoRfXyt3QfqFW3bmvOFJ6d0ASgDpcEA75OdCvSknuGF
	lSxAs
X-Gm-Gg: AZFdTZcQ0nMrJyGnMz3MEyznkYyQSQGXPr3QB5/Rq3AQBkEfOYOsg3L4jzMVjIWcIsk
	CMvm4L9wsgvnvKycsf8Tg3Dbrsg7elRL8oRFznY1wNsR7CUWOAIWEPCHNjmlOqE7RJDIsHJd1CH
	k5pR+xIBdJM3J3R0jVkpxf0zU49O9PAYr7N4ucOplX23z+HO313s/pr8bGzomJnq8RmLhcC8E4H
	jVlOSB03rEfDUwB/juaPYdl0VU3jnIF9AMmObwfEJ5sWFh8q5oRRcf1vOP/ZnUimmWn6bGWcRk0
	L2CDcDIyC3OAQdtp2kN7RLtRsSiXY6uNWoZkQL41clH6ZnFWUfjtwYIxDXtcO14cxMPieqXPndt
	n57j8BwYeha5QzvOSoEh9dlpfeLj303wm7ID265rytytTPeyq5U89rWGIlWaauDQSJDjqwqjDh/
	7hm2LIzQ1R2GFCANxs7Jf7dLciEe6cg0kp9ViijoxZ9XhY7ivWRNXVDhieMKO0kykUSYHk+gYPH
	c+OtdciT+8e84pUeVfaeFU9bGmQMciAmMQ/jkKZZdUyxJXQPGIfpXyXfBeg2469hs+3WyrCafRy
	hp7guCwabCZONPtdCa1EGfuz1A==
X-Received: by 2002:a17:90b:3912:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b41c8e171emr40851814a91.12.1796254098895;
        Wed, 02 Dec 2026 15:28:18 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784eab9sm1298145a91.7.2026.12.02.15.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:28:17 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
 <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:28:17 -0800
Message-ID: <7hbj73ntym.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_152821_039936_DD8D6FFB 
X-CRM114-Status: GOOD (  15.52  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Andreas Kemnade <andreas@kemnade.info> writes:

> ti,hwmods is deprecated, and the power management there is working a bit
> different than the one in the ti-sysc way. So if something is changed
> with pm incfluence, it has to be tested on both. To reduce that maintenance
> work, convert to ti-sysc. Also fixes an actual crash with OMAP3 and
> suspend.  That was caused by a commit enabling i2c access in later phases
> of suspend until the noirq phase. But that causes some state expectation
> mismatch between omap_device.c code and the i2c code leading to the
> following:
>
> Unhandled fault: external abort on non-linefetch (0x1028) at 0xfa060004
> [...]
> PC is at omap_i2c_runtime_suspend+0x1c/0xd8
> [...]
> Call trace:
> omap_i2c_runtime_suspend from _od_suspend_noirq+0x44/0xe0
> _od_suspend_noirq from dpm_run_callback+0x4c/0x1f0
> dpm_run_callback from device_suspend_noirq+0x208/0x594
> device_suspend_noirq from dpm_suspend_noirq+0x1c8/0x3a4
> dpm_suspend_noirq from suspend_devices_and_enter+0x10c/0x840
> suspend_devices_and_enter from pm_suspend+0x25c/0x3fc
> pm_suspend from state_store+0x114/0x130
>
> Fixes: 7da7fd7e66ac9 ("i2c: omap: wakeup the controller during suspend() callback")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

I've queued this for v7.6 (after the driver change is merged), but I've
dropped the Fixes: tag locally.  If I keep fixes, it might get
auto-backported to stable, but the driver is not tagged so would not get
backported.

Kevin

