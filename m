Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FFC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r1tpQDXo;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=jWm8X7ix
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=; b=r1tpQDXog+gt6UVZWR2jG4jodI
	TTj/XEN16tg3G+/bHJMOYZJHi3WQZSl8I9HONiyg+lDQHVr6SUn8rVmO7W2EK7u2tDOFPC0DaOk/Q
	OFplxIRfeQOP7Y22Zdv9W0gZKGPsgWJmGto0jagZZlqd7OpaC7YVme29gYzrRmp+bnWbLGyCK/FI9
	+30L8G0DrS0gNSnAS5x9HwcqIIfLq//T9AYT7rhp0gyjZNWZabsPbRmMdErdFPGHPix0TS38y2vYL
	fgQclRP06T5ohdTwyz+uC/WW4GNEIowPhxWSc3/5Q/VejPifJfDpDvST7qsCfxLdmK/av7Fj8ddPR
	urxfr3dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHSq-0000000C5li-24lU;
	Wed, 09 Dec 2026 13:12:08 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHSi-0000000C5k9-3F3y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:12:04 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-70b875f6f1fso801381eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821920; x=1797426720; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=jWm8X7ixhOmfmn2RHdm3+0kpR4b+wThSCH5gDMn1+ERaa7hrfFztTUWoVpzf9CePCt
         3xodHQxKO47Gftz4uRkSelC6PxTvs4xdf6BCgz8NCqJUf/7uCzJ8C3Mlihl3Goc0Anh2
         2IEJY3/51ZApSG8ej3Vg492mRFDS907wRC4192Rp8jgnua9U3RR83Frn08cucmK+Jh1B
         33GgKl8rYAPxbuvGDaeghWkvb9jEBZdASyNOPcdATMePvT8VLGiSvR2jNSkMI//9NFNz
         YKWkwMaCVSkbwuS3jVjj6XVpVEnOZ58bPT83aTiu++3LeotBzAjnNkUhoqs7SpBDvmFV
         PuAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821920; x=1797426720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=jK+wAgOZr/hnXLk2hL+GXFWUfyVXvX++BwSUiTB2zlQ5Hjakggwb2d0LtF/VadAvr0
         bN4EXHKGSTiM8O02368AOMRRZcDteczGGDrqR54wZXLSOrGjZYOMlnFVbGpf6sL9cvyo
         lhnXRhn/1midgAMN4ltQVsCX4ec0QvB/HI/Fo+4zbnW/V2DHuhZ9w3xN96l07hWHugj/
         KMjAKWIrhULWze7QJf/Nzf/s9ur8TKqCHP22ezXW7rouMZsFTG8unz4h8MpjtLore/ba
         pVxp0Jme+OfeLNfttPUzGEzCwS1kJI9v9vb2S1oOs+Q7AcdBMJDg8iISrlZuzEeRswxa
         h7IQ==
X-Forwarded-Encrypted: i=1; AL+hErGaOE22RHssIcrSm4gnNw3jKHLUNE0cF/cRkJtOIQARiJ4MaVJ+OGW21KLNolV/o1jdjLGnMeOkqf4b23QWtuYA@lists.infradead.org
X-Gm-Message-State: APuU4Z83phzflMsA0g1Eea16F2B+dZYXSW6oxAzQw/66Rb1+Vt0fNAD3
	n/vWflZ6MISDGrJDigBgjjnDTdXJ7T7P1vQzhKUa5VrnzEw5rapMlWOiALncluulTYQ=
X-Gm-Gg: AZFdTZcbBUNazOL/Ko8BRFr0f/XU2EpEn5Bg/mpJlezkzdsA2AQqriupdVKvvZF2kFh
	T6rqZjUwtlcNtINl7/MI9kxmdsifFXNwbRR5phKXVgOij4grmYgsI1qpHrYczWOSraH90GlhtkL
	uMGoWnBj67cKzcBbLrlHsvik31ewupaYCmhhrtzGBlneaMxnx7yKytY6fD9bElncEUhXPneWozh
	sLWa6MwgHxxfjRXyCc858H1o6gZ+Y4MYDpgYIjeoDpTNg2EDpiTUmzWXzXXjYDK5bCSyfh94HVb
	A1BpZ9bGCFo04i24vUcYeQmUXv9TAfiVsia3UmIwsUIpHHU8gsj9NyTwH70n9+1RVYupRrUpdd6
	McdnJjZ5ODf2z2KBXb+0tGi0ng3tyCNyzNP/RC6hvi8r/zwYGPMUum9lTwQeBzH71H3XRATVJNJ
	DXfFCxim8JHAd6q7xjt451YNU+Hf0ilq82ajQDxY2Gb+5MtQv47qKNrF/ykevEsUMGymoaeoVMZ
	rDK1qhgQhnYLgeYJZAamEsO/kdYw5uzfvoLhZO0lHBGdSjDzJTRQ6DM2RPSfHTngbWFz0C7jXdV
	MSrTAw8ffTEmMXOJAxIc5rpaZknDq3eCzA1N+CO0Ouyw/neyM54yhUvyI15n2KGhqs4Gw2hC3Pi
	TtVkJYL/KJ9yxbcJ9L2MTu8RpiW6UtB+1LuQGy32OGquVSVvpx2v7EJDxfJqRjLfkUJX0AA==
X-Received: by 2002:a05:6820:619:b0:71a:fb0f:8148 with SMTP id 006d021491bc7-71c29b7f39amr1977502eaf.51.1796821919696;
        Wed, 09 Dec 2026 05:11:59 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ace1038sm2509765eaf.14.2026.12.09.05.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:11:58 -0800 (PST)
Date: Wed, 9 Dec 2026 07:11:53 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Message-ID: <axlTmV9bRZ2UBqN2@mail.minyard.net>
References: <cover.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_051200_826672_A3AB75C3 
X-CRM114-Status: GOOD (  27.06  )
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
Reply-To: corey@minyard.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:23:59PM +0000, William A. Kennington III wrote:
> This series fixes probe, remove, and unbind handling in the BMC-side KCS
> drivers. The problems were found while making it possible to unbind the
> NPCM KCS device at runtime and have the hardware stay quiet afterwards.
> 
> Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
> shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
> failed client add_device() leaves the device on kcs_bmc_devices with
> earlier clients still registered against memory that devres then frees.
> 
> Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
> kcs_bmc_add_device() fails, including the OBE polling timer.
> 
> Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
> KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
> on teardown, and frees the shared IRQ in remove() instead of leaving it
> to devres.
> 
> Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
> frees the client state right after misc_deregister(), which does not
> wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
> across an unbind keeps operating on freed memory. The state is now
> refcounted, and file operations return -ENODEV once the device is gone.

These all look ok to me.  I'm not sure about patch 5.  But I want the
users of this code to comment before I go forward with it.

-corey

> 
> Testing: the series builds with W=1 on arm64 with both device drivers
> and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
> (v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
> npcm7xx-lpc-bpc. On that board we verified:
> - Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
>   unbind/rebind.
> - Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
>   KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
>   KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
>   SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
>   while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
>   activity when the host attempts KCS transfers while unbound.
> - kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
>   signal-interrupted blocking read(), ioctls and close/reopen, unbind
>   while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
>   blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
>   return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
>   and 20 concurrent close()/unbind + rebind race cycles (run both under
>   live host KCS traffic and while quiescent) with zero kernel warnings.
> 
> An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
> board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
> Aspeed hardware would be appreciated.
> 
> Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
> 0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
> syscon regmap range. That predates this series and needs a separate
> devicetree fix.
> 
> William A. Kennington III (5):
>   ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
>   ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
>   ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
>     failure
>   ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
>   ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
> 
>  drivers/char/ipmi/kcs_bmc.c           |  14 ++-
>  drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  drivers/char/ipmi/kcs_bmc_device.h    |   1 +
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
>  5 files changed, 234 insertions(+), 54 deletions(-)
> 
> 
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

