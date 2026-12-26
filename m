Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116F5606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 14:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyrG2Na0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MndOGl2s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=; b=WyrG2Na0qHvJ4c
	ytObsITIno3TL1Di1ORhw1OMP9SRhXXmGTWd82SMxU2g4ARdGJ+MQeht1uZ/BI0nGYTE53zUv+1I4
	0vrdajU6sY49rJ13EnvMOHfS2DQGM+EhVnQpB7IBUnfYrixUY1gGApmGBWVRjvkfVdra26LkgH07j
	4xQqT5u+h07j3Yp0+AdQMUE3l9SkKYvs5B8bETCxgqOfw1DoxXR3+OC/c3Ob6DBHzEiEdBgPeRn4P
	Yh4ApWtxiBVqCB9erSZCWUrug3iWmUWq2VtDGHWEDRUraacuwseUeSV42+zQgYuj0nVumHfq8HZrt
	euCScYKI5+DjZyEbkDhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSaI-0000000HVRD-29Rt;
	Sat, 26 Dec 2026 14:17:23 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSa9-0000000HVQI-25m3
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 14:17:17 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so14344511fa.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 06:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294630; x=1798899430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=MndOGl2sSSMhs1Y09c2v8RqHI85nbqxwjMsZqoIB7nvhuJr+3y3RlEwHlddsOkeati
         cMRnHHvbQB62g4lRt3/n+pRxMhc+OuomHEIpR7IZxOnWDMtRMvIGU5qO359cj1gjLGDL
         2WJpdDMSgY9zYNZqHC3nIIIO2EIn7iiWE/LVJMSSaRI1K9lJAPfzBJ0zB9dZrXkY2xYt
         x5v2tdsrUobgsEfRFXTB5fA0DVYm5Ysjopv3879lYs0jC3cBjRzxHNgCbDHG2brC0Ggj
         Qxcm0MzOWHEsSqWWDb11DjuR/UQeqO5TbKdi0G4s7j88NvIlKZi3srPXuDj4tvYWAkph
         3CHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294630; x=1798899430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=uOC5TZsIWSux0atdc9YeRHND/ashEQPsxTcpiJgW++hHkG5p2xFQz2cSCUQ2+CPOmU
         at5RlTPXe6xkeGxOwzgQpmAk8zWc/2QB9QaBG8kCB1zdwI72St95XxHSPoAMQVHj+XYC
         33Nns4yNYjfDPP3yyxN73p4CpmoTXzxm4MP1hxC7TVVyXI6evD5IF/J/3a6kqGE5mbo7
         1CIHVAI8ChFMjd+oGYQvvdL2v4pNKXihxexU8vqCcj9+JNDOT0/TyIxdCT23/CFgpMg7
         yQbUQoqDm3PgTae83baY/VKRPCW4e/uD6qpW1FH7EnnPrxb8yu22yxa0CHkTdgYuaWGK
         ubNw==
X-Forwarded-Encrypted: i=1; AL+hErGbPqqACG+rpsh9+1acQy39iyktoOz6Pr1C/Rn2Fkk6fMYHLpv7Yn1GsedTK3v3jplNjLuo/c6ofWoRKDR8LtMh@lists.infradead.org
X-Gm-Message-State: AB4q+uG49xTGb7UuOn5ULF8MHgdqKQzQ0CVPD7koy1nacChDhG/LDTx7
	PCudF2twi3a2Ik4iKkTKEjaH6TRHWJgC93zNCay1+p+RSUs7Ydnj0fwk
X-Gm-Gg: AZFdTZdUADFx85pc71FW0I4VoowDUBtjdzRRUjSH10+wtT28kfVcOEJr23FgDZarXCC
	sAjHSiQ6RqFHAlsEphKmA67As5b78+ggxXMxM63Uw7BjprqalesMDSaXgE0xi5kn/YakjKPJ0GQ
	GiuPHCIPuVncQt38bpkh846qY1WWlmqSIccfoOwiURfCVfMIBw00MtQh/wAQ9pb5zVHtuHrzSPZ
	BpYlraqiub2KUqBVQm3gqmISAaFWMW1CHnUl7xvfscN5i5I6QBAW+HofwM92VnvhTrt0CFzkI8W
	lKgHYXtxofjH1gWG9XmAeaA3epkdhcSsr4A6OYM+FoKii+WbC1T5OSK0RAiG17x1fN43xMVy7ps
	Hp4Yfy1JDaDYheK/NUR7UWvYuaMj4/r9C02aPSJOi7J9T4trD0q3i0B7I2QGcnoPRro9puJyTGH
	p/1PMbWqc4tqHORdY8Yc8F+eH7xtcGIRK2kYp6p3+hK3A5iR7HbdgV79Gi/rmhwS6FOVDxlR7yD
	l6iyJadUI4jfrGUMafJ4AJ32eAi19Bx0+05R/i+j7GyJcdCv0NexN5obZBTQElW9nlZBKXshsxy
	E24J0DJjmb6vZrqx25DR0rAhiZ3VelT38YHohuEwUwgQlt38A8KoWZhbr/6oOZ5HXg==
X-Received: by 2002:a05:651c:a336:b0:3b0:22b1:5f63 with SMTP id 38308e7fff4ca-3c253b5a0b4mr31879561fa.14.1798294630008;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm49838281fa.34.2026.12.26.06.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:08 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 16:17:04 +0200
Message-ID: <20261226141704.24464-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_061713_582008_8BC38F63 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan, Uwe,

On Sat, 26 Dec 2026 09:44:33 +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

I don't have a Pi 5 either, but I tested both on a CM5, which also has
the D0 stepping: stock bootloader 2025/11/27, next-20261211, and a draft
CM5 dtb whose root compatible ends in "brcm,bcm2712-d0", like
bcm2712-d-rpi-5-b.dts.

- os_check enabled (the default): the kernel didn't start, and the
  board needed a power cycle, in all three tries. I had no serial
  console, so I don't have the bootloader's messages.
- os_check=0 in config.txt: boots.
- "brcm,bcm2712" added after "brcm,bcm2712-d0", os_check enabled:
  boots. Nothing else in the dtb changed.

Phil confirmed that os_check looks for "brcm,bcm2712" [2]. Andre wrote
that mainline U-Boot picks its memory map by the same string [3]: in
U-Boot master, rpi_update_mem_map() in arch/arm/mach-bcm283x/init.c
matches only "brcm,bcm2712" for the BCM2712 and otherwise keeps its
default bcm283x map.

[2] https://lore.kernel.org/r/CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com
[3] https://lore.kernel.org/r/228b6779-9262-4b73-9864-d887da78fd0e@arm.com

Best regards,
Artem

