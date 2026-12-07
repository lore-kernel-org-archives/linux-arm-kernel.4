Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DDC606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aPPJhl1s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmsbDv8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1x0RgS6h+sLUh30oMO4fm4hv9jaUGGonHtE5bA8TGFc=; b=aPPJhl1sbaMksSGB3ITxU0YND4
	1w9m++e1VN0Y6jHGr1b0s+5a5AxeEwIdb95/ucsulJiT7VZdYhXH/mJj5kNPoymDwXAV650nZ2PX9
	/dYYZkTvboUK+gI7M8opBEN+EWqFKHuuhExgcqn6hKNy0XLlsUL6ilB3Xe2Qx9J5p00fi0CpqbfR3
	w6O3l0mOGDGHr8eo1Nnzld1QlqKk70yiB5GJb5L6OyAqqyDeWntlO8q7RaxHRmNpkFrZiYmkb5WMW
	AiArb6oosfjZqUVP2rt/5VLES4hkE/gaIOhuCjur4KvHT4r2rokGMJ+r8OU/dCMBgh7cSII8vOZEF
	I1DQbpDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafHO-00000007DwW-20bS;
	Mon, 07 Dec 2026 20:25:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafHN-00000007Dvf-0Qrc;
	Mon, 07 Dec 2026 20:25:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4ADB961E77;
	Mon,  7 Dec 2026 20:25:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B742B1F0093B;
	Mon,  7 Dec 2026 20:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675144;
	bh=1x0RgS6h+sLUh30oMO4fm4hv9jaUGGonHtE5bA8TGFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PmsbDv8RuhsDaLDRFfBiEtVmeEJ4AWeJlDNp0X51yCJYWI918BSy6MiQUmyIr1HzF
	 vg7O+EDlSpbsM3tL0cjiQXPCwDRw4PD0jXb8Ct1SP8FRQG0WT03/rY/jBU1426wQa9
	 FyMg3ouyfTxcknMhZIwgQBlisZTm+UWn6qpXV0ilxZkJvYkevrlpb5vOqlCvPa0A3X
	 hRAWC25QcTzAmb1Bv1JBr/DgAA7Z9b4OZ8bWAQ8o1F4BXrXVxdoimGyyHKsXoFobwq
	 mtXZUhQ5BL3kOmqgkWnH4lZjfbYE+rl9DJcxF7m2j1MoTSK8+YV9w6nkbZgOPkBpDy
	 rUXh8ZndNnuGA==
Date: Mon, 7 Dec 2026 14:25:41 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>, linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add
 the T7 compatible
Message-ID: <179667514139.3268250.5413900284116362615.robh@kernel.org>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-8-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129092810.146043-8-tanure@linux.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 09:28:08 +0000, Lucas Tanure wrote:
> The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
> described, so its USB ports cannot run at SuperSpeed.
> 
> The T7 PHY needs different settings, so it needs its own compatible. It
> also has a second reset, for its register interface. Its USB 3 lane is
> tuned through USB control registers outside the PHY range, so it takes
> them as a second register range.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
>  1 file changed, 44 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


