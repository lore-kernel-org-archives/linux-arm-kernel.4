Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7007606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UW+hHa4K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXBzri56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tJLS5wOXb3JHPLC5HV058EnLei8CVVumvwd0ErP7aJY=; b=UW+hHa4KWFVpa9
	7MNPifS41VSVbf7+4R/b7JG0UtXCDK3fc7fDSNPo79evhZ3DCK987zWZhC5pjzVP5d5lCCI3ut1RI
	8awxHyAmshWyr8ZI9kVCX9vIKbj4cFNf2BrEho8GWoRW851dVhSXJqZro0dvGSJlMPWkNPaTH7JL7
	ZQGxEOKZB9JhmW1ihbFABV1S1W3v7suxMpHJlPpmYoi9nJD8PzxzBVJf0wA/DBrsR4vhyaW9HSY7T
	lFxHk2cUYRQzBLg/GIzZAG2rGjI1u8G5TJIc9K0SR3bOTW9tVkbGgRNk9IepdbPMnPclZh+QDwtS5
	FG228jFq2wTVcAbaQBlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt77-0000000CwsE-0172;
	Wed, 02 Dec 2026 22:47:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt75-0000000Cws1-1Oss
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:47:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4A04421F4;
	Wed,  2 Dec 2026 22:47:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69971F0093A;
	Wed,  2 Dec 2026 22:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251666;
	bh=tJLS5wOXb3JHPLC5HV058EnLei8CVVumvwd0ErP7aJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXBzri568ihJSnsDYWXYEWqu1/JtRsGwei0tybptAxe5cYIMPsWfTrzE3ShTs0wcl
	 7FrDIgkTkGd5TsqMAL8J6Vxjxotu0lz2v9EWyA24hTEMjVGxGqWokdOuJfWlFyOUpJ
	 7tQkeGLKZNMK6IR280+g6e0Ouf5FuGtBssee9FNeMhoPKAgMHCKUURoBkDaj17tow9
	 4ho7OlZqU3JPl58La5FIy02AlLiziKoYGgcUCzhCGSeK5wNuxleshYatlYlJmB0ajc
	 2RxIlK4Vjc0qb74kgDgGTQjo7+bGOzp6cx0UTpgOw9H5+TwdNEY9NEixJZQfRZGxRE
	 5moxe6zhCcRfA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Chen-Yu Tsai <wenst@chromium.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
Date: Wed,  2 Dec 2026 16:47:22 -0600
Message-ID: <179625164005.296460.83212562277213489.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
References: <20261130113021.611298-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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


On Mon, 30 Nov 2026 19:30:20 +0800, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.
> 
> According to the Renesas uPD720201 User's Manual (Hardware, Rev. 2.00,
> sections 3.4.8, 3.7.2, and 5.2), the controller exposes 8 root hub
> ports with USB 3.0 SuperSpeed on ports 1-4 (USB3 Compatible Port
> Offset = 1, Count = 4) and USB 2.0 on ports 5-8 (USB2 Compatible Port
> Offset = 5, Count = 4), paired across connectors C1-C4 as (1, 5),
> (2, 6), (3, 7), and (4, 8).
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub port numbers
      commit: eba979cb2d943ed1b4a3c60e6294ac6b563c7905

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

