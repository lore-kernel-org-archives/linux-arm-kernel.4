Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60421606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=psxkQaNX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aTClLNZg;
	dkim=temperror header.d=ronetix.at header.i=@ronetix.at header.a=rsa-sha256 header.s=dkim header.b=ErwCayUJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=; b=psxkQaNXRXhaH5
	F2yNLnEYveTpPe5vdkRRRtjQx7rueWGBOKJhNk9q4NrEkWjnY8xgY0SG01/PUzdgF9MVZqXaojHwO
	RFbAKahB046C6NI9pypcp3GlycuHteOBIorenBFHe5tCx1uj1m6zNGJ3MJoS5SwECKWCLLGM3omqg
	Dy0dfHJJ7DRDAgoZ+gfdPxths9ggp7yDn+AIqxpCFAAkQE7LanGSxg7SO7BT/h9crbsDQvNz4pTjZ
	9BS1IytCdptqAQg0BEK0EeJo1t6Qis5xk9/7gHcS6h/b3BcSXmFO+TTzZHUpr7qa3mDfwQeKPyHyg
	UueSl2506Vyq/5htZcGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHlS-00000006JNK-18bw;
	Sun, 20 Dec 2026 14:19:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHlQ-00000006JND-2cxm
	for linux-arm-kernel@bombadil.infradead.org;
	Sun, 20 Dec 2026 14:19:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=; b=aTClLNZgdNB5rLBV1q8SydzeIt
	pBQZ2hlidS6aZH8O1vCdYsx+KUvL/XDbOG/8kPXxnX+YjhocSUGqO6jI4MXLv0L7QYUmzkQX86DM7
	J2ymwwJApR+4axnF4ZFCDyAwNu2+/uPS1cD4gmKs3vUtijJXLXd5r55CbDe8dwaphupqgdyeb6MDX
	vLaT0KbxTj2YDgD45XeFOXWjtbF76DU89+WPzyCiyDBsy7gykNngQUunUrGP0JJwbcGrOHU2GpUc+
	rtKdabSM0mFuCmtTP6pakhnqMC2MSFW+qt/dHepRsZoirIDKnVJMBOsBfFdb4eVOiVWsyFlzeQPJh
	U0cIWHfA==;
Received: from sxb1nlsmtp02-01.prod.sxb1.secureserver.net ([92.204.71.133])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHlM-00000009sLt-3rbV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:19:50 +0000
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id fHZQxxsJztq6lfHZQxYGpa; Sun, 20 Dec 2026 14:07:28 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=Rp9QvymK c=1 sm=1 tr=0 ts=6b27e120
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=fkjSb1Irf7jxrpFrZMAA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 1C519CD42A;
	Sun, 20 Dec 2026 15:07:28 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 97A2812528;
	Sun, 20 Dec 2026 15:07:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797775646; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=;
	b=ErwCayUJjTVmvM/KP6WnukXyb5LgOmjJubrsG5ANsZOF1lwRvcruuiOBImhSipBgifLExU
	GHj+mFCkxerCmNOdxrvRiD+nYrMcXDqAvyzynOk5EdUc+kT60XL0dchjrxnOIBY4ZYOhg8
	WVyzIgIZaelPMgI7kDQvXIIcgs9Iw3NAW64Ac9Ns7tVT+WmeXHaxJG2v+cF+HTWbWIzjRc
	3N6sWO1gaVuqXiCpFqDC56DhNqh4JvRMHQUckUXCSDM0xFB1a//vOgU4wy1TV+4w3nEbIe
	i7G+m74tF/swpyWeTYdvh39aL9Vl+zmtGxLFWnGeWKLYwSAui0LXNfXEsj2vhg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Ilko Iliev <iliev@ronetix.at>,
	kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Sun, 20 Dec 2026 15:07:19 +0100
Message-ID: <20261220140720.2558190-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218090155.931001-3-iliev@ronetix.at>
References: <20261218090155.931001-1-iliev@ronetix.at> <20261218090155.931001-3-iliev@ronetix.at>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfFH2OgxtTU9pNq/OpW98Jh/iuDE7fbXvX6aLEdq0sb+hBmYxEU0r7o9HdA1mgTslfktIRDdBIWd+oIXkmSs3zmsl3XynnFKTId7yP+9fqijsJ0GoA75q
 2crHDHqB+9ggqvaktb4fyfrFV19QxRWWvHLO8SBgvMQrWm7Qe70XzVFUoB2DlpJNO0Q5k7/0UuELdzRF+kEpIEKCKBeBU/smDJO57GL+PrF55NFFIQFuJ91X
 45YQwTBA4qnvYLuftfPW1YK3uP5G7iqU6o9DZzvjlDvpAGDhBV4gm2gqTJVMBCL37z0kSy8qlbreKjAF8P4CsHSx43AakHo2vVMsRUAXADt+AxTrnMLVI4Ud
 nJvArGaSMlvWJVsrCvaYPJk30iDp6GK0GiwmNOrq+iUJNpniyZNTtd+nM/Jx0QWmUdkE0MXlAbMl8edcs9aPo9+3IlbLhXLn1+K0KY2QeG+157uBcvoPcVQf
 pSIsSmzgT8FK9TZJaU8S7O7HQPV/h5D6nitCDxliB9VC7VIKDuqpJXMt6J4KMU6+tBb80iaavw1av1K2CcJiNxI+ZX7ErkUJgylE+A==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_141949_065961_92AD4942 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 3.8 (+++)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 10:01:55AM +0100, Ilko Iliev wrote:
> +	pcal6416: gpio@20 {
> +		compatible = "nxp,pcal6416";

[...]

> +	pmic@25 {
> +		compatible = "nxp,pca9451a";
> +		reg = <0x25>;
> +		interrupt-parent = <&pcal6416>;
> +		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;

A second SoM variant showed that the PCAL6416 GPIO expander is not
fitted on all RNX-iMX93-SMARC variants: the variant without WiFi has
neither the expander nor the WiFi module. On that variant the PMIC
never probes, because it waits for its interrupt parent, and
imx93-lpm, which needs the BUCK1 regulator, stays unavailable as well.

The pca9450 driver works without an interrupt, so v3 will drop the
PMIC interrupt, and with it the PCAL6416 node and its pinctrl group,
which have no other user in this device tree. The SoM .dtsi then
describes only what all variants have. The expander can come back
together with the WiFi support.

Frank, this removes the interrupt line you reviewed in v1, hence the
heads-up. I will wait for further review of v2 before sending v3.

Thanks,
Ilko

