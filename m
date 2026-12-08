Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAD5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMuvYscC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fz1Sp+ph
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=; b=ZMuvYscC0rSNviMg6apKMR3cPp
	5bCmQRl8s1DfE2tu2wJP5YWKkF2ki0ULNfMHU6AzGjDWqENkjMzeNpev1jBCCCT50Be0Z+snvO1T2
	v7tGtchekmlaCQx2gg764UbRiM49SIrm/Ph5uwwjxqUGDWtszwg2Uj3csgOHcEbuiXLUYkfkJbkg9
	Vb2SSW5glOp+OZ0Fkd4Ia/d7sKPxHcUtLxxiIVh3dmINP/IdupfK3EtRa3eSqRaNeltft55xcPT8A
	0GouM13xsD5DTuF2uPmzLaE1+YipVv5bSxQZ1epG1DQKtkqffsumPnHOe2sgP645Gps/ZpVJ729nx
	I+JM2ckA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawEh-00000009Eu2-24eA;
	Tue, 08 Dec 2026 14:32:07 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawEe-00000009Er2-18ZX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:32:06 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so3198294a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740317; x=1797345117; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=Fz1Sp+phczYgX5DOJzRcQy7SjiEkDuy1cdmOwRqkzXlYFpCwdi4zA69NHIuwvZKwjf
         KGHGzQU8yfaVqzSl+2gic4TQ+v/TrJwi9GsSjWa1cqOZZdFo0GJdgftIMCV8tj+6w6FT
         FnfA/QYxHlkl5LYolTFh6Ty1gPycHZtmRsX60RocP5LVMKVOOIS9y1wR9b/rNgHM/h4e
         ecXBJyyFClIU8m3DY3i9yo+MVd4HUqsbandMlbjjg7xLpfw/OlXLBzM9zEUYoj3XxAgu
         0sfbA/kAXQx37W44XjmF0474bijH2NebX7rD3M9pGhkGER47foEg5rBqJ5IzGWvalv+o
         kTMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740317; x=1797345117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=LqVd+7iZ1WL6ORqFLDeVcseE9gGCc2a2y3VFvafDMKbmDKxNBV4jv1SJaClLPNQ/ez
         MufH6XfFQ2VJ3MXCjelWnz6L53BrOWc2JxGT7Psg8ozm7C2j8vxNy/yN2Sss4uc8EgrZ
         PXGqGzXuqGtmW8IFsYF1gDzqAuoepMiMx4h5rpnn7XAejmK/lYBP9IMgvTykBsCus8p5
         HBkN8EPALzD54Z+m9+n5+x8KtsPJo7Q6JKE5ua1ZTeltjrv9anz/C9jVivAPUzmvPbx4
         H4PAAgIBnYTuz4cTMLCBjqTvHwQxLAoqaLuS/PdShc71sGN0GsI5q6V5dWp02FYyqQXy
         wvZQ==
X-Forwarded-Encrypted: i=1; AL+hErE2ZMQX/g9VPoRDPKtf8WZgTbOzbucgE1hxST9J2Gp/25vKmnwzeiSoXOuZ00MB8BQo6Y1k2qZVLviIf012h2Hd@lists.infradead.org
X-Gm-Message-State: AB4q+uFl8jK3HmDcLr0QNrgpARVJrLOf7eGyLug0gCCBLFcT7cGaSn8e
	TO/sETCAsnvkcDqVsITQ0zOJUbj41Zhc2JUH/087QK0PwlbBZPwoSgE+
X-Gm-Gg: AZFdTZdcX+SU1eS+SefvFTST8AZXrqHPDAYJ5V2JySPrHPJDT15NdwEUFQMTW95TkYl
	wuN0Fm7Dphjrm/U3BG+HFx3FZWZEM1TDQPYgRsrYQqv3NrmDY3GBRfSs1aW+0/CicEkEUzssIRZ
	ZR+Di6L8+eSgDPMsqpodHCXUbRy3ve/s0Gyy8t5qxCXUW0MaBS/qxGccjCzNbGKANr/ELoB/VUi
	HiMSZexHGhExlHaobtd2jdr+JblPQFBYBmx8/A3/7+yTBVSR0qtgGWH3meJZoEY5RQchfA6dCXA
	E+kq2eZKs+e2Rnl6oqQKLX14vJ1zmvvhg6B8JuG4ooNIaPDd2vrrKkzWO+TZ8+L971YUOUyIcw9
	BwbyAICQRP9YHSHqE0Rdlsx9m1PgcgzhO75YPuyx39kX5YLEKjh4DjJmNdvgvWe4ddBVaCMHOu8
	smBxYjMAgFCNF27MV79j1v1yXXhqebG4ZeQnDqNrLYpqlOUpvECNQu4RG/9x34DoqJe3mQ5r+h7
	chMUCZWXhisB9Fzpw/j/Didm62akD+XRjwOwWUZItTurV9mtqHzJlpPfgpRG7Z8yzySuUWzyyit
	Os+iI/V2KYLd3l/gvbkRO07vStfGztduFJD8HpCRQ788aVx4sOAxlxn+A6kVKS7bo7xQiH3DBFN
	Y8vYNAS2aTpBMtuVRQtTriGjZhtBPCi0L
X-Received: by 2002:a17:90b:580c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b5e067ebe3mr11079334a91.36.1796740316812;
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-64-96.dynamic-ip.hinet.net. [1.164.64.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm4752667a91.11.2026.12.08.06.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Date: Tue, 8 Dec 2026 22:31:49 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Stefan Wahren <wahrenst@gmx.net>, 
	Saenz Julienne <nsaenz@kernel.org>, Andrea della Porta <andrea.porta@suse.com>, 
	Phil Elwell <phil@raspberrypi.com>, Jonathan Bell <jonathan@raspberrypi.com>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>
Subject: Re: [PATCH 0/4] Add Raspberry Pi's RP1 ADC
Message-ID: <20261208222326.Gc84b@cchengyang.duckdns.org>
References: <20250925000416.2408457-1-svarbanov@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20250925000416.2408457-1-svarbanov@suse.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_063204_630385_2F3FBC78 
X-CRM114-Status: GOOD (  19.81  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stanimir,

On Thu, Sep 25, 2025 at 03:04:12AM +0300, Stanimir Varbanov wrote:
> Hello,
> 
> The following patch-set is adding support for RP1 ADC driver,
> and enable it for RPi5.
> 
> Comments are welcome!
> 
> regards,
> ~Stan

Are you still working on a v2 of this series? If not, would you mind
if I picked it up? I happen to have a RPi 5, and have a v2 that
addresses Guenter's and Conor's comments on v1 and rebases these them,
and I would keep you as the author of the patches.

The v2 also adds a MAINTAINERS entry for the driver and the binding,
with both of us as maintainers. Is that OK with you? If you would
rather not be listed, that's fine too, thanks.

Cheers,
Cheng-Yang
   
> 
> Stanimir Varbanov (4):
>   dt-bindings: Add Raspberry Pi's RP1 ADC
>   hwmon: adc: rp1: Add Raspberry Pi's RP1 ADC driver
>   arm64: dts: rp1: Add Raspberry Pi's RP1 ADC DT node
>   arm64: dts: broadcom: Enable RP1 ADC for RPi5
> 
>  .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  46 +++
>  .../dts/broadcom/bcm2712-rpi-5-b-ovl-rp1.dts  |   8 +
>  .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |   5 +
>  arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   7 +
>  drivers/hwmon/Kconfig                         |  10 +
>  drivers/hwmon/Makefile                        |   1 +
>  drivers/hwmon/rp1-adc.c                       | 301 ++++++++++++++++++
>  7 files changed, 378 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
>  create mode 100644 drivers/hwmon/rp1-adc.c
> 
> -- 
> 2.47.0
> 


