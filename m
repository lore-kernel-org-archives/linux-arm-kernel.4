Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2284C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFPotJmA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOEGX/sY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1PNqF9FmWo/tZ1YqWv4lC2Jg3GfBa1VInVvm8jA6Wts=; b=hFPotJmAq2/fPNAQzyGykmey7/
	XwPCQAUxTjaJH7dG/kkOXzhjyfJHvs2UsPEZ6QQTuOiYumHIyEmbIufvrVaKuZsP8mhHqqcblc20S
	2uDwAN2GeFuQSlEVEoPbLt4LnVu92IiNQkV+COlx/xaoKsSunC2zJKKpObI6lf3i5TVEtynuTbnfD
	ob+d42LW9Mm9cQh5UXtVU70HOa+w1AhOZ+zXCNo6qmvVNCAEKOHolWYuSJuR/UwIoVuhaEssMFmQ4
	IbNhBVcG9kTCIniRPRUSz/N/b6VxEoPhejdQtUJUr0rv/5fxnB9qEvhuQRBqD70QMV7VBfRZa/96A
	wK6p8XzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdJ-00000007XIM-16SD;
	Mon, 07 Dec 2026 21:52:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagdI-00000007XI3-0Lhm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:52:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33B0361EAA;
	Mon,  7 Dec 2026 21:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993261F00936;
	Mon,  7 Dec 2026 21:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680346;
	bh=1PNqF9FmWo/tZ1YqWv4lC2Jg3GfBa1VInVvm8jA6Wts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOEGX/sYGPzMo8WiluxuKb2P8pW/RCaY+L45LA4cT7EaLZXe9koLE5N8S3zGNQX/g
	 BDQs8uh4by57h07IpudJxoEav96DYbNqT2UAzwG/3bt2KaxtIAVzwLDtLkptBEAJa/
	 zCiPNuo8+k1TbUmPLiKvsks5gt3X8rGbfij5wTs6jaEmkcXCi3RQUEGLodFEHjEZtD
	 lyWKzvPSyyexmVVlRcmI98JdC6h68MmPhLCGfZrCpbUEait3yU2Prz57lotdDxExu1
	 Tk4L9WW34CqOZhtvz+aGiQYid2Qk4C552qoRBA/Fo0QPT4CEXNbKNOyci42osUCJKg
	 nOfVNgrJAUIhg==
Date: Mon, 7 Dec 2026 15:52:25 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	op-tee@lists.trustedfirmware.org,
	Jens Wiklander <jenswi@kernel.org>, linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v23 1/6] dt-bindings: remoteproc: st,stm32-rproc: Add
 st,rproc-tee
Message-ID: <179668034474.3434112.18068057313752856671.robh@kernel.org>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
 <20261202-rproc_tee_v23-b4-v23-1-bac8e36eb405@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-1-bac8e36eb405@foss.st.com>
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


On Wed, 02 Dec 2026 15:48:17 +0100, Arnaud Pouliquen wrote:
> An STM32 remote processor can be controlled in two ways, depending on
> how the secure firmware partitions the system:
> - by the non-secure world, which loads the firmware and drives the MCU
>   reset and hold-boot controls directly (existing binding);
> - by the secure firmware (OP-TEE), which authenticates and loads the
>   firmware and owns the MCU reset and hold-boot controls. These are then
>   not accessible from the non-secure world.
> 
> This ownership is defined per remote processor by the secure firmware
> configuration: the same STM32MP15 can run either configuration depending
> on the secure services.
> 
> Add st,rproc-tee, a reference to the OP-TEE node plus the identifier of
> the remote processor in the secure firmware. When it is present, resets,
> hold boot and the TrustZone syscon must not be described.
> Existing DTS without st,rproc-tee are unaffected: resets stays required
> for them.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> ---
> Changes in v23:
> - st,rproc-tee now references the linaro,optee-tz node instead of a
>   dedicated TA node; remoteproc-tee.yaml (v22 1/7) is dropped.
> - Rework st,rproc-tee description to describe the secure firmware
>   ownership.
> - Forbid st,syscfg-tz when st,rproc-tee is present.
> - Example: drop the firmware node and optional syscon properties, use
>   4-space indentation.
> - v22: https://lore.kernel.org/all/20260414152904.1679724-3-arnaud.pouliquen@foss.st.com/
> 
> Changes in v22:
> - New patch: the st,stm32mp1-m4-tee compatible (v21) is replaced by the
>   st,rproc-tee property referencing the OP-TEE remoteproc service.
> ---
>  .../bindings/remoteproc/st,stm32-rproc.yaml        | 50 ++++++++++++++++++----
>  1 file changed, 41 insertions(+), 9 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


