Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E262606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amFlF3cR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5Rt73gZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ruaCvGO01M2uFWjFFjFxRa8tJ1581DmG7ce+DnxeohA=; b=amFlF3cRanuqvT
	QxGZuYiz8CdAn5aoDGzJWqQpcXBS61X9t4AqC1PFNKXRx+Ih2Oh2qCLC1PuDvM7+KfvGTQR5ut4XR
	+Tpv2sQOSIF1XpIoOepKnQXe7RmAjIvdXlr9KDkk8SgaeGHF+pSXkNPYOQUhRw7RP/TDrwxz1+vXX
	TURidhn7IrAds1W4obANHDx4cn/t7x8jrmu3iILna9jeNzptrvSV1xRozGh16b2J6Sdi/nCHwUIf5
	x90NReYupRlw5FFsirmmFlzO0xa4E95Hyw8PfXpZF7/T+BxmXp7aG04biiT/Dimycyax16kgigh7c
	DW/UqXySou1cpn/Aj8yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiA0Q-00000002Da1-2nhk;
	Mon, 28 Dec 2026 12:39:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiA0P-00000002DZS-2uqw;
	Mon, 28 Dec 2026 12:39:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA59F605E2;
	Mon, 28 Dec 2026 12:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5751F000D9;
	Mon, 28 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461552;
	bh=ruaCvGO01M2uFWjFFjFxRa8tJ1581DmG7ce+DnxeohA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=h5Rt73gZ3Z/OT8EKvKl8GCLOvof5FiPuCoLvlK/osPJhIAuISSOnWQhKuC2gF1aMX
	 XuXi3xVNsGJ9KV5ran+BCM64BDop0V0bmli8izd/yCcEQto072IT3hGtJwFeJ7vWRu
	 v710lcQ0JJ/vj6cu46FYJVVX4HqrQCS9pRbvNDhhf6N763c1RIu6nDscScj9PphC7n
	 7ziVEFKUjpSvxq50fgYSZ2C6Ejc5LUpD/DsVsvPDPunW7prA0Fvyej8oOblcFkJRN6
	 JMN20NmapWEfTRg2L0YdqULp3Plcvdi37i7837VCOiKY7svdm1VcYhUP4jJdGzhaFI
	 EC9eUOjgH21Ug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: Add SC2
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
References: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
Date: Mon, 28 Dec 2026 13:39:08 +0100
Message-Id: <179846154873.103090.17724564236925769429.b4-reply@b4>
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

On 2026-12-20 13:30 +0000, Mayank Raut wrote:
> The USB glue of the Amlogic SC2 (S905X4) SoC has the G12A register
> layout (two USB2 ports, port 1 OTG capable, dwc2 for device mode and
> dwc3 for host mode) and works with the G12A driver data. Add it with
> the G12A compatible as fallback, like S4.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

