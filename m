Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68A8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDWFnoOp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVPt9L8i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RSAnVsChTWZTgC4ikz9iTb4DPvVgw+2u0grwPAAmUIs=; b=sDWFnoOpHcPi67
	bJI6vbsDLW2tbLwu7EHMhBJFoiHFWI2ZKmk0huZA9Z2GLAy8s168Ungq2euxefVujP/owiyKLpK9o
	K4eoAjfy97Hb3S9AK9mNIbc047aO5sveWJlzt5GBhoKyKUQNYvaH95+D89tDwzPooeEnxT8CO27pM
	IUcQIM1Ptw61T4qd6X89tqBe8DSsPeIxyALNB3MwfRqp128ZW1q4sHSOSflsQi3iAGZHFTHvwn1VB
	JWhtDHwPQnkhpRwFaLfyHZs7d5Bgal2ZeGrlV9cFg2cAqrUGSa4WX0Y5Pu0NIcAUkUs3hHkJQvdyT
	YF0F3LhBM6Ozot73wdEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ74H-0000000EmTw-3fo9;
	Thu, 03 Dec 2026 13:41:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ74E-0000000EmT3-1V0z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:41:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65CBA62979;
	Thu,  3 Dec 2026 13:41:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670A01F00896;
	Thu,  3 Dec 2026 13:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305305;
	bh=RSAnVsChTWZTgC4ikz9iTb4DPvVgw+2u0grwPAAmUIs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NVPt9L8iNV7wcr3VP8sVElxPs5uwznb1QPTrBHsZahLFk9f5FM9XItXFpdzNVSJ5Z
	 8FTmr4oTM6YZLXlkTTrIAWid0JgyNEXnWWu+ry0MRgjG3Gaef1ffXTMIKFIuJOe/2F
	 15n0PSfFMHZj/9LsmYezxm4K86fqHcIl+uD9tbC/8jtQNWjd1Kk6WA1xP2wHxeCKuI
	 Ls5hWjvuX3qCqVGvZlTG8oFORUI8zEbE7sIEHro/Cb5sodirQkBM5mdREia0uMsDzM
	 2SIdky+ECe9XQLPtQHwlB83FC7Qu5KnPHDEZJY/biHm6dLiux8aZ8F6p6qvhHoQE2f
	 Bo88EP4OpGFow==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm
 Seca SoC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
References: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:41:41 +0100
Message-Id: <179630530189.127483.6907180105246851634.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 18:09 +0530, Yadu M G wrote:
> Add qcom,seca-smmu-500 compatible string for the SMMU instances
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC.
> 
> The Seca SoC device tree using this compatible will be posted
> separately, once the bindings are in place.
> 

Please slow down and get at least one thing right...

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

