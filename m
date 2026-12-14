Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5D4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jjqEGkh8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8qwXlBp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=; b=jjqEGkh8MNrUAb
	cIByyTvjRxfiXG5V+Ewoe9ptZo2S0Ytp199Udi3e0KOeVblZM3PR1D0QGIAPOm+NX8FTb1VMh9O3M
	MjC9HTyfRSWS/EYURXxqI9nh6aNF9ALI6zutFmlpoYG5PzB8HiHf5IoeUeCK+zILcmD2N/l+uAV1I
	b7MmmmFg8qj07qWpzauKcGiXJ8iY2S7TsEd01/qXDpP5uqD3fsAZDBc02ENe8aWT3Tk8nM2Rufu3Z
	7OIpmmwDh/1LRs/SmL5vOa/0FhAaSvuO3G1dyPq9utmTLhDlGqOHYaYVGVKSMJZ1YG3/oWMWWnR2u
	Qq2SPU+gvrPf5qVbh7Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3VD-000000078kL-27Qi;
	Mon, 14 Dec 2026 10:41:55 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3V9-000000078ja-3pSw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:41:53 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so2671118a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244910; x=1797849710; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=c8qwXlBpoeUtnul9pDA76O+8qJ8mUMjnjfoMDIDdxYANu404ZCpdYnGoLyL7SBOUqV
         HbOxZS+6mXUJJPD2gsWXMJaBdglbuU9vrH9n9O7q7ipp6ToAXcVB3xeOTYX6/UTKq1Cs
         lxpswDgQXF9JB/QXP4v07UXwIhJUnlvTCxqVzdLlWrPwZnYbnudZWeEGPqz949oFcPQ2
         m+xWKu4+n9jLSplWe3oAZGfe87j6fpt8aBPVg2SDhbyD+T/38h1KKQLij1DsxLLFm08g
         fsrOIChROW1cTkRtbq7OxPRjypC7yuu25sYfYBWv86bQsRId2Uwzub63l9k2j3Y0/exs
         zg4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244910; x=1797849710;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=iPDleK95tAphgXXTmBubJe6JwDaOKgE74fUT48+qjkCI9YboUrpSMP99Jhj2yb0+NF
         o8Rai+IZ9L5CMG1UgkpbppA91RdywOUTi0fG7YZFw9pdyn+htwUOVVk8TYKO8KfWm13d
         nqDaBI17fpcMVHXZ5bgqwOJoh73RVXCLmOMPvUfpdPJFdgdbF3fsq9th7s1psFxyTujp
         q4knPaI6PGaBPB+ilCsXoakAGL2No6wk84wUqeidXSTr7fNt9Eg3FL30eNqdZ/cB1k4j
         wwb9KLdXhtLBFTmH/yMYobmFjC7x2M9riGF8/ea9FEzN09YuwFavOuYTAIDHvVosSI/K
         VJqA==
X-Forwarded-Encrypted: i=1; AL+hErFhZVSl+P/nzusINlzDaCepeErKTBI0RCrTOzuiZ3acJqrwmyfqGP2XONziR9uQxxAhjNDELd43rNn60vvJvjIn@lists.infradead.org
X-Gm-Message-State: AB4q+uFb9MBDO51js+oDdaKte/OBllKYbXpCjxsR8+Q19bA9dlq3EPJZ
	a8SrVm1uzsE8iYuGw8UnVZDD/QZ5neXyZfuHfK4hjiFpiIvMuLqs7lNX
X-Gm-Gg: AZFdTZfjpN54vQIbut6UlxoJ+jtm0SIUEppEa+9NdjJf/aKkNDjCb2rop+EMAPTwarN
	VCvSG8Z+wCeufPscZ7e8NvBTr9OKX3HtbsE4nqhLr+lteX1c9fRSNl+YWZHDj3kpXPaSKtS4TFV
	VlKxxP0VRUweACaotHq9bP2pldAazeuOYugGbA7SzUbtGrIdfu8h+T9gC77Ja73nHjA6ztKCoK5
	3jRjyiUx+3CFLUyXh1kbGn1GPlX8SVfr/lzCIQjReMaO6x/+32tkunBCgw654/EBjWK5Y9SELh4
	lEHIRKCs04rPNwuPfVl4sk4w5eBDmeuMJOCl3lxsrXHUi2Q5JRbZudeFo7OYmf5MNDQ0unvE8zU
	oEOakDY/6fbVxGbq7wlu/FQWSdeXaoNp+UTmNEA9bI0YEv6Eb1Yl+bo/BBI6GOC0Za8n5pJkKaL
	AlOrgTtwoJ85RPQemeAKrj40lMe+6P7HKd++wCOQMk8iwcoFeduKF54vA0sznaiYFu2r5l1ct9W
	qBeJCxqPN+nF4t4JR8hnu7k9cnO3G2/f7aYPaBMTbqlhSf+mpOM8lvmhDDOt86SgqLgBcXLw/wA
	7l/Clh5Rza3vs6iBsdFJis/s3igNwZE0/Dm7rFDhxD2wAVWI2A==
X-Received: by 2002:a05:6402:d0b:b0:6b7:9ced:824 with SMTP id 4fb4d7f45d1cf-6c3c5ed295fmr2814000a12.26.1797244909291;
        Mon, 14 Dec 2026 02:41:49 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c71ce25a8fsm87805a12.37.2026.12.14.02.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:48 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: Jie Feng <hjf3108@gmail.com>,
	anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 11:41:48 +0100
Message-ID: <20261214104148.2958113-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora> <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024151_993163_F032B541 
X-CRM114-Status: GOOD (  18.27  )
X-Spam-Score: -1.9 (-)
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alessio,

(Cc Jie, see the b67 question at the end.)

On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> From insmod wl to wl up with bss out, some rounds of perical, and wl
> down.

Ok.

> https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
>
> Probably need some adapting for kernel 4.1, because I did it for kernel
> 4.4, but I can help you.

Thanks, I will try the ARM build. What I see in the vendor 4.1 config
for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
through /dev/mem, but the module can read it from the kernel itself
and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
A32 emulator should fit. The d11 cores are not behind PCI, both slices
sit on an embedded backplane, so I will use win_phys= with the two
slice windows. I will report back when the self-test passes.

> Not enough, I need to recreate a virtual chip that wl can drive.

Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
ucode). Would you model the SoC like your bcm4708 machine, or put the
cores behind a fake PCI device? And does the PSM interpreter already
handle the rev 130 ucode?

> Which kind of secrets your nvram contains? I plant all values on the
> fake router board for wl to read them.

MAC addresses, the WPS PIN, the admin password and the old SSIDs with
passphrases. I will replace these with dummy values and send you the
rest as it is, off-list.

> Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> initial AX support, using some of the tools I described.

I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
similar" you wrote about? On which board did you test it, and how does
it work today?

Upstream will not take two drivers for the same core, and I do not
want to compete with you. I would prefer to work on one driver
together. I can test b67 on my RT-AX56U and compare with brcmax, if
you tell me where the b67-bcma tree is. Then we can see what to keep
from each.

Thanks,
Wadim

