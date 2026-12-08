Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF42606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ehVjx0XB;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=V7vfmqeP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=; b=ehVjx0XB2qDSWs
	e71bsY2+i7C1MnRm8G7OGsyisfjDTCrrx5coQpJtKFpQe/Thy1ptGOPzEC+Q9SpZ3Q4mR5Y2Vi4yg
	X+6FPimTMAU1Fx6RGct5noScSPbdDpYLuabnCYo2sFyz4ZGMb4lDQxFTFwOfzgz6nVQqn6VLA2KD0
	Z/B/qGkyJ4FmpJeBSGpUL5SlROhxzMDtv60KGSIV5j/XfH/jqRjCsdu1vXpfeYRqSQeMNY/bQ0dTH
	VY75Y5gMIQFzYVJ7Mbw3vJVvwRF6oopg9MqvEGEu7J02P+iZKrvSoFLpFq1VSyS33IDZaYtXkDUfB
	qNESSse5ASUZ7ZLVuHkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas01-00000008hXy-1NDW;
	Tue, 08 Dec 2026 10:00:41 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarzv-00000008hVD-1xHi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:00:39 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so4429675e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796724033; x=1797328833; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=V7vfmqeP+e6hnSxnYCPFheRZx08GD+h/KF9/6ntp+xF6RhEEZ/dcciw4ZMSFToeI0j
         QKNa6cytlwadhsXbEqlpsEnucQPqa2pXJjbTcGdEb+atc+6MWXRVmnSU3GFH8Ai+v88X
         vdRQPsQ1VCjFHkZrM1/VVUkMhwRJ8xxATrnqo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724033; x=1797328833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=ffBGrlps2f9lmP0WtFxsQPuN++UJBhByH7tr7v6Wf7WiRZQh9KEz59UEZJW1YZ/QBA
         yyLdQjInagF092bUstnzngchy6Z0zKCUbFiVisBbfRxONgtyfIZl/Z0RqICXZEIiDgYg
         ssVqpgaWKb7hyFk+CMW8lvVSGUS1IStXFga1YDA1OOCgHaNgYmxeebozR5Wi1mJeNk5/
         AT9SGtKG+JJfZXYvJ6sd4fHPP/5rryIHdYuP6ERabvA42+tboQGicJ7c9SrnfD2GmshT
         cjRx30416baV0PhK+DeAs+G11WOUKiNuibgWBgdgIP7ff27rgFud0colbrt81uVbrY1F
         UAsQ==
X-Forwarded-Encrypted: i=1; AL+hErH9b7/DOylekLCOp7qSeDltCYNrUdAzVZ7bA3I1nBuIwRKCE8zdHK2R0f35J4+j6/Pp5zkrr8TbD4JjU84FrjD3@lists.infradead.org
X-Gm-Message-State: APuU4Z/6lWY7MREuxlrKwnkt8EsRAXOIxgBd+HLZhhHgAGN0RnpOMttR
	FzVE6c3ZeU6BEUA8jXFfUFG5CuuBfnU1gykQCxVpr2OOYRav9WTzlThc7enllfhjP/0=
X-Gm-Gg: AZFdTZdFl/ZifHJXr6iWpZSIrqmJovWNsoKV5lFbKh7kzr2yOrI6fK3A/H8ol/0U1gV
	cJwqSWJRqEsY4YZeFtezZ+wraPZQAoKRLt5rC3LtND5rZCVhY3Nu5rGD1nEKaDm9dIIL6XdYytK
	xbtOe9ulZ6Gx4FHWtK7Wv19U2zfhXI+uew6gK9sbcC7vu/DP5dAgtQGmZWPcqLu1wmNFxFRI+bS
	jvlT+ylVwAQG/nWpze0syoI449q9h7VVubINSokwhXHtUau7QS9ZNaHuRc8Let9h9DBnR549dW6
	qDbIJNQaTej9+kfI0Oy445LtvglfhtnwyY6nlzHCRogvafiBOPK8iKjHvVB5vFpscPFLcTuYBlJ
	TkkC2I28771vNLc4YTGEn11TVWOxSriMClE5B0MLjsyP34GYCFdNNWVibJemxalndg0x2R3J2TJ
	LVTSh1o2ifFUPtJNOAZSMDrTLfmPSVMM24Ri/deKMyN30Axj8/6h48krmPhHYwz14+Klwx3VUMD
	GUot9puAeZw9F1sQiaa2G+8xO1XeMQeAjyh+SVUVv3fCTrKJUKpJ2cFDU2F4oeNfEWMFpfZW7V4
	OMnhU6tkKC8cqmpDI6qfkK01eL9F2Pab80eVUjNq35Qu/z0qeN/zZDkAGHnNpIZJEjvhsmreIFW
	4/OOzSVnviNi/WMblikCGQE2CJitrwftqqF0wD210vPWaCWru923+RXgWaGo3MezCWOAj2ieQmg
	F2dPo+GaDzFY99pmp4rAirp390z8mYcrvH
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr257133235e9.11.1796724032228;
        Tue, 08 Dec 2026 02:00:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm65668905e9.6.2026.12.08.02.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:00:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Marek Vasut <marex@nabladev.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	linux-phy@lists.infradead.org,
	Pankaj Dev <pankaj.dev@st.com>,
	Rahul Kumar <rahul.kumar05@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Christian Bruel <christian.bruel@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	devicetree@vger.kernel.org,
	kernel@dh-electronics.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v5 2/2] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY
Date: Tue,  8 Dec 2026 10:59:18 +0100
Message-ID: <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260902141312.649406-2-marex@nabladev.com>
References: <20260902141312.649406-2-marex@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_020038_070094_1C11E698 
X-CRM114-Status: UNSURE (   7.30  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on the STM32MP257F-EV1: USB host through usb2_phy1, EHCI and
the onboard hub.

Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Marek, patchwork (linux-phy) marks this series as "Changes
Requested" and the only review in the thread is the Sashiko one.
I can test a v6 on the EV1 if that helps.

Thanks and regards,
Dario

