Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA846606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Yzq/SsB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDSPgDSI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=; b=1Yzq/SsBpeN60w
	6CVJQcxWZWaPmFX8Py60Vhj80o3QtAU5p8bCgazmEzye4hy8PjeCxfB9yqlM96Dc0cKbVihgq0tUc
	TLA9kmn5iA+S1nMfd0XUet+j+sp0PeJ9ae/uvPfZlN3axFzllYZBYTSFy9csNDW4/dlO6fSocHrlP
	YQMihELbFLnhf43ozmc3odnQFrB7xAnwytMnSS0N9vQvQbdpF0JsXm31jdm/Jl7lABhs6b6HYo8K/
	atL+0oBTJXSOM259LZ0A3QG1i+BVo0pclD3ixFTW/xXDsGSFcVIYHaKbmJ/hhUYUoZDkp2rso4j4K
	FTKEmCqzPZ94d/QhQ4Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0mF-00000006Xns-3E3W;
	Mon, 14 Dec 2026 07:47:19 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0mB-00000006Xia-39fu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:47:17 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so3789495e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234434; x=1797839234; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
        b=pDSPgDSIPbtGhVrcM5P2BXEz6zBSAdHeZu4H3DrU/sXJI1KjS10QPpjixSAu95W8w/
         eWXdYaL+KOddgclIFrmse2+dyW9+up7mGfC62XKARRXFlKOBgfq5KpprGifKIBlg7cmr
         YCd06WCxsJ8/rZGkW0667YT7jS6yhQB6Lr4pCrkzxhcJq+aKG/Q3sLJdnd46h7G8ghBq
         nRx9yQej3rW5W5+6bytWk2BjmrFBUzq7Rljy49A/F3H2ZbqlMtc3X8cc7G2vab8BC1wI
         Qw7tXE4AUMu3nq6gCveQt3/yuHtzeEqaSP0/8EORm3DUYDD5smt8K7tY4aX3Rk5FLVOz
         ajIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234434; x=1797839234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfGEgRAXd8iZ9u7eAFDn4506lKNxvTfPPtVdXoanVA0=;
        b=AiySCQ1dnFgGcBPDwPZZiV8oWeyNYsEy8W2hyomHFnLofh4N9MkjFNElXvIyI7ru3V
         Ai5ss6eZIWRX5qMvMDDaIvHwCv9JWyYnFGE4uK8xObnNQ3ZaxSnzVrBERGPg3msbmhd2
         8T2u6qZ4fMmAFCRSrQw7bgW+teZXHB2vaym8nYQJ5NLDM8J0tKz0qDYRY9hTfqhnOf24
         BK+uS/0zEEYJEymp+eviQK9HzEF7AGn+GI3d0mxRawXWba4VmvLdgeG31qmbb43xZqhq
         MHiyScjFJYt1d/Is0/Muzr0/B2mY6Nmmxf4mnDb8QbNoi8FoIbgits4L87mcZ8wSg1JM
         W7EA==
X-Gm-Message-State: APuU4Z/ObKUhE83jGjGnorcv6Ug2uI2n6Ab1IwWSnd91lRxvYj3OqFzB
	ra9Lg1Esg/GmgKcjY9lew6c9teTl+Yrl+xVwoSaIV0M2pomhv3A8wIDe
X-Gm-Gg: AZFdTZfjBUUtE/HwaQ4O9TZGl7q1nRfnTaVB45ZtKaLwx9Noym3whccYH3O8OSbZsvb
	gpVM5q0vkB9aBels7G4/7DvfM7i3j0AtEJ630RLWdTUIlHAabvDhL0RrC7DJl5Vk3tVsAiX0wGH
	oRm4X4Wlpv/rwU5/XHy3ohI89lv86yTgIJDmhQU54bvAn6b+hWfyV3VVnsB1paOfqFE5Jv0gL7W
	xoE1TIMjqbGzvWOIBZodfFdN+fcFR77FIWQI25dR43G89xlMMzkNNzp5qaTL2ID9FpuC0gxPUt8
	lm/ErBujGq/8f72tjYne90IsGvJpebXug/tUTZz5vTM1P5SryEUNe4OBILHH+/K/txIYrFKeraE
	2c39k3Z0FpKNBzepMcW9Wd7uWdHQBNKJnbs3s3epEAJE2QHjNQNoJKl8G0WduT6hDT27m9EMV5K
	0/KWBMr9ioN/pPntiGtG8iNF6BtMS9cPT2skBfw79lxRWSzTgIWHe+veyz05DX+6jH6dDtkuxn9
	G8UASJV1RVAR8h7TZe8je6j/jTStBx1gxrPrCCEX6iTj/1x15jmQTCviWP7nVgLm75sa2NklNe5
	Ekt7L0hXyuPJFPynzMd2lS7eVI/5NYrFm/76tljkvMvQxT3fO7ZjQ8qfScF8SlUSpZCFqZCzydn
	lOTxz0qdXxAb5DZ8W0eECINrHuzS9bE1TEpPu/08MGQVyuxuRBYTHIhat660UFOwPGVXyKuO/rl
	XbsbHwfXua8u9TaQQZ
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr82879145e9.20.1797234433644;
        Sun, 13 Dec 2026 23:47:13 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm8644186f8f.9.2026.12.13.23.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:13 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	stefandoesinger@gmail.com,
	krzk@kernel.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH v2 15/24] net: mdio: Add ZTE ZX279128S MDIO controller
Date: Mon, 14 Dec 2026 07:47:12 +0000
Message-ID: <20261214074712.1277898-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <595371a9-6b7b-4ad9-985e-66f0e659f4a1@lunn.ch>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261014072109.1759502-16-ghahramani.navid@gmail.com> <595371a9-6b7b-4ad9-985e-66f0e659f4a1@lunn.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234715_982845_C0F8581E 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

A follow-up on the MDC clock. I measured what I could, but I have not
looked at MDC on the wire yet.

The 100 MHz work clock really is four times the 25 MHz one. With the
UART divisor left alone, switching the UART clock mux from 25 to
100 MHz moved the baud rate that decodes cleanly from 115200 to 460800.

For MDIO I held the bus lock and read register 2 of the PHY at address
8 in batches of 1000, polling the start and done bits directly. With
the LSP1 divider field at 39, the median read took 29.484 microseconds
with command bit 12 clear and 29.486 with it set. With the divider at
79 both took 58.722 microseconds. The PHY ID 0x84b9 read back the same
every time. The driver itself is a bit slower, because it polls every
10 microseconds. Afterwards I put the divider and command registers
back and unloaded the test module.

So doubling the divider doubles the read time, and bit 12 makes no
difference. The old comment that calls bit 12 an MDC divider looks
wrong. 100 MHz divided by 40 would give 2.5 MHz, but the read time
alone does not prove that, because I do not know how much of it is the
frame and how much is the controller. I will say that in the driver
and measure MDC on the wire before I send the networking series again.

Best regards,
Navid

