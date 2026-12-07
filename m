Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883A9606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xMbNL5Sd;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AgtGdkui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=; b=xMbNL5Sdt5bBNr
	ywnl1YOgs9zdB3lWWCIoLo3QAe3ABHc/vj/Jp4NjdM4FvY9JE1Qw1vqT9G5cXensyL75sgubk3iHx
	tVaQKctwjUsmXh/wOIwrPp3qiBlC3JDEhJ+vnx+QTlwjtNizjMso8J6OXY6EgPagFXEmAohiKDi+S
	hdqft/8F4/DkRER6vbp1q1kBmgaTTSDiZRhdLhejkbYvtkdbkXThI6NujvQEy5xY7nrpYJHpBsUbG
	Z+sOWtZxYxtF62LDdbxQbdd7pkjrw0t0FQEI7ApC2ICxkhEgXs4QtCZ6tHn6jDvVoF6RR6Ea7N09Q
	d8XbS/aqAc076xYWouDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadHC-00000006rGU-2Fkb;
	Mon, 07 Dec 2026 18:17:26 +0000
Received: from mail-qt1-x864.google.com ([2607:f8b0:4864:20::864])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadH8-00000006rEZ-44RP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:17:25 +0000
Received: by mail-qt1-x864.google.com with SMTP id d75a77b69052e-55e297d7a51so27423101cf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:17:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667441; x=1797272241;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
        b=WBOJ/Ncd/3A4juekTjF+ywcwV6dw4rVcQ5yor7EtWcyZIztr5KTzl4ef4v9XtT8k2r
         ho5JXjgmZbDfPb+WTlZMP34wFbB5Dwn3KEK5jCkUp0s5/0zZifuRPDw2h3GVsBFMKZhY
         esxYgZ0CQnFPE5dNAAurXhOAwvg73QnQUZqyOmsslB1gzfZRDjlDODo0ud2BhDsVl7oa
         m/yALV/Q2QJhoTepb1KL+8+PiG4V3uFUKT91SEciy2M5NnWOBkNtZRZdtUvYkGAffTaw
         q2J/p4LsMlrDqcngefHRZIllNoJupTVTZHtfe6XdfKj8AtfC8ViUlkmJbXcmjgBanHdP
         USaA==
X-Forwarded-Encrypted: i=1; AL+hErH+Ytb09hTJGJhSMS18bt/znL4YGMmpyZt5TAvjdeiFLLZjZzpUUb7a9VG+9cITFmDfSd2dYsgkretrlA2neIKr@lists.infradead.org
X-Gm-Message-State: APuU4Z/cud+57LKBLqKu+PF5iKqkPvU8mXNmUq6x9+J/u28VRpz5taK1
	5py2dXUOBsiiWk7qggOw0ECA6mvr+I1BSOX51rDDgs52W+FMWzhgS31X5FNWhgwZ+RLW+zVSSgX
	3evpqIuP6vtU06kqaL6tTv790jhHB2dfVk0g9sYUkqei7hWA23PGNlVmHKbki99LGnCy887lS6l
	fajtQZe7v8UzL/MjVA7qChoWTyLwtpTCoBkCqUhwnlFd5Hi8ODX9A8rJs3joVgC5K8R3ShK/UFY
	lGPscFKXX6niMJJYNSnupCsQM8HG4h7ChY=
X-Gm-Gg: AZFdTZfgi/Bce2z8gVu7exdr14bM+NTRuzNIE3jDpGZN0xVTmMSEtLo3YgeQbep3kOH
	hgdtSCXZ9kawUQm67IDxrGARntMwQ+042x+b5em8uepLMSGh9VtOhCOndh/QoXjg1ClgliUNkkn
	7loY2iZfEIKzS5e/6L9MGXm4SDYMt7Fao1Djk/HYOxhWyOxvxXoynqATQNKkfXB7ZLpKIgS8trg
	/DKKSRH8h7qnSuIA3nwUDY4Oaa3cw4WvPGDGoCaXm046O4PK3j62R51SjADeYmp3JZtXmqV8t+W
	zNSFD7a6fbzfvYkTkIRtg2+l93GhXXRu+uDDvNRGJ0uxNK03QyAWuAbrM/uyW0FSibxa9Epiggz
	ELJFYMyWoy28qEtNr/dspUM6i0XeNBXwCtqjZMJ5sO/y/0SPBuUPha53/eDHzVBByulbr/UuI4J
	KLQ/+AGdSSW+iaC+J5yZXy34xyOx05eTFQqiNBJka5
X-Received: by 2002:a05:622a:1f88:b0:537:b9f5:4682 with SMTP id d75a77b69052e-55e38d85ddamr148958891cf.61.1796667441420;
        Mon, 07 Dec 2026 10:17:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-921deda54e4sm776316d6.4.2026.12.07.10.17.21
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:17:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so2378670a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667440; x=1797272240; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2k7DJSts7mtPBeXXez4RXfiaIZWJRYd7qbO9IkvMqMo=;
        b=AgtGdkuiRbYymWcAmyodqMJ+CnxIa3ZCHZVQsR7HULCqI581m9W/0tTx5R2Hzp2lq3
         Q/UEhqvmTpxSJ+1ZCvBDgYbM7552kaj0Tm9PWE4drAxaQO6g4h88wdtKlHzKo7kXVFGf
         Lm+ItsGenffntksogyQOYlyvQbWlByw9+6MDk=
X-Forwarded-Encrypted: i=1; AL+hErGghdc0yhlAqLNACPEqGFctiLhgG0QxsgGYkV+I50bq0SNWqwZTyp1WfpvN2iOxbQAwSEVidwF+mvziDpZdx0oz@lists.infradead.org
X-Received: by 2002:a05:6a20:1105:b0:41a:c764:a42c with SMTP id adf61e73a8af0-41ac764a5dbmr171490637.34.1796667439692;
        Mon, 07 Dec 2026 10:17:19 -0800 (PST)
X-Received: by 2002:a05:6a20:1105:b0:41a:c764:a42c with SMTP id adf61e73a8af0-41ac764a5dbmr171460637.34.1796667439085;
        Mon, 07 Dec 2026 10:17:19 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355c744sm5604315a12.8.2026.12.07.10.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:18 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?iso-8859-2?b?TWF0b3W5IEj9Ymw=?= <hyblmatous@gmail.com>,
	=?iso-8859-2?b?S3J5uXRvZiDIZXJu/Q==?= <cleverline1mc@gmail.com>
Subject: Re: [PATCH 3/4] ARM: dts: broadcom: bcm2711: Add DMA to i2s
Date: Mon,  7 Dec 2026 10:17:16 -0800
Message-ID: <20261207181716.768889-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-3-8b134991ba2e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101723_015006_D6B3FBF0 
X-CRM114-Status: GOOD (  13.00  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 27 Nov 2026 16:21:08 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> On BCM2835/6/7, i2s gets its DMA channels from bcm2835-common.dtsi.
> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> added the BCM2711 DMA controller but gave i2s no channels, although the
> binding requires them. The driver has no PIO fallback, so on BCM2711
> i2s fails to create its PCM and no sound card using it can register:
> 
>   bcm2835-i2s fe203000.i2s: Missing dma channel for stream: 0
> 
> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
> the same DREQ numbers.
> 
> Tested on a Raspberry Pi 4 B with simple-audio-card and a dummy S/PDIF
> codec: 48 kHz/S16 and 192 kHz/S32 stereo play without xruns.
> 
> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

