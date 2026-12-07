Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D25606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3CxwiVIe;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FHM1Vfdw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=; b=3CxwiVIeEuinUT
	ZW46R5cuoQzjlGjszjp9R80Az7j3tPTQaifd8BNRFmonvDQm8qjcXPGuwn4nfjzinME/f0WVdnvwy
	M4JWpcCsZlkSA8BHHwKtQSPaWZMZQHlKZirvlChhgYVDw3SntwLhlDRpJCuXG4yM/lWEfxW1PkOp6
	P2Il2WIJOKo5DJKwfnAjbhEvwQKPo3VlfWw8hPMqYs09bv+9r2mQO8HPUY1hnyMS4UjfsV7bQ+8G+
	mDNuRgXSSqgcaGWKmy2RlaPjjgyujIQXqvH1BWzdTpbY+bTfSjfLncY5QD/bJOtLX2OLnk8ezt8bD
	RuG40iwYymUOVpGkEXSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadGj-00000006r6u-0nU9;
	Mon, 07 Dec 2026 18:16:57 +0000
Received: from mail-pl1-x661.google.com ([2607:f8b0:4864:20::661])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadGg-00000006r69-0nKR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:16:55 +0000
Received: by mail-pl1-x661.google.com with SMTP id d9443c01a7336-2f04fab527eso32904255ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:16:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667413; x=1797272213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
        b=fPzyrCqJxcA+uTwWD9lOigsnxz4BSJqbznPGMAvqs7a3v1fbDxJk8Wc7EdZVIhptKZ
         j+m6bmwj34QTJ2c56BJbqpbKrIgA9O7zWt5H55FgFk1ZFDKecmbmtrItWK7z4JFdjwK/
         tF/Z1fOWj3xeAybJA+jXjPlDVDNXH74QhovvOFwwx0Lvq+TM3b/sLSjScpzU96KNmU86
         qD7DNgKNs8VrJV2UW7iqDsuhfhyA0AHHCXVOu0UU2MgBpmpMo7XXdCGmUNHVK2VUG2Vg
         lrB6Shp02ReTK6xJg5QeUgvG1lKNGW/TZtwoi4M515dAip4TrPrFMHVgdFIZNPIgqU/X
         OGCg==
X-Forwarded-Encrypted: i=1; AL+hErEInqDukhI9GwBVQtOT97pOh6/gZc7PM27NW77ORxKhfwZoqKVSWN2+E5Xm3ts4fRe7+P4NNIOkPBQDaVV1m2p8@lists.infradead.org
X-Gm-Message-State: AB4q+uFtZr4BM87aCzXqmEKROXMyuTjy2kpMFNchUz9PvN/9HIyVWxM9
	0x6XCUrKtzJ15amebmEm1JJxsrjFZQqt1tKQzvRW3DaK8sTlcXj5qbWD8ds/YYS45xcp87W7RQw
	y6O43XWc3x0cbJE2NFC6G9Hp9+5NF5D1UoLyD56LU+yG/R87ypqaqWlJ0cdA9SdNcyH5EBEAIFW
	0u3AbOgdknJrBzUMqqq5qoOiu3wfGn90/ZpMF5gsADHRbMEc9IaLiL7zkJezt9pXPzMdUvHfADs
	kqdqTY+VVcPyY4KmacICPqBMOezsUZVyEw=
X-Gm-Gg: AZFdTZdV/tWvltb877UGzxKynaj6oyEj5VDU4vq0eE7bvURzUSbYm7S/GcESnNTEh21
	VyCM0LhQcJM/Glp4W78WBRCdlHyv0TcFGEYAlD0WZZ3+YHBhGc2PqpJkWJk+ndRMicYvhrge3Y0
	VlY8c1b/ih2UsfTucDDYivpsQQ96Bau6pgO9JRoM7jxeuZ8M0n9KHEh/n+EJMVde5kQbtcJkZRs
	P8Wb9pEurU5xYO/a8XfXvKBoyQuUm7YvaSi5zj0K3x/gL3HXm3675VWIcq4bdnfpKxS2+v7HLPN
	mL6cGJoYG1y0ZsbMN44e8WfseOshYJHJ39+MSTU67MBnjnMjjZImDADxZpd7HpA0NPwKAXkWOfG
	D7ULAv+hxJVAnbstvAOjJXp6Q4oKP+zOXNRfDg6YqrirCkdkEUy410/casdTcXZAeM0Jhoati7J
	vDLgoqB09Hd+IlEFjzWS8mcHNEAwOwQ4Uz3g41kgDF
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr10227358a91.40.1796667413136;
        Mon, 07 Dec 2026 10:16:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd266bcsm153642a91.3.2026.12.07.10.16.52
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:16:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5193205a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667411; x=1797272211; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6u3qpc1fyRB6GgtoP0eI9BUhzCo5MnRr/pGRGvsqvbU=;
        b=FHM1VfdwwiNg3xU+fZewkzndUZxRuALOXv3BRy7Xg0Yjp5nt6ixnvkNQTYZS+99chA
         ff2deP1kLFfHB6+HpIcxgbGYskAOhjSyzcPkIQyjLinCx9bEOtoXEESEkeiSSHSGT7hT
         acFu14v8AaWrpsBdLxcNMCmOz2WY1uoteJMeo=
X-Forwarded-Encrypted: i=1; AL+hErFErK+W2aYdKz3bM+6+SC0JN1jySxKfizPZJcM3lUm+LzKunc0xFU++3AxUYNIZw3wzHYDSHXl2VqIKeopAL4s9@lists.infradead.org
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11227355a91.25.1796667411232;
        Mon, 07 Dec 2026 10:16:51 -0800 (PST)
X-Received: by 2002:a17:90b:5403:b0:3b4:10c3:c1b6 with SMTP id 98e67ed59e1d1-3b5e0651871mr11227321a91.25.1796667410754;
        Mon, 07 Dec 2026 10:16:50 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm372988a91.3.2026.12.07.10.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:50 -0800 (PST)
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
Subject: Re: [PATCH 1/4] spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names
Date: Mon,  7 Dec 2026 10:16:48 -0800
Message-ID: <20261207181648.768692-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com> <20261127-bcm2835-spi-dma-v1-1-8b134991ba2e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101654_233598_6AC83766 
X-CRM114-Status: GOOD (  13.36  )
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

On Fri, 27 Nov 2026 16:21:06 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
> From: Kryštof Černý <cleverline1mc@gmail.com>
> 
> The driver requests optional "tx" and "rx" DMA channels, and
> bcm2835-common.dtsi has set them on the SPI node since commit
> cbbe88333062 ("ARM: bcm283x: Enable DMA support for SPI controller"),
> but the schema from the conversion to dtschema does not allow them.
> dtbs_check is silent only because no in-tree board enables the node;
> with spi0 enabled on a BCM2837 board it reports:
> 
>   spi@7e204000 (brcm,bcm2835-spi): Unevaluated properties are not allowed ('dma-names', 'dmas' were unexpected)
> 
> Document both properties.
> 
> Fixes: 85ce0dc28ffd ("spi: dt-bindings: brcm,bcm2835-spi: convert to dtschema")
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

