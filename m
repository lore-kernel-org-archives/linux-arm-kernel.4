Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BBE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r5bF2VkE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPkczVLr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+NBS3VXB6Ic/kd631IbC6MRAHm0nhV79XHQZEBuQCKc=; b=r5bF2VkEqsR4Ax
	A0BKWDfoVTHRgkKGkTXwkgxwUeGj8VE+m1XeRtvkCFH6ogSQcgOYf9arElUAsv6ZqPtK7IcWL2+lu
	3l4t5lN+v8m19t7b7VdBidg7JSzObEDLx+g7/Byk8XbRGePJQVZr9qLedWSMG4uVazVC3pPx+PL+f
	5Z03VQhHxBq7GjORBdRXRfiMtON5q6xB579Z6kwAm/ssnJhbxIQsx/AyjcQKtAo1fbBfC739Xzooq
	7Tq9DB4J5G3RNuFOBCGoXlg1loJlTFsygqu1HMG65nk6PpToCSZmBznCOZAadBRUNot31B6VvQbyl
	sl7danDQU6aj1S+lvMLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCrC-00000006C5E-1JtA;
	Tue, 01 Dec 2026 01:40:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCrB-00000006C55-1uKe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:40:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC4A542BB2;
	Tue,  1 Dec 2026 01:40:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54E21F00893;
	Tue,  1 Dec 2026 01:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089232;
	bh=+NBS3VXB6Ic/kd631IbC6MRAHm0nhV79XHQZEBuQCKc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GPkczVLrKLherDLSqJREt1IECLb6QJIyx59rar6aZU2e6/EBSLXoxDDEHOyKeij5y
	 Lk8kALv4j1vC8CbZY85nE85/37yMNhnYcdHoYpDFHhRjRGSOwdhGv/xBnVb9xPUOWL
	 YaaRy6rD3YbsbLBLaKF3xPz0e6iZcJ3v7qIjGqjtMLf+Z0QxFREDcJlZ9wQE7IGaUz
	 E395+d6KvB9WbsiUMJV2M4ElPxzyQVWcBpBDh1yoHgxyATpQJc+oRa7H7gNpnfn1Aw
	 m3LKDZhLC1/6ekH54m1AQpLtE7/GXIFfkhb7Ict95nuR4//Tv/TtscsLZC/svIAvTP
	 JvOuJgGmtTrSQ==
From: Brian Masney <masneyb@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Gwenael Treuveur <gwenael.treuveur@foss.st.com>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261106-ups_mp25_clk_update-v4-0-9e32b817c38d@foss.st.com>
References: <20261106-ups_mp25_clk_update-v4-0-9e32b817c38d@foss.st.com>
Subject: Re: [PATCH v4 0/8] clk: stm32mp25: add Cortex-M0 D3 clocks,
 ETR/STM and USB2PHY1 STP
Message-Id: <179608919406.389845.6290993565155672815.b4-ty@b4>
Date: Mon, 30 Nov 2026 20:39:54 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1818; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=fawbP1CPpVPLpetBvnAGS9EajmalRA5JJf0jZXSH3QM=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5VFvPc8xIW7ZHVF1xrtZLi7xHyZsLF6m+njx5X22+w
 UODNoEnHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEykrp2RYUa5GUvStnn7797c
 m8L9wbXAMr7qiwfb13jff34vRHfXaTD8j153NSliSqnBmk1W91Sur5olk5d8i39Sirisq/fLSzc
 9uAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 06 Nov 2026 17:16:30 +0100, Gabriel Fernandez wrote:
> clk: stm32mp25: add Cortex-M0 D3 clocks, ETR/STM and USB2PHY1 STP
> 
> This series updates the STM32MP25 RCC bindings and clock driver:
> 
>  - Patch 1 makes the driver define the number of clocks of its provider
>    (STM32MP25_LAST_CLK) instead of taking it from the binding header,
>    and drops it from that header. That value is not part of the binding
>    ABI and would have to change each time an ID is added. This is
>    already how the STM32MP21 clock driver does it. No functional
>    change. The driver and the header are changed by the same patch,
>    as the macro has the same name in both. The driver patches 5 and 7
>    then update the number of clocks.
> 
> [...]

Applied, thanks!

[1/8] clk: stm32mp25: define the number of clocks in the driver
      commit: a0aee064ca01c1de61793aabeac6384f86b5c5ea
[2/8] dt-bindings: stm32: add kernel clocks for ETR and STM
      commit: 6cc18c82aab2a9046cf559387dfa7f49f3b51852
[3/8] clk: stm32mp25: update register with reference manual
      commit: 2989a34c72075d901f69d057501931d2bc317069
[4/8] dt-bindings: stm32: add clocks for Cortex-CM0 on stm32mp25
      commit: 302e8ccb4e37a159625fa4f401561e5898dbe891
[5/8] clk: stm32mp25: add clock for D3 peripherals allocation for Cortex-CM0
      commit: 311280ddb4928771a9a101597838b8138952475e
[6/8] dt-bindings: stm32: add usb2phy1stp clock on stm32mp25
      commit: d5c3ebb4172c4914461432fdfc91490d1d031930
[7/8] clk: stm32mp25: add ck_ker_usb2phy1_stp clock
      commit: 0806b553a72944bd9e40ca5ea45fc2e4223a5af7
[8/8] dt-bindings: stm32: use reference manual names for ETR and STM bus clocks
      commit: 6de4a1dfad81f09dae27bca5e5d23f0d59986590

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


