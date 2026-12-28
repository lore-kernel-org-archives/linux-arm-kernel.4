Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF72606A693
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kXBcCMKD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEgPpn36
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I6b430D8sY4rj2EFGstWYpSeXygwvqL2+Gxh4CnJc88=; b=kXBcCMKD19G2clhgsvAnmiOkG2
	84Fs+IpoBs9RqJUU0nmnYggg9RNRNqS5dFPUxD9IT20ZbX7eNwWaLEtW8R7JFXlloow3HlGtgrGDd
	iSkR0Q67yI1lEsUnMLyjJjsP/7DNWmSbQxu9RmcS70SCTFw9jrv6qSqydc1ILWQAiuAw3hIR1WSsL
	EkYU9DqzCerkN3SUGWOZegjIdEMj31odKlmaAXMqqpU5e/VpDQvYoV9gEdwo9HNqtwBOx7hgNt9oI
	XM7fkR0LQ0rSHeeXBgUq2lIhM4r9zA4bSh8NRb29cP6Lgmxv8no+kl0yrjFRQnFQqHpJ5hrLzyqu9
	2JLCtCiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi55m-00000001lD5-1EOI;
	Mon, 28 Dec 2026 07:24:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi55l-00000001lCy-2DNf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:24:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D74244130A;
	Mon, 28 Dec 2026 07:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6230C1F000DA;
	Mon, 28 Dec 2026 07:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442664;
	bh=I6b430D8sY4rj2EFGstWYpSeXygwvqL2+Gxh4CnJc88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FEgPpn36BrDXEf28T2ccoM+z8AqY2pvrxx/6dSWwlpjT4YEsldVCZGOuQklxNmYyR
	 FTtaKKtXL53ZDaWxcNvYnYBpWVdNxxbcULnmcnujIm6vCpLzwCGvQq2Coe2fAsxwN3
	 1vrNTMp2Ur4O/n67eSGtEq2yxaziGMu4LjjXWiq9Ag3XA6pEpM6tJg4cNWEfa+iwXh
	 yqW619Dz564F+8m0f64gSBWRDERQs/FsBYGRxaGBLgSNfSKXCC4l+tIKI1x1BjH6za
	 AmXCLZPQv7PppoP47vnesGxOOo3kbY74IyInvMR+GEQYfteiDOcaDJ6CxYhrt8K/1l
	 T/A0zMB7PfOUA==
Date: Mon, 28 Dec 2026 08:24:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	devicetree@vger.kernel.org, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Srinivas Kandagatla <srini@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Bhupesh Sharma <bhupesh.sharma@linaro.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, iommu@lists.linux.dev, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
Message-ID: <20261228-passionate-grateful-wapiti-e9230f@quoll>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
 <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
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


On Sun, 27 Dec 2026 10:31:21 +0200, Dmitry Baryshkov wrote:
> The SC8180X SLPI compatible is documented on its own, but nothing uses
> it, and the SLPI has the same PAS interface as on SM8150: the same PAS
> ID, power domains, interrupts and crash reason item. Make
> qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
> need a separate match entry. With no users of the standalone compatible,
> this doesn't break the ABI.
> 
> The conditional for the LCX and LMX power domains matched the
> compatible as a whole, so wrap it in contains to keep checking the
> SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
> covers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
>  1 file changed, 9 insertions(+), 7 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





