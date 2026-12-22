Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC324606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1qlL5Uu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQcxBCeO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uzn3e7De/Natuw/ZeTb+LhVSRhzsMYrT01wiVKUQxM0=; b=y1qlL5UuJC3c0vckocW6EV6rS/
	sjJmu2H8fWfoPstljU2BPq/vQvVWhpm3JEIXgwySJ+emobVRPY7Ub1D9RtiCfjWgyd1uMozhsqBzj
	kgrgQ1xFuObIeguqYntcZgVy/vadqD6LxpdQTUg61EEFLhR30I6clT871hsHzcZABqtiP8LsjHKq7
	kyf85DmzNgDtAvYf/UwS/nRaTxroNa/7ZXtmXFDYXl0jPxAqHiEk/x/B58nU9t1omXMLLp8TEl0mV
	UmCX6y4dNErfQ/CJ/P/qAevhRWKJs2qK4VqM/Yo4ndE4xT76NDyK/wZ/Ww2Vp1D6Icaxi4d6TY0Ev
	r633IWRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwxm-0000000ANZW-05Wk;
	Tue, 22 Dec 2026 10:19:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwxZ-0000000ANTa-1n71;
	Tue, 22 Dec 2026 10:19:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D738A62086;
	Tue, 22 Dec 2026 10:19:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36261F000DC;
	Tue, 22 Dec 2026 10:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934748;
	bh=Uzn3e7De/Natuw/ZeTb+LhVSRhzsMYrT01wiVKUQxM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SQcxBCeOREtp09oP2pwHlv9T1pYY/ycliEnA04aDC/6AZPnCe6ziuguRZ963Gy2Hh
	 VtAWa9BfccykjSH89XVfP68c0z5bJgNNJixMgRBER0XTJ5TlgQWsxkBnM3EQongPVQ
	 TavqAdx5Sl6LQwUdFVKANCktfmgPj8IBEmZC9IH06oZVwvyS/kMP+rmEoe7f+B91/t
	 INQv3veem4TU6h/VWUgcgtoygQrdkP54KleGBUHjdO/USgobCfHtHpjT21pYVC7T3v
	 v2fI8IgBEtVW8F94fWHYPm3Upuo58zoTwrRdR24zhM/TYoLQ+MDZzl2Gb7y3xkJU6k
	 CwvzkiLBcm/Qg==
Date: Tue, 22 Dec 2026 11:19:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Kevin Hilman <khilman@baylibre.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-clk@vger.kernel.org, Igor Velkov <iav@iav.lv>, 
	linux-amlogic@lists.infradead.org, Brian Masney <bmasney+clk@redhat.com>, 
	Rob Herring <robh@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Yue Wang <yue.wang@amlogic.com>, linux-phy@lists.infradead.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Conor Dooley <conor+dt@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Jian Hu <jian.hu@amlogic.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Message-ID: <20261222-funky-impala-of-love-d4e0e4@quoll>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-3-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215230037.460215-3-tanure@linux.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 15 Dec 2026 23:00:32 +0000, Lucas Tanure wrote:
> The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
> separate analog PHY in front of it, so it has nothing to put in phys.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





