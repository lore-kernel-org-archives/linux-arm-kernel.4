Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E938606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 23:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iv0p/8qs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HoOTj6X6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=; b=Iv0p/8qsMfuy+g
	ctqBCo1W7icVRpQmYgzBHASNDPejNEsr9tDIC5JVawijozgKMf8kiXtZ3Dw9jBTi/ENCRVw9fuaQx
	gsmTd9x+HS2dnISG+QVjG0ToNC79YlRpK1n6lL7BFSBvXlAGOWI1rUvxX7XhnSrt5mpJgbLc8Wl7N
	aehCIMaTd9zCDt4La3fd6izMyJJnbX+tsB6FAy3JGQ/5HRgE2CuHDAd3zsT6EcXxi19Pn6BZocX+T
	suEgKaZ//Hgzx3HDPnzQSuN9zox6pxsoXerYVXcozeNPfxnA3F9bbxLWT9rjkRoHxxm44/53XfpLN
	4lJoaS5RZNOrQcTqr0jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBDX-000000065kv-0zV9;
	Mon, 30 Nov 2026 23:55:31 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBDU-000000065kI-1ee4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 23:55:29 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-862b3a39d0dso5230686a34.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 15:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082925; x=1796687725; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=HoOTj6X6rF+rHhDRFYvRRvZFTxEGpqbr6aoU8qtir4DQfhdmoe512moxcmw7GFOKS6
         PuOi3FCy+h61apDAful/UbIGil59EAFCsUfS1SCX+ODxdzwXGDKSLBtxWfxI01TIDYun
         8oUsFMAmMnis8YVQgUKZizcFRXjna8IuhRIwoS2Tkp5WHwi3NB8rv0dWn6xzsH7XrQtv
         QEcQ/rGnDtwJQ/qJy7RwRr/DLdKL/TetQ9VJ+ko7mgPsi5LOmK1iyfAZoKwQ5+a6ntPz
         172HDk0FbFufx0J6QgPc/V0ENwWGqRCpSUb9PopFwDJryjIl2qKFuwPzewlaBqjrw1NL
         bT4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082925; x=1796687725;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+EuA6aBKKzq97qinY7SYeGe/SlgplcB/iLX3pxCURM=;
        b=TQLib+7ie3o421bhbUIcpu0q2Jfxkk1xpmEB/1l7Hwc9Q0BRKoPiFQTCLidP58ibyl
         Wzt50n2SqpSRzdIRQOmoDS6o5SfN3Gj7QwLMC0mw0btgU3Z6vbRq7Ea5UCBKpBnkcK6+
         VaOL6ST2EdPTRCvCIpfEEHp7bPrS1Ci/VIV+wouqvUOh+Z8sHTV+WMUShu9G5kLHbMza
         uFrmQBHsbmvt9Ys9uCbvLW0AzMJHA4yIJ1rN1v9ZiPL825Cf+TJF9cq0Mp5kmwuBHSRp
         Zx6itr51TFeR2UFFobIusJHMzWrVyO4oVToDw7EN3aVahQyRx8vo19a5qxLCZsJeYNWa
         U9oQ==
X-Forwarded-Encrypted: i=1; AL+hErGaa5KJ+Y/2iPgqsLhFTWUp1plWW/f8pzZI+hpMJWAsr390gGKEfE8/Mw1Iy1Knh1CRWjQUERtgyQ6jHlZYuxBQ@lists.infradead.org
X-Gm-Message-State: APuU4Z9EKNgd/M4/sF//nQPRR4el+TqTC9K5Rl5l8JyWPhzc0tLcvBcz
	9zoBzxe/VGyRlt4YtSjh3+L0Z+hDjOHcKM9t2i1dLu4/2Lubbv9Vg38E
X-Gm-Gg: AZFdTZd2HmJLmmqYV2ga6rMJ4paMsrtD+gxc28zm+Sxiz+R/ts+unWJyX3SbKK3yaTC
	Pn1646G43uqR99bBgyq2+8xqBcOGjRfXE35q22ckPhNrcNX5Qx8+g4Gay6C+7w5wZGaONN//pUg
	1xUmxlsKVyPKkgG9GsVnvrB74bmeStwyt2AthdKT5kG+elhKMDUdufCz0rFJI7qbCLTyWV4n0+0
	hPcfL/+5d6j1K3a0h4Oho/LN7s7KWLKTAlCSDo1Mn0SP3lJpTuEid+qcH+Bz3zBRsPQTnkDPq8q
	jknj4jptaoLcRe3NMKFtT/EoK1y4J4yzMdGG9CT+Q51JbdrlpAh95QjNTVK9FY/U2eadfT6tHXa
	S0fBQHegEt7MGh9upPS/Ea0ItTtMq2e23fZx0Swz/DbB+xKQmMs871re/XVNkT/dxXFr+NnSe2a
	HuX6RA5NXkEVddIzPXRrKApdL4MBtDhr40HRuWQvSF5O3tIrA2ENw7koH6oO0kGoo0v1/4jBhCJ
	nHV1/HOAktz48BUyFyPWHfn2KZ3O5H+0cS9DFgmwpKyPnyGbS1ot1XlJjYLd0+vQNDgtnh1dsFv
	9rBZi+YeVJ/dQ5NFAaT5hOBL1sXlVMDkskPnAeKqZuOxFp0NpBSoNniMT/zEOstIZulaZff8oVx
	BM6tF
X-Received: by 2002:a05:6830:2709:b0:845:156f:58b1 with SMTP id 46e09a7af769-86315a2d8bbmr35501184a34.24.1796082924987;
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6d8sm24144680a34.10.2026.11.30.15.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:55:24 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: dockseed@proton.me
Cc: Daniel Golle <daniel@makrotopia.org>,
	andre.przywara@arm.com,
	jernej.skrabec@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v6 2/5] arm64: dts: allwinner: add A733 SoC description
Date: Mon, 30 Nov 2026 18:55:22 -0500
Message-ID: <20261130-a733-dt-v6-08-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-2@gmail.com> <p3YaXlLJTguQBGnWyMpb1w@gmail.com> <9ab5f851-1b56-49ed-bfdd-46abdbdda1c0@arm.com> <20261127-a733-dt-v6-01-reply@gmail.com> <awrsYdpvQe15l8KX@makrotopia.org> <jnkvkeEaQj2vKU7QG1lBqq8HVnuERMCGLEfvfOF6jNJ5nil9PzhfwQGgJNSGcFBl8UUyGG0J0e8vFYEiweZ0PMeLXRg7lSX-6uPWoq11114=@proton.me>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_155528_443809_85109DD9 
X-CRM114-Status: GOOD (  10.51  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enzo, the mmc2 node in v6 has no max-frequency. sunxi-mmc sets f_max
> to 52 MHz before mmc_of_parse(), in linux-next as in our tree. On our
> kernel, with the same group but without max-frequency, the eMMC ran
> at a 50 MHz card clock in HS400ES and HS200, with the same data
> result; with max-frequency = <200000000> it ran at 200 MHz.

v7 leaves max-frequency out. No board in this series enables mmc2,
so a higher limit could not be tested here. Without max-frequency or
HS200 caps, the controller stays at the driver's 52 MHz limit.

The board patch that first enables an eMMC should set max-frequency
and the speed-mode properties together, tested with mainline
sunxi-mmc, which masks HS400 today.

> Not every A7S comes with the eMMC fitted; one of ours has it, so we
> can test the mmc2 node of the next version on it.

Thanks for the offer. v7 keeps &mmc2 disabled and only adds PC0/PC1,
so testing it there needs &mmc2 enabled locally on the eMMC board.
I'll Cc you on v7.

Enzo

