Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7137F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iNEcl60p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv29JUP8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kApF1DAMfABV+HzfnqWDyaycmEoNscqrO+I7A1hsOVc=; b=iNEcl60piM3m8b
	NsgYlkk77U9T0wtUYcIHJpHaRLyHbzmcyDZJw1EDQhE8jDjznwn9tqMPH0/bi9jv77pSpyZ0FOdpz
	Zk4/qOTTjUqWCNSKY5nAag6AgkzsS/1l1nA7IXNRIch2A5BhnHtQKb5QcaiUl3ScrRqekv6PMaGq1
	JNhY3a26HTlnSESX2HARha1FGEEoj1q66RPptV29DXgne0dUt0V213WUo5aM7Aw/k7wsOcKSJ7imX
	dKQ4JodklvdTqTRpDOIiHViWiR+SSQaTRn4OruNILnFwOsIVJQP7YPJrmdGkjaubWksIAnVW5Sy5g
	PMX/dpzINFZXUrTz6/ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc6l-00000001pGW-0SdY;
	Sun, 29 Nov 2026 10:26:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc6j-00000001pG6-0dF2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 10:26:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88CEC40226;
	Sun, 29 Nov 2026 10:26:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896DF1F000C1;
	Sun, 29 Nov 2026 10:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947968;
	bh=kApF1DAMfABV+HzfnqWDyaycmEoNscqrO+I7A1hsOVc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Bv29JUP8Lhd6mhnR0739Rb/kb5NDfChAFvHkkzO0PVq7fLXclrGti2pcQoGqRQfTR
	 MT7ZBDn1axbwLilXSRwturvVVLW/5jn3bCdME2mKFEI3tKEpbUhQ9qf3COo5SkLe8D
	 oU5htR+c96s0Q15lThcW4jthtqzVxV6GMfXWfHyyP4dWVEh00Id8+0UQmjiEHQZRXd
	 hbmvL56RDBnwYdKsoD/LF/nb1H84rQp8GEDijDpwhDCHOxkOCDXoQ4MayURDCHAdhK
	 z7r/zX+EaoDFeEgheLtTjFJnzT9wWp/0hauPf8ojvCoLc74HaykAuL6izZuWVtXn29
	 m3QqObPKOKClw==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: krzk+dt@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com, 
 robh@kernel.org, conor+dt@kernel.org, Henri Ommer <henri@ommer.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261121090146.39170-1-henri@ommer.net>
References: <20261121090146.39170-1-henri@ommer.net>
Subject: Re: [PATCH v2 0/2] Add Samsung Galaxy A20e support
Message-Id: <179594796210.59682.13089814025766359676.b4-ty@b4>
Date: Sun, 29 Nov 2026 11:26:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 21 Nov 2026 10:01:44 +0100, Henri Ommer wrote:
> Add Samsung Galaxy A20e support
> 
> Hi everyone,
> 
> This patch series adds a device tree and a dt-binding for the Samsung Galaxy A20e.
> 
> I verified the device boots into a LightDM login.
> The device tree was tested with the device tree style checker script, which resulted in no warnings.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: samsung: samsung-boards: Add Samsung a20e
      https://git.kernel.org/krzk/linux/c/d729084edffe8eaa4cbcb23f3e48ee1695f718c0
[2/2] arm64: exynos: Add support for Samsung Galaxy A20e
      https://git.kernel.org/krzk/linux/c/9b6dfa36747ac14baf14136b2832084e6fbcc09f

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


