Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED24606A697
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ysnxjfrr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHz9QEMr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=27YbXfgnHDSVF+tTGMYNR6HE4BTlW6pN4nNxA4jWuuw=; b=ysnxjfrrVuVJY/4RmAb2smtxEH
	5z1sBikwKKE9KltIEa4UeNKcT/yWG0L3y9IhFo5Ynlm1USF4e2PLZhd/6kpjAfSV1lKIbW6pyzr1E
	6Iv0TOkytP1yXfH3kW3v69ye1DszzXsrilNET45ZiKotTwCb9Zod13HEDrM6f8lJBI/fm7rw4Fkb8
	wGtzrJZLpUZW//REes5UZZiH6gBOjgkbwrqxV+LYzFHq7q8ihW3fYzJCScqh05X1GwrXMi65XdwB+
	IwREOYy0DuSMOCHY4c77rTRv33KKMJOujn5IJ92vP9MKzWweB/LM5Rn33ujL5Zpfv0ZigWT2kB6yT
	+lkxUc5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAjn-0000000711M-1ekE;
	Thu, 31 Dec 2026 07:38:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAjl-0000000711D-2OoD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 07:38:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0864340B6C;
	Thu, 31 Dec 2026 07:38:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24DF1F000E4;
	Thu, 31 Dec 2026 07:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702692;
	bh=27YbXfgnHDSVF+tTGMYNR6HE4BTlW6pN4nNxA4jWuuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RHz9QEMr690b7mNkCj/PrQMFyEscXYqoKU+5K0Mx5Y8es2+JUeE2A0ExUi8bJwsVd
	 qSJ2e+kzGmVVJgHxTbARchepj+adVMhPLAyk8G+vZwsrjemIJxoEHGfapfNSA2RhRO
	 6NvUr3Y0F1/5eNbPUunIVLNpkVfffxMnZDp8JtPDpXZclxxTGaYGM1bVqgfLEVJ19V
	 6FHyEZWSFnFAlItqDDJRW6TZJ1dubnwd8XMwJwk9/oI2QNZVDHG0f3h4ADUkPuFk9B
	 HsLR/OdP2c4hbEM1zAPWtLxa8MQWTeI1BQo3wEU7I2yLaXnlLeHFenR9oD/gRU6LhH
	 rItNPu3WHElMg==
Date: Thu, 31 Dec 2026 08:38:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cui Chao <cuichao1753@phytium.com.cn>
Cc: Will Deacon <will@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Phytium
Message-ID: <20261231-tireless-immortal-lemming-16dcb1@quoll>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
 <a04b8b2e3af9e31938e092936472d2bc49fed11f.1798627369.git.cuichao1753@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <a04b8b2e3af9e31938e092936472d2bc49fed11f.1798627369.git.cuichao1753@phytium.com.cn>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 06:57:40PM +0800, Cui Chao wrote:
> Add the vendor prefix for Phytium Technology Co., Ltd.
> 
> Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>

It's already being sent:
https://lore.kernel.org/linux-devicetree/20261219155405.37268-2-idleassetsd@gmail.com/

Don't duplicate, please.

Best regards,
Krzysztof


