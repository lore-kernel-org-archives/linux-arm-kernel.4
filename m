Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46072606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xIx26Y3O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHwmCq9Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8QTLZqZSP9awwjocaCeGgUPe0XLHxhOZ3M4dfBe9R8A=; b=xIx26Y3Owz1XdIJQv3W+fBW0a4
	IUqMW+PTOEMNSKROFcRWOF70nb22DJm+YfO8wnqdbQziAu/APXK0Lgvkb3zWDDGcsaHqTh/fX3Uhs
	KR9xTFiNpfnJAViT5EZGePJ6fI9nZKB7SVhBYGIteSOXpfA6ltxX3+0ddW3ERqIHlpa+f6VI8HP72
	RfcyFYa7r+hVu6zzpqhV3Sl7b24I8Ovi78Olc76mytTzULE5/MiS8yDd+qhxa1J1IfzpSx7sYxNxF
	f64oqZZE9l5BMAM9GM7HgyX8Uvbjy54fZ6SVcLG6vc70WLYkoUMfYMy8EJj6uK7dZoQ2beZQegvri
	jRiStTNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC9S-00000002UnM-1Sjt;
	Mon, 28 Dec 2026 14:56:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC9Q-00000002Uma-2i3A
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:56:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1025B43E65;
	Mon, 28 Dec 2026 14:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC181F000D9;
	Mon, 28 Dec 2026 14:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469799;
	bh=8QTLZqZSP9awwjocaCeGgUPe0XLHxhOZ3M4dfBe9R8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHwmCq9QaltrlsbDdbWCkeMoK2V41jHC115hANIq0Etk632M66kggZkYjGMDYUrcO
	 FIcdIagcGe7dmbJsIDOXLyKdWVGMUWjKx/YcaTOKRhY6iLMhMg7qpg3r6hMPFIH0XH
	 umLybiO1MlU6TIRiozB1qfqeuEqlRWPNsmxoJvFaqflzWCuirfDZZP28o5aVal5IQQ
	 68dQqbvPYXK5CCOdOiwAUe1xP+OWxodlE/tayUt5FIA7vDZWrtm1wIKEI2Y/5HtgcB
	 IHWlk9dUZWEVgD8ADz1MiKjlEx9VPa2K/n4FTwp6NqFIzw5T02xWY1/F7aBLlT73yX
	 VtKfUZZQZQUKA==
Date: Mon, 28 Dec 2026 08:56:38 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev,
	Martin Botka <martin.botka@somainline.org>,
	Conor Dooley <conor+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
	Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <lumag@kernel.org>, linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: iommu: arm,smmu: Allow interconnects on
 non-Adreno SDM630 SMMUs
Message-ID: <179846979753.4177386.10825769130351014188.robh@kernel.org>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
 <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-1-59eb5f9fc6d7@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 24 Dec 2026 14:37:56 -0300, Fabricio Akio wrote:
> The MMSS SMMU of SDM630 and SDM660 sits behind the multimedia NoC and
> needs that NoC's bus clock. The CPU reaches the SMMU's registers through
> the same NoC.
> 
> Allow the interconnects property on SDM630's SMMUs, except on the Adreno
> one, to describe that path.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
>  .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


