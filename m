Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F27E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vhoLXU03;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8vk9pPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+fYhUo5VX6Rr8dKVOPyCD2eA17BCL62h7gAo312D7X0=; b=vhoLXU03innNsk
	T4qVAxDchIwUaqrq3UD6OTP/CygVBvFoZg6wJ1TWiNPygTbeNNzN7cIT8CVn+Jh96wR2NOei6KoXy
	MChJ8AjtwI4y2h9oYeEZyYOZzeP8ZYGIGed0mpPndhdws24u8mHP3ZgkyFp1TPgOzg811SvvyEcGB
	1kZqUw8y03uYy6uGSCbTuJft/27SMMayB6BvfvKUtmBHbWNdqZWmA9DRwSWIPIKqIfvFPLUNuGsTl
	SX6m4gJJ54izJnR2QAKFVXCaW73P8+xYZ284Q5h1CWDxVHq6pJO0I6vrm7+lSG39V4nmQh8tpDZLc
	OcaBdW50lebtR3RLzoJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5YN-00000001nuF-0KDE;
	Mon, 28 Dec 2026 07:53:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5YL-00000001nu8-3kiw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:53:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C41C43E75;
	Mon, 28 Dec 2026 07:53:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BCFE1F000D9;
	Mon, 28 Dec 2026 07:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444436;
	bh=+fYhUo5VX6Rr8dKVOPyCD2eA17BCL62h7gAo312D7X0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=c8vk9pPiKwhm+ka1r0NTJxaBP5Iy7PVaiBvl2hbVbQk5vZbdjxAQpJXP29MSIwoMT
	 belymhbhnIbVN5ZKvWaRRBghJxbxOjZcdq6/j76GCOIFoCh/P8PsBk6mOuxAqCvy/P
	 RfWkPC82HLKXd0dtSEeQ21EbbCPH0jhyBTUFqGaRBxxMOr+OmBB2D817b5IkFkV9iI
	 Jb14lvoQ6h9shyYtkVqkOo+cRwKBkgCTznvMBeTennP3wHYeMCgmoSBfG1l687+AzD
	 jndD1He05wnj4WT+hvWkMn5h3JAdGO2xqv5VxMSkDEpLn/mhCsSxVujg2mhDbhS8mu
	 KMgoqxc5gqqqg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
Date: Mon, 28 Dec 2026 08:53:50 +0100
Message-Id: <179844443077.57310.15160838244860430112.b4-reply@b4>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-26 08:19 +0000, André Draszik wrote:
> Add the devicetree binding schema for the Google Tensor G5 (Laguna)
> Universal Flash Storage (UFS) host controller, a Synopsys DesignWare
> UFS 4.0 host controller integrated behind a Google wrapper.
> 
> As in the amd,versal2-ufs and starfive,jhb100-ufs bindings for other SoC
> integrations of the DesignWare UFS IP, no generic Synopsys fallback
> compatible is added.
> 
> The controller does not implement MSI-based ESI. Instead, it routes 16
> dedicated interrupt lines directly from MCQ interrupt aggregation groups
> 0 through 15 to the GIC in addition to the main UFSHCI interrupt.
> 
> The Synopsys DesignWare M-PHY has no register block of its own: its
> control bits live in the wrapper, its firmware SRAM is a separate
> region, and its internal registers are only reachable through the host
> controller's UniPro DME interface. Describe its reset, firmware SRAM,
> and supplies directly in the host controller node rather than in a
> separate PHY node.
> 
> Signed-off-by: André Draszik <andre.draszik@linaro.org>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

