Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF49606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S7DnlYRU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNJCM1qu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nNraKFvYFP/s0DB/RT+nACsuAonR7C1bVm0P/AqOaKE=; b=S7DnlYRUdOW6vGeJdsURlCiNRh
	N7vgzfEphxTFdQV4ezLqev8CUUBReC7tJKHCKj+2bhKybjh8T2ipCihIFubFAJBcD8bcmcqsFRKnI
	koj/TQVE79wv2H4m2QYEG9OSpVLZIW3z1X/ETC6F/4X0s+j3arHATdMNLSOFr6DLqxQlPkbec7rr8
	oIXjpIOn0l1No2AuPGgVWu58lWxrsaZtv0qZ65kuShAVPf9uC4VUnBha89nLbcwS03bdJI2CCpfGg
	LYWmKtUIx556dQwfMUS4v9f054LFB7Y7KdMz+9dEU30u1ApzUadhwjRr2ZG9XNhY5yIVG9fe8jqYp
	TqGqHK2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9K-0000000CwQl-2Ind;
	Wed, 23 Dec 2026 10:00:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ9H-0000000CwQH-0W3h
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:00:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B1F7612B4;
	Wed, 23 Dec 2026 10:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED191F000DB;
	Wed, 23 Dec 2026 10:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020041;
	bh=nNraKFvYFP/s0DB/RT+nACsuAonR7C1bVm0P/AqOaKE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZNJCM1qu1Mq+nOm+y/bingYrP0+jNfdGdTANeQXyDFahHG3ifxVDazfLq3DlS5W98
	 hS2QHHHgCMWSxPL5QAtAyjgWcfvVHRbPn+SdYLv8HBWMfHUBegf6yEFrVHuC5rqlNN
	 UwjNVdj8uvFHHEHtKikwPqwwfhERSiUGgelMf5egVzC3afoX4X7Li9VLH9GOwmrap4
	 qAFJyYpXIkYEo3jPAcmKLHbqDgd1/jd+M/sKoRJ8LVbhfsH/5QKvJ4m7+O/hTfvu82
	 OF2lu9M9C6SoHD3ePOcyX8uMyueb5z4SnOQwkjakjdHGJhCGCEOlIiJJ6BeoNtJ81a
	 H0zNUdUBtvANQ==
Date: Wed, 23 Dec 2026 11:00:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	=?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Luca Weiss <luca.weiss@fairphone.com>, 
	devicetree@vger.kernel.org, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, iommu@lists.linux.dev, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Alex Williamson <alex@shazbot.org>
Subject: Re: [PATCH v3 02/19] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
Message-ID: <20261223-ruddy-successful-wildebeest-d585ee@quoll>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 23 Dec 2026 02:16:56 +0200, Dmitry Baryshkov wrote:
> The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
> MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
> register space, so it can be driven by the generic arm-smmu driver.
> 
> Add a compatible for it. The hardware raises context faults on context
> interrupt index 1, so the context interrupt list has to cover that
> index. List clock-names before clocks, as the other entries in this
> file do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/iommu/arm,smmu.yaml        | 40 ++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





