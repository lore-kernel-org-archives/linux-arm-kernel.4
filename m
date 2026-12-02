Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FFA606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHnax7l4;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GpRgsSH2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=; b=bHnax7l4YUfdVS
	SVZNKXOmhOPP6wbY+xubui/aQtOv+DtjX01HQgkcwNnNo8nr2jyAQtHVhvvmI6kFyWkjSMRE3fUKv
	Z/ApQFrEa1SgvbXcDRbqtXOFxqCOPbbDA8I7/Kz8gX2SsTfWEcVitiaCxc6UOHQhDmv41hfmZmS4V
	CMFPHlSepkYiUiM8Q8xjMR9soO/Tyl1iyvGeFVHOkyuwr9r4YrsX7o1lsLEMghUcppff24FKnOoXw
	2HrYfFubHZ5WBnh/R0QW6Y36if+uTza6nyvTKcFejbTm8DpWJ0VV5gZtML9ku3rScovVF/6nDO15/
	ZK6TxqDT3ZhGRNe/jRog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZs-0000000AH9e-1SIX;
	Wed, 02 Dec 2026 05:08:24 +0000
Received: from mail-ua1-x961.google.com ([2607:f8b0:4864:20::961])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZp-0000000AH7g-1EKc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:08:23 +0000
Received: by mail-ua1-x961.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so3314641241.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:08:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188100; x=1796792900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
        b=A10yk6FtOkER/yzqzkmpt8KPahw84sTVSa9mD1saOxuu6HdOtIaBHP+vinIRkAqdrF
         kWNyuuRpTxpav3pCZZFGEioD2Bly+6AeHtMTtu/7ygfcVJH1AJFjNDXDO+6RLAYxmdHf
         QUQUMA6xdNN3V38Mj+brY/W2EJV8J0WMa9DHCPJ/476edXYPb2cyyjTFqeBlZlGjIJz7
         5RifkFoUo1HGFaAamm4xIwSWx2yBdRZ3v/SCVSgEoYgYxoIayf1B+mfgjbqyRt3qjGu1
         1CUh6DgmGOJibk5e10k8Z0sgt3v8xSoULxof/UmTlk8/rk5gDrFEYg7RhQlm1GleYy6x
         lnmw==
X-Forwarded-Encrypted: i=1; AL+hErFVU/xTB5GNYjNQrUBPzkouai4iuuYoeeMNxOtOeQOOXMwyEuK0POOVEnOvws7ADxccUuT87UszY472y7IJjBNU@lists.infradead.org
X-Gm-Message-State: APuU4Z/Se8EOH2duO6hHebPQDZ6EsEGxBUR3Jv0M8EvXoGHo+MgIvKPO
	f3agdnEkM4KT+pNF8fEdH4p7tJn7Dfbrf3GvEF5ZXQvD6ePo7JneJypAqa7Tpj46d76A0kJHEx7
	fvD2POVzIt09ucl2iB7P36vx3tUwetdvNp3Y83R9rNtGN87SHdpoPWd+NU2IGH77k+4bRK+aDHT
	UNKSr888puuOlSf3x+5uJfekvb/QbO9llGt9XyC6cLxhF5J1pLw9D/37dDlz1CYVmgZ4ZvppbhI
	RI2A8oi6HFVr/WDAeDTwKnN3HcCT8eGiEA=
X-Gm-Gg: AZFdTZd6AvNOXe7z8JmuFwbCGhaoEwygA3ovldDiCOwKIUVBsrV9SeCbn4w+22gcOEO
	XkC/G5IE3LCGSFFdF6RvVOvIi30WkyTp0qU/mZ4xgGa7Ak1PTjFlrCT1JZD2vt6dELfuFts8A26
	sh30bPXdUC2p3UHGrd+9EJbOVGXtbdBMC9NXjp12mEOHYSGhtvr/adXx7OssPzetS7vEbjpQNfr
	SHzndqvZG+1a0yS4YvgRE7xmjEj5eGBMLISI9iVTEwJaA3VilpaH13TCBUdxTXdczGytMuuVWGQ
	9D2HfBHuHTaWVAb+dx1dnY8YTZvzKwcmvhh0FEyR6BhejGiCQXN7LfPAvBpK2/zezakdD8zSx2h
	i8eFCXX5v0SAmRQR9zku+6jXERATBdFqvfVnAaHhTBp7+l6nf5RYcHsjtk1MTx4YC/PXIQ4A218
	LKIglnG5nt9FI7aJgYVzyNSlFYgZOGFdPeDiRupkDT
X-Received: by 2002:a05:6102:688c:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7d72b36164amr23191881137.5.1796188099672;
        Tue, 01 Dec 2026 21:08:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e0fe353sm2889173241.6.2026.12.01.21.08.19
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:08:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5616545a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796188098; x=1796792898; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwEhBo9c1Pu+0s2JRHqzCzoprd3LZZO5jmIKqvGIdYE=;
        b=GpRgsSH25Cho7EMmRBUOstEeS0H5qYmEV7gm4syrtpuiLPjSxKJwz23zOEIEOZNt/F
         Lh5lvGYCyBVor4o0KZz1r/0NZe7mrFpfKTiFANEgoJHkAR1R5JxonLJT+AmnTnK+hNAZ
         aOhPBUq+CRUs5RvWcK+SYHG2/LjEtXNwgMD7g=
X-Forwarded-Encrypted: i=1; AL+hErGuV+rGAuYLzlpMnapbMzAbgIbxJMklrbi3oKQ7CUbp4k+bBHYp4SAtQINYKd6cD7qwwrPIUjq9zgkVSNRG9L6J@lists.infradead.org
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr43022927a91.4.1796188098311;
        Tue, 01 Dec 2026 21:08:18 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id 98e67ed59e1d1-3b41c7c7a57mr43022873a91.4.1796188097796;
        Tue, 01 Dec 2026 21:08:17 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm60546372a91.3.2026.12.01.21.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:08:17 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Artem Novak <artem122novak@gmail.com>,
	florian.fainelli@broadcom.com
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	robh@kernel.org
Subject: Re: [PATCH v2 2/2] ARM: dts: bcm2835: replace deprecated LED fragment on Raspberry Pi Model B
Date: Tue,  1 Dec 2026 21:08:15 -0800
Message-ID: <20261202050815.4066105-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122101759.206056-3-artem122novak@gmail.com>
References: <20261122095225.200916-1-artem122novak@gmail.com> <20261122101759.206056-1-artem122novak@gmail.com> <20261122101759.206056-3-artem122novak@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210821_369365_F11FF839 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Sun, 22 Nov 2026 04:17:59 -0600, Artem Novak <artem122novak@gmail.com> wrote:
> Preserve the leds and led_act labels when replacing the deprecated
> LED fragment with a board-local gpio-leds node.
> 
> These labels are exported as device tree symbols and may be referenced
> by overlays.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

