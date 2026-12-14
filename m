Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C9F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uENYRf2x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJtZwtks
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oXZ0RgncPttyryz4c4IvGD1JRxJxJw74ldo4/Uf5M4M=; b=uENYRf2x9TUcaU
	huZb6wvZYjP5ghJ78uwqtAuDxrSHDKSdazMMlCyW9Wbv5E8k8gCSBJaCGv93ZUInXMShmo2BhQN0g
	ML9JyBhsJBPT7j66Zp9VMGADbBEHccmtNop4aXc0suSvONdhJQ5LoHbgJPvZXEjXtpkgW63Ywp4E6
	c7kJ4QdBVQs9+ms4NOX+6vNql7CAkpWzk5FJJaBT6fPnrq13TegyXTJLSIJ6qOVmwM683yCq6pijh
	hFq2wYeEhUU0rtRq5izZiPZS839zqFE+HXByoKiMCiHnJZxhj8FUITYWdbXE98HiGoYDsZSMWeUBb
	7vwoc0QGTfqUsNqnv66A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3XM-000000079F1-0NTQ;
	Mon, 14 Dec 2026 10:44:08 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3XI-000000079Dt-3LSj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:44:06 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c344258d79so2560254e87.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797245043; x=1797849843; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXZ0RgncPttyryz4c4IvGD1JRxJxJw74ldo4/Uf5M4M=;
        b=OJtZwtksF3WEUiZ+pZtZfa2ltMET2TBaOOfPb+5qnuH+OovxrrBnPkRNwtdDFVtH3H
         MIPEW1GDquiW5NxHA+MHNl/Lg0aYjM+l3lzUpv4PlI4qNOfTIARLKf6x/nCBZFaUEcGF
         wADC1nHV0Au3ZbiBOoBr5dHOSIQVoAE2Bwyh7VTjYU8wEeb2GSWqAIQqT25pqDxFtPXS
         EfkDYLsLzmEGbsGbx+CWVvdUGUNwpeV6n4HGaqME7f71iFI4bbia2Z8fhpNczmGGUOym
         Wwy4jdLTyQhyaF/Lelpp+efVzQxkWM2saykg7fRbuTJugM96dNyo9BlJ3FYVXP6VLgoJ
         gbvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245043; x=1797849843;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXZ0RgncPttyryz4c4IvGD1JRxJxJw74ldo4/Uf5M4M=;
        b=o6/PtBB6kTPCyD/eV3dJSH/1kauUG0ass03fwH7YMszq/TR0zGu8k1TYea2GprQrPS
         mIys/mL02WXKSkmyqqyfFgH/hZRNuTS+3uhUuCTg9TlnIRLKAvdvrrTdAXRIFaF4QPdc
         qF3t6hcMjT8XVxZZKEX7QsgbDv+hlTbYZmvSLd5y7NabnrlfXQ3FmVaas10Wu3l0yIPr
         eKfIUHkTJ3pv3NMz7qY+74dE0rBX2RszlBPC6GG9R33ADC4NrvJp8BuWJryM5sla6t/T
         u1lYmU7qGjv2U8n7fXWICwSmcr+voX2mks1Is9QrQLxK5vBnyv3teF/KFsBp7rYIeHVF
         Zn/w==
X-Forwarded-Encrypted: i=1; AL+hErGo3dawxVcc3ShZUJD2tJtDSQYfVCRyJMA12yvJlTCak0dAdR7OqywXZ6+Aq/Dke0gd8J4ls+H9P1D4HcTmgM2J@lists.infradead.org
X-Gm-Message-State: AB4q+uGbYd4Yw6fwpfjLtQcDPB6IbexgYmMKsPYtnctMIjb1OZGxjZcn
	aXqjnbliK/brBRco5o2wiJ1HHvTqplYm7EC0Gig0OyRrvs6OceeS1IVn
X-Gm-Gg: AZFdTZfuNOdqr+umB5QruD1kWu1qZT+IGZbqLYma/DszLcyg4qmV0DESqPDNbUEddPz
	+yEXv/rZZgBVM9LP8d6b4OUXtrVZQ7uqvoPUabR1yGiklbzrUy0BSCccqFLYED1To9EcdpASBWf
	ti1VvaekqidG0OKjusJ10vQvj5t1ooAKpqiFeMGrhCZBKybmDI0cz2btsj2PiZHpeMtpcrK8Cy9
	gvatVmj49IhjtmKT4KTSiatdivCZDbazzptCagJxAbOGbbgKl3Nur7mDO/jvevHjPkEj99s5oZ0
	9xVgzge4Hd2omrbvl2MQEcFDw3Cu1A3AIRv/mckXQYG4XCKhT6+6RK002J4PEYVjRiM8+tAKwYx
	cQ1d1pCsjEo3fdPb70MmHODIvU1t4XAVpCAAaMwrwskk/skBQ6QLzqG3qR820rbLZow/bDmlqJW
	zg0HdrQ0b8XiAp0lL7BdcFIMIEcXH5YjymYixTM4kX9boJaeIGXU3P61KY5KhjYD+hGn4JRIWfB
	z+UF5tNoZWM+H5awCHFiQFgZSLr7LrpyNE2Ugo3MYBi68aQuyYDIj/pPJyn2jrgH4HmDZnAb3Hi
	QlaFExXohzgNPKBPKJHyv4OONTjbSHbyINECkq+JrDU=
X-Received: by 2002:a05:6512:a8e:b0:5c1:5988:d223 with SMTP id 2adb3069b0e04-5c512797f47mr1414646e87.14.1797245042637;
        Mon, 14 Dec 2026 02:44:02 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a5672sm11337901fa.23.2026.12.14.02.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:44:00 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Peter Robinson <pbrobinson@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Mon, 14 Dec 2026 12:43:58 +0200
Message-ID: <20261214104358.138226-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214102017.132957-1-artemmartus2012@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024404_852093_B4988ADD 
X-CRM114-Status: GOOD (  13.33  )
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

Hi Peter,

On Mon, 14 Dec 2026 12:20:17 +0200, I wrote:
> - The stock firmware (bootloader 2025/11/27) didn't start the kernel
>   with my CM5 dtb until I set os_check=0 in config.txt. I haven't
>   checked whether the 5B and 500 dtbs are affected too.

It looks like the check wants "brcm,bcm2712" in the root compatible.
With os_check enabled, my CM5 dtb boots once "brcm,bcm2712" is added
after "brcm,bcm2712-d0", and nothing else in the dtb changed. Without
it the board doesn't come up and needs a power cycle. The vendor DT on
this CM5 (D0) has "brcm,bcm2712" as its only SoC compatible.

The D0 5B and 500 dtbs in this series also end in "brcm,bcm2712-d0"
alone, so I expect the stock firmware to refuse them in the same way,
but I don't have those boards to check.

The binding doesn't allow "brcm,bcm2712" after "brcm,bcm2712-d0" at
the moment. In next-20261211 the only kernel code that matches
"brcm,bcm2712" but not "brcm,bcm2712-d0" is the broken EL2 virtual
timer workaround in arm_arch_timer.c. My CM5 doesn't reach it with or
without the extra string, because bcm2712.dtsi doesn't describe the
EL2 virtual timer interrupt.

Dave, Phil: is the firmware meant to require "brcm,bcm2712" on D0
boards? If so, should the mainline D0 dts files list it as a fallback,
or is os_check=0 the intended setting for them?

Best regards,
Artem

