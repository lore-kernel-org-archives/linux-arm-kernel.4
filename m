Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0E5606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oV+FMY1m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4HSW8t3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CrgSDyVhiAy071Mu12pZjbbIkvF+2a7B1XJbGkrdqfE=; b=oV+FMY1mNJ6hRN
	nlhLtpwZ/tArLlA2p9MUXuj5TnELAAZSBzuNTq84a37+irTRLDQcAdCrF2S60R08btKlcn8d7lTUC
	oosi5LIUpVrKKqCcTRRcUdMkLKZcrXqw+B1S8VParaN8j0f2T8uLU7LRc1njUY+q6JY1GGZNEJuPq
	e3j+o7hUAqzs3ZVp218qZUXvP0wJvdrHAxSgpcTDqkfYvNZdBV55IxYWTyph42UuKqsIGTaZx2FZT
	+CVzSBcusDyxAEAC7snZ+aOBxBdqoyEuBPxELAcdNgBl3d6OnXzMCGme5EWVESjGM0BP/5c7MoSih
	ba6J5Hie4QARH5Xu2xbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOdv-00000008Mrn-0IDn;
	Tue, 01 Dec 2026 14:15:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOdt-00000008MrR-397E
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:15:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2FFBA42D73;
	Tue,  1 Dec 2026 14:15:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F69F1F0089B;
	Tue,  1 Dec 2026 14:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134536;
	bh=CrgSDyVhiAy071Mu12pZjbbIkvF+2a7B1XJbGkrdqfE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=P4HSW8t3mFD8aCDv41iCsb8/oFcDwFU1Wqwq2qRoXffeJNGwH9Z2sDxTRGsFdM9TU
	 w228DscTdkzouYPaTHm3J/NmEckH+QioGnPLUhewQA+9lQ1ysuRqQBoiBV9WGuOblq
	 RQ8DwhIoey2zr17F7O+tHuJ7VUzkeyAbJtvCt30Qfa15Ti8uJfa4Qf+0Mfs2Tdt6yZ
	 l2fZFiTErFckZzuRu5/Y1oBDQ+aqiWevI4pCWLluRGX/RZL1ywGYpLLhKm8BVKnbEW
	 DFDI8055xk5YvadxGi5/OtDlYfrKl7R4qPvDxSEgtbQaW9OTA+4EbFQJNy3Z/VyXCi
	 Pv26u9GTnBbcw==
From: Srinivas Kandagatla <srini@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Maxime Ripard <mripard@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Andre Przywara <andre.przywara@arm.com>, 
 Enzo Adriano <enzo.adriano.code@gmail.com>
In-Reply-To: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID
 controller
Message-Id: <179613453407.216793.14988051423669498855.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 14:15:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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


On Sun, 29 Nov 2026 23:21:36 +0700, Nguyen Minh Tien wrote:
> The SID controller of the Allwinner A733 is compatible with the A64 one:
> the eFuse values start at offset 0x200, and the fields in use (the chip
> ID, the CPU speed bin and the UFS calibration words) all lie within the
> 256 bytes the A64 variant exposes.
> 
> Add the A733 to the SoCs that use allwinner,sun50i-a64-sid as a fallback.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: nvmem: SID: Add binding for A733 SID controller
      commit: c61fd1874f0b7a8bd4eb7045f1ec028aad61f4e7

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>


