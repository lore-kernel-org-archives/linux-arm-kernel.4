Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA6C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwdzkCpa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KB8enDQ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3cp7DwySiJfI8+MkMvvnnR5jvWsvqCOXVDe161uWTII=; b=hwdzkCpaj6NTA/zoCGWLlBGqxq
	LWLPlJrsbmAUs1Q47pMPpEcDc3W8MrKwha7AsHi0JXPtz7DGIgQG0KyoyB7WrlPxk1HcgWLt5KkGZ
	YnTU/PJnXEs5YC0hC2a8oSNQThtCyZjKIat5Len6sbZRWq4KqAt5ka+NyS8KWwLU5b0Cbav+TN9l/
	1Vta7FzE3ck2w+K0L1nWEYa6GhtgNcEbi/vF2eupsCRwJ0kMoYOJb0IqNnx0+jy6BkR3mwmae8h3n
	OmnneucqTth5se3bcnG+5UEaKehFrZCe+QgDyoElyGYAGEbt+ZkCp7jHUdLNrp7yebWgfczp0MBW3
	MdtBE1fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeuw-000000079Az-40DK;
	Mon, 07 Dec 2026 20:02:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeuv-000000079At-2oxO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:02:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD12361187;
	Mon,  7 Dec 2026 20:02:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA4A1F00936;
	Mon,  7 Dec 2026 20:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673752;
	bh=3cp7DwySiJfI8+MkMvvnnR5jvWsvqCOXVDe161uWTII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KB8enDQ3JrMOhHFrEQq35889hJLQqnWANjDESJJITmFPrpZDlVrutZAB9AEWenUv4
	 R6y4uTdjS/uBC+6B+uwpB58mGtvFKfxEspbP8Sje482wn8eWGTgcF6WJFFMoU/oPNq
	 In5UPDLL1188je8kxxhqGNdEMCZ10DlFIKpSxGUIkZoV4imDLhDUtDKXQVadUdT55R
	 xa/ISBVvMWb6dhraJwFpOVzRSSWC2pHO82KQuY6RwCk2R+f8BGKWZTt0/Fp4E4Psc0
	 8jArPUR6MyFHeaY2v5C4u8qyTJzuI8FcRdUYzW979Ceq6zsvsxD4JZ+udhF5Zox2Pq
	 3wduBlkyz1gMw==
Date: Mon, 7 Dec 2026 14:02:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Conor Dooley <conor+dt@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-kernel@vger.kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-samsung-soc@vger.kernel.org,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH v2 1/7] dt-bindings: input: touchscreen: samsung,s6sy761:
 Add S6SY791 and reset GPIO
Message-ID: <179667375043.2980846.2384391093001816765.robh@kernel.org>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-1-1be5c1029087@timmermann.space>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-1-1be5c1029087@timmermann.space>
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


On Sat, 28 Nov 2026 14:51:28 +0100, Lukas Timmermann wrote:
> S6SY791 is the SPI-based counterpart of S6SY761. The register map and
> commands are identical for the subset the kernel currently implements.
> Therefore add S6SY791 as a related touch controller.
> 
> Optionally, the reset line can be controlled on some boards,
> such as the Google Pixel 6 Pro (raven).
> 
> Also reference spi-peripheral-props for the SPI bus properties.
> 
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
>  .../input/touchscreen/samsung,s6sy761.yaml         | 51 +++++++++++++++++++++-
>  1 file changed, 50 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


